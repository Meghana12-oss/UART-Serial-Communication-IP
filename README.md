# UART-Serial-Communication-IP
UART Transmitter and Receiver using Verilog HDL
# UART – Serial Communication IP

## 1. Project Description
This project implements a UART (Universal Asynchronous Receiver Transmitter) using Verilog HDL. It demonstrates serial communication between a transmitter and receiver.

## 2. Objectives
- To design a UART transmitter using Verilog HDL.
- To design a UART receiver using Verilog HDL.
- To understand FSM-based RTL design.
- To verify serial data transmission and reception through simulation.

## 3. Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog 12.0
- EPWave

## 4. Project Modules
- UART Transmitter
- UART Receiver
- UART Top Module
- Testbench

## 5. Working Principle
The transmitter converts 8-bit parallel data into serial data. The receiver accepts the serial data and converts it back into 8-bit parallel data. The transmitter output is connected directly to the receiver input for loopback testing.

## 6. Simulation Input
Input Data: `10100101`

## 7. Simulation Output
```text
UART Integration Completed
Transmitted Data = 10100101
Received Data = 10100101
INTEGRATION TEST PASSED
```

## 8. Result
The UART transmitter and receiver were successfully designed and simulated using Verilog HDL. The received data matched the transmitted data.

## 9. Conclusion
The project demonstrates successful UART serial communication using Verilog HDL and FSM-based design. The simulation verifies correct transmission and reception of 8-bit data.
10. UART Block Diagram
<img width="480" height="319" alt="image" src="https://github.com/user-attachments/assets/c65be4ee-605f-450e-8dd0-ce1f457684d6" />
11. Simulation Waveform
<img width="959" height="272" alt="waveform" src="https://github.com/user-attachments/assets/5eb4741d-d270-426b-8212-33e70fbe2d12" />
12. Simulation Output
<img width="960" height="540" alt="simulation_output" src="https://github.com/user-attachments/assets/8b7d024f-3344-4016-948d-18006402a6ef" />
13. Final Result
The UART transmitter and receiver successfully communicated through a loopback connection. The transmitted 8-bit data was received correctly, confirming the successful operation of the UART design.
