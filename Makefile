TOP      := risc8_soc_top
SRC      := $(wildcard src/*.v)
TB       := $(wildcard tb/*.v)
LIB      := lib/sky130_fd_sc_hd__tt_025C_1v80.lib
RUN_100M := runs/run_100mhz_setup
RUN_200M := runs/run_200mhz

.PHONY: all sim synth lec gls signoff_tool signoff check clean

all: sim signoff_tool

sim:
	bash scripts/run_sim.sh

synth:
	bash scripts/run_synth.sh

lec:
	bash scripts/run_lec.sh

gls:
	LIB=$(LIB) bash scripts/run_gls.sh $(RUN_100M)/final/nl/$(TOP).nl.v

signoff_tool: scripts/signoff_summary.cpp
	g++ -O2 -std=c++17 -Wall -Wextra -o scripts/signoff_summary scripts/signoff_summary.cpp

signoff: signoff_tool
	./scripts/signoff_summary $(RUN_100M)

check:
	@test -s sim/tb_soc.vcd && echo "[OK] RTL VCD"
	@test -s results/$(TOP).synth.v && echo "[OK] Synth Netlist"
	@test -s reports/lec_status.txt && echo "[OK] LEC Report"
	@test -s $(RUN_100M)/final/gds/$(TOP).gds && echo "[OK] 100MHz GDSII"
	@test -s $(RUN_200M)/final/metrics.json && echo "[OK] 200MHz Metrics"
	@test -x scripts/signoff_summary && echo "[OK] Signoff Summary Binary"

clean:
	rm -f sim/*.vvp sim/*.vcd scripts/signoff_summary
