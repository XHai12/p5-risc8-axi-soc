set signals [list \
    {tb_soc.clk} \
    {tb_soc.pwm_out} \
    {tb_soc.cap_in} \
    {tb_soc.timer_irq} \
    {tb_soc.dut.u_timer.u_timer.cnt[15:0]} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 25800 32000
