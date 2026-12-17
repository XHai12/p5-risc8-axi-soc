set signals [list \
    {tb_soc.clk} \
    {tb_soc.dut.awaddr[31:0]} \
    {tb_soc.dut.awvalid} \
    {tb_soc.dut.awready} \
    {tb_soc.dut.wdata[31:0]} \
    {tb_soc.dut.wstrb[3:0]} \
    {tb_soc.dut.wvalid} \
    {tb_soc.dut.wready} \
    {tb_soc.dut.bvalid} \
    {tb_soc.dut.bready} \
    {tb_soc.dut.bresp[1:0]} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 5520 5700
