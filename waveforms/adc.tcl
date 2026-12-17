set signals [list \
    {tb_soc.clk} \
    {tb_soc.adc_sample} \
    {tb_soc.adc_dac[7:0]} \
    {tb_soc.adc_cmp} \
    {tb_soc.dut.u_adc.u_sar.done} \
    {tb_soc.dut.u_adc.u_sar.result[7:0]} \
]
gtkwave::addSignalsFromList $signals
gtkwave::setZoomRangeTimes 455 855
