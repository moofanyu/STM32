# Milestone 2 – Digital Input & Serial Telemetry

## Objective
To implement digital input and USART2 serial communication
using bare-metal CMSIS C programming on the STM32F401 Black Pill.

## Hardware Components
- STM32F401 Black Pill
- 3.3V USB-to-TTL serial adapter
- Jumper wires
- On-board KEY button

## Hardware Connections

| STM32 Pin | Connection |
|---|---|
| PA0 | On-board KEY button |
| PA2 | Adapter RXD |
| PA3 | Adapter TXD |
| GND | Adapter GND |

## Implementation
- GPIO digital input with internal pull-up resistor.
- Falling-edge detection for button presses.
- USART2 serial communication at 9600 baud.
- Button debouncing using a software delay loop.
- Serial telemetry displayed through PuTTY.

## Expected Results
- A system initialization message appears in PuTTY.
- An event message is displayed when the KEY button is pressed.

## Demonstration Video
YouTube Link: [Insert demonstration video link here]
