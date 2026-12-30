@ adc_to_mv.s -- convert a 12-bit ADC code to millivolts
.syntax unified
.thumb
.text
.global adc_to_mv
.thumb_func

adc_to_mv:
    LDR R1, =3300
    MUL R0, R0, R1
    LDR R1, =4095
    UDIV R0, R0, R1
    BX LR
