#!/usr/bin/env bash
# =============================================================================
# run_synth.sh - Yosys synthesis of the P5 chip to Sky130 standard cells
# -----------------------------------------------------------------------------
# Run INSIDE the LibreLane container, from the project folder:
#     librelane --dockerized
#     cd ~/p5-risc8-axi-soc
#     bash scripts/run_synth.sh
#
# Outputs:
#     results/risc8_soc_top.synth.v   gate-level netlist (Sky130 cells)
#     reports/synth_stat.txt           cell count + area
#     reports/synth.log                full Yosys log
# =============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."

PDK_ROOT=${PDK_ROOT:-$HOME/.ciel}
LIB=${LIB:-$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib}
YOSYS=${YOSYS:-yosys}

if [ ! -f "$LIB" ]; then
    echo "ERROR: liberty file not found: $LIB"



     echo "Run 'librelane --dockerized --smoke-test' once to download the PDK,"
     echo "or set LIB=/path/to/sky130_fd_sc_hd__tt_025C_1v80.lib"
     exit 1
fi

mkdir -p results reports
SRC=$(ls src/*.v | tr '\n' ' ')

$YOSYS -l reports/synth.log -p "
    read_liberty -lib $LIB
    read_verilog $SRC

     synth -top risc8_soc_top -flatten -nofsm

     dfflibmap -liberty $LIB -dont_use *lpflow* -dont_use *probe*

     abc -D 10000 -liberty $LIB -dont_use *lpflow* -dont_use *probe* -showtmp

     hilomap -singleton -hicell sky130_fd_sc_hd__conb_1 HI -locell sky130_fd_sc_hd__conb_1 LO
     splitnets
     opt_clean -purge

     tee -o reports/synth_stat.txt stat -liberty $LIB
     tee -o reports/synth_check.txt check -assert
     write_verilog -noattr -noexpr -nohex -nodec results/risc8_soc_top.synth.v
"

echo "Synthesis done."
echo " Netlist : results/risc8_soc_top.synth.v"
echo " Report : reports/synth_stat.txt"
grep -E "Number of cells|Chip area" reports/synth_stat.txt || true
