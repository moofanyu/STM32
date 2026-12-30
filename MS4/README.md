# Milestone 4 – Non-Blocking Scheduling & Interrupt-Driven Input

## Objective
To implement non-blocking scheduling and interrupt-driven
input using bare-metal CMSIS C and ARM Assembly programming
on the STM32F401 Black Pill.

## Hardware Components
- STM32F401CCU6 Black Pill
- 3.3V USB-to-TTL serial adapter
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
| PA2 | Adapter RXD |
| PA3 | Adapter TXD |
| PB12 | LED 1 |
| PB13 | LED 2 |
| PB14 | LED 3 |
| PB15 | LED 4 |
| GND | Common ground |

## Implementation

- SysTick timer generates a 1 ms system tick.
- Non-blocking scheduling executes the sampling task
  every 100 ms (10 Hz).
- A simulated 12-bit ADC counter generates RAW values.
- Four LEDs display the simulated reading as a bar graph.
- EXTI0 interrupt handles the KEY button.
- Non-blocking button debouncing prevents repeated events.
- USART2 receive interrupt handles keyboard commands.
- ARM Assembly converts RAW values into millivolts.
- Serial telemetry is displayed through PuTTY at 9600 baud.

## Assembly Implementation

The adc_to_mv.s file implements the conversion:

MV = (RAW x 3300) / 4095

The Assembly function adc_to_mv() is called from main.c
to perform the conversion using integer arithmetic.

## UART Commands

| Command | Function |
|---|---|
| m | Switch to millivolts (MV) |
| r | Switch to raw values (RAW) |
| KEY button | Toggle between RAW and MV modes |

## Expected Results

- Four LEDs progressively light up and repeat the sequence.
- Serial telemetry is updated every 100 ms.
- Pressing the KEY button switches between RAW and MV.
- Typing m or r switches the display mode.
- Each button press or valid command generates an EVENT message.
- Sampling continues without software delay loops.

## Source Files

- Src/main.c
- Src/adc_to_mv.s
- CMSIS library
- Startup files
- STM32CubeIDE project configuration files
