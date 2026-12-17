set signals [list \
    {tb_soc.clk} \
    {tb_soc.dut.araddr[31:0]} \
    {tb_soc.dut.arvalid} \
    {tb_soc.dut.arready} \
    {tb_soc.dut.rdata[31:0]} \
    {tb_soc.dut.rresp[1:0]} \
    {tb_soc.dut.rvalid} \
    {tb_soc.dut.rready} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 11110 11260
