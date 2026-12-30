# Milestone 5 – Full System Integration

## Objective
To develop a moisture-monitoring and irrigation control
system using bare-metal CMSIS C and ARM Assembly programming
on the STM32F401 Black Pill.

The system integrates ADC sampling, non-blocking scheduling,
interrupt-driven input, serial telemetry, LED bar graph
display and hysteresis pump control.

## Hardware Components

- STM32F401CCU6 Black Pill
- 3.3V USB-to-TTL serial adapter
- 10k ohm potentiometer
- 4 LEDs
- 4 x 220 ohm resistors
- Breadboard
- Jumper wires
- USB-C cable
- ST-Link V2 debugger (for register verification)

## Hardware Connections

| STM32 Pin | Connection |
|---|---|
| PA0 | On-board KEY button |
| PA1 | Potentiometer output |
| PA2 | Adapter RXD |
| PA3 | Adapter TXD |
| PB12 | LED 1 |
| PB13 | LED 2 |
| PB14 | LED 3 |
| PB15 | LED 4 |
| PC13 | On-board LED representing the pump |
| 3.3V | Potentiometer supply |
| GND | Common ground |

## Implementation

- ADC1 reads the analog voltage from the potentiometer.
- SysTick generates a 1 ms system tick.
- Non-blocking scheduling samples the ADC every 100 ms.
- Four LEDs display the ADC reading as a bar graph.
- EXTI0 interrupt handles the KEY button.
- USART2 receive interrupt handles keyboard commands.
- ARM Assembly converts RAW values into millivolts.
- Hysteresis control determines the pump output state.
- Serial telemetry displays the reading and pump status
  through PuTTY at 9600 baud.

## Assembly Implementation

The adc_to_mv.s file performs the following conversion:

MV = (RAW x 3300) / 4095

The Assembly function adc_to_mv() is called from main.c
to convert 12-bit ADC values into millivolts.

## Hysteresis Pump Control

| RAW ADC Value | Pump Status |
|---|---|
| Below 1200 | PUMP ON |
| 1200 to 1800 | Maintain previous state |
| Above 1800 | PUMP OFF |

Hysteresis prevents repeated switching when the ADC reading
fluctuates near the threshold.

The on-board PC13 LED represents the pump output.
The LED is active-low.

## UART Commands

| Command | Function |
|---|---|
| m | Switch to millivolts (MV) |
| r | Switch to raw values (RAW) |
| KEY button | Toggle between RAW and MV modes |

## Timing Analysis

- SysTick interval: 1 ms
- ADC sampling interval: 100 ms
- Sampling frequency: 10 Hz
- UART baud rate: 9600 bps
- UART frame: 8N1 (10 bits per character)

Transmission time per character:

10 / 9600 = 1.042 ms

For one telemetry line and one EVENT message:

(19 + 16) x 1.042 = 36.46 ms

If both a button event and a UART command are processed
in the same loop iteration, the transmission time is:

(19 + 16 + 16) x 1.042 = 53.13 ms

Both estimates are below the 100 ms sampling interval,
with additional time required for ADC conversion and
program execution.

The sampling rate should be verified during hardware testing.

## Expected Results

- The ADC reading changes when the potentiometer is rotated.
- The four LEDs respond to the ADC value.
- The pump LED turns ON when RAW is below 1200.
- The pump LED turns OFF when RAW is above 1800.
- The pump retains its previous state between the thresholds.
- The KEY button and UART commands switch RAW and MV modes.
- PuTTY displays both the sensor reading and pump status.
- Sampling continues while other system functions operate.

## Example Serial Output

RAW=1050 PUMP=ON

RAW=1500 PUMP=ON

RAW=2000 PUMP=OFF

## Source Files

- Src/main.c
- Src/adc_to_mv.s
- CMSIS library
- Startup files
- STM32CubeIDE project configuration files
