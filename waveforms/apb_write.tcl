set signals [list \
    {tb_soc.clk} \
    {tb_soc.dut.awaddr[31:0]} \
    {tb_soc.dut.awvalid} \
    {tb_soc.dut.awready} \
    {tb_soc.dut.bvalid} \
    {tb_soc.dut.paddr[31:0]} \
    {tb_soc.dut.pwrite} \
    {tb_soc.dut.pwdata[31:0]} \
    {tb_soc.dut.psel_uart} \
    {tb_soc.dut.penable} \
    {tb_soc.dut.pready_uart} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 240 330
