set signals [list \
    {tb_soc.clk} \
    {tb_soc.uart_rx} \
    {tb_soc.dut.u_uart.u_rx.rx_meta} \
    {tb_soc.dut.u_uart.u_rx.rx_sync} \
    {tb_soc.dut.u_uart.u_rx.state[1:0]} \
    {tb_soc.dut.u_uart.u_rx.shreg[7:0]} \
    {tb_soc.dut.u_uart.u_rx.data[7:0]} \
    {tb_soc.dut.u_uart.u_rx.done} \
    {tb_soc.dut.u_uart.rx_buf[7:0]} \
    {tb_soc.dut.u_uart.rx_valid} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 31200 34000
