set signals [list \
    {tb_soc.clk} \
    {tb_soc.dut.u_cpu.pc[7:0]} \
    {tb_soc.dut.u_cpu.fd_instr[15:0]} \
    {tb_soc.dut.u_cpu.de_op[3:0]} \
    {tb_soc.dut.u_cpu.em_op[3:0]} \
    {tb_soc.dut.u_cpu.stall_id} \
    {tb_soc.dut.u_cpu.ex_take} \
    {tb_soc.dut.u_cpu.freeze} \
    {tb_soc.dut.u_cpu.retire} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 150 380
