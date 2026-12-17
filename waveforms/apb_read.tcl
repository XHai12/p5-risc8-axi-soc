set signals [list \
    {tb_soc.clk} \
    {tb_soc.uart_rx} \
    {tb_soc.dut.araddr[31:0]} \
    {tb_soc.dut.arvalid} \
    {tb_soc.dut.arready} \
    {tb_soc.dut.rdata[31:0]} \
    {tb_soc.dut.rresp[1:0]} \
    {tb_soc.dut.rvalid} \
    {tb_soc.dut.rready} \
    {tb_soc.dut.paddr[31:0]} \
    {tb_soc.dut.pwrite} \
    {tb_soc.dut.prdata_uart[31:0]} \
    {tb_soc.dut.psel_uart} \
    {tb_soc.dut.penable} \
    {tb_soc.dut.pready_uart} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 0 32000
