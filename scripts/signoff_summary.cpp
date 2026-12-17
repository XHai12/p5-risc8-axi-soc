#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <regex>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

struct MetricVal {
    bool found = false;
    double value = 0.0;
};

MetricVal extract_metric(const std::string& json, const std::string& key) {
    std::regex re("\"" + key + "\"\\s*:\\s*([-+]?[0-9]*\\.?[0-9]+(?:[eE][-+]?[0-9]+)?)");
    std::smatch m;
    if (std::regex_search(json, m, re)) {
        return {true, std::stod(m[1].str())};
    }
    return {false, 0.0};
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        std::cerr << "Usage: " << argv[0] << " <run_dir>\n";
        return 2;
    }

    fs::path run_dir(argv[1]);
    fs::path metrics_path = run_dir / "final" / "metrics.json";
    if (!fs::exists(metrics_path)) {
        std::cerr << "ERROR: Cannot find " << metrics_path << "\n";
        return 2;
    }

    std::ifstream ifs(metrics_path);
    std::stringstream buffer;
    buffer << ifs.rdbuf();
    std::string content = buffer.str();

    struct Corner {
        std::string label;
        std::string tag;
    };
    std::vector<Corner> corners = {
        {"tt (025C, 1.80V)", "nom_tt_025C_1v80"},
        {"ss (100C, 1.60V)", "nom_ss_100C_1v60"},
        {"ff (-40C, 1.95V)", "nom_ff_n40C_1v95"}
    };

    std::cout << "====================================================================\n";
    std::cout << " P5 Signoff Summary : " << run_dir.string() << "\n";
    std::cout << "====================================================================\n";
    std::cout << std::left << std::setw(22) << "Corner"
              << std::setw(16) << "Setup WNS (ns)"
              << std::setw(16) << "Hold WNS (ns)"
              << "Status\n";
    std::cout << "--------------------------------------------------------------------\n";

    bool timing_clean = true;
    for (const auto& c : corners) {
        auto su = extract_metric(content, "timing__setup__ws__corner:" + c.tag);
        auto hd = extract_metric(content, "timing__hold__ws__corner:" + c.tag);
        if (!su.found) su = extract_metric(content, "timing__setup__ws");
        if (!hd.found) hd = extract_metric(content, "timing__hold__ws");

        bool ok = su.found && hd.found && (su.value >= 0.0) && (hd.value >= 0.0);
        if (!ok) timing_clean = false;

        std::cout << std::left << std::setw(22) << c.label
                  << std::setw(16) << std::fixed << std::setprecision(4) << su.value
                  << std::setw(16) << std::fixed << std::setprecision(4) << hd.value
                  << (ok ? "PASS" : "FAIL") << "\n";
    }

    auto route_drc   = extract_metric(content, "route__drc_errors");
    auto magic_drc   = extract_metric(content, "magic__drc_error__count");
    auto klayout_drc = extract_metric(content, "klayout__drc_error__count");
    auto lvs_err     = extract_metric(content, "design__lvs_error__count");
    auto ant_err     = extract_metric(content, "antenna__violating__nets");

    bool phys_clean = (route_drc.value == 0.0) && (magic_drc.value == 0.0) &&
                      (klayout_drc.value == 0.0) && (lvs_err.value == 0.0) &&
                      (ant_err.value == 0.0);

    std::cout << "--------------------------------------------------------------------\n";
    std::cout << "Route DRC: " << (int)route_drc.value
              << " | Magic DRC: " << (int)magic_drc.value
              << " | KLayout DRC: " << (int)klayout_drc.value
              << " | LVS: " << (int)lvs_err.value
              << " | Antenna: " << (int)ant_err.value << "\n";
    std::cout << "====================================================================\n";

    if (timing_clean && phys_clean) {
        std::cout << "RESULT: ALL CORNERS CLEAN - ready for tapeout\n";
        return 0;
    } else {
        std::cout << "RESULT: NOT CLEAN (check timing or physical violations)\n";
        return 1;
    }
}
