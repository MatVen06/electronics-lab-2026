# Car Parking System Report

**Authors:** Group `gamboge` (`gamboge_faraday`, `gamboge_thevenin`, `gamboge_bohr`, `gamboge_planck`)
**Date:** December 2, 2026  

## Objectives and Specification

The objective of this laboratory experience is to design, implement, and verify a digital control system for a car parking access gate using VHDL. The system manages vehicle entry by validating a user-entered password and providing visual feedback through LEDs and seven-segment displays.

**Key Specifications & Constraints:**
* **User Interface:** Inputs consist of password switches, entry sensors/triggers, and an active-low asynchronous reset (`reset_n`). Outputs drive status LEDs and two seven-segment displays.
* **Timing & Stability:** Once the system enters the password-waiting state, the password inputs must remain stable for a window of 10 clock cycles. Upon validation, status LEDs must blink for a duration of 3 clock cycles.


## Block Diagram

To keep the design modular and simplify debugging, we partitioned the system into a **Control Unit (FSM)** and **Datapath** architecture, joined by a top-level system. We have an image in the repository.


* **Top-Level Entity:** Instantiates the FSM and datapath, handling internal signal routing between the two modules.
* **FSM:** Manages the operational states of the parking gate (such as `IDLE` and `WAIT_PASSWORD`), dictating when timers should run and what messages the displays should show.
* **Datapath:** Executes the timing operations, evaluates password inputs, and drives the external LED and display hardware.

---

## Components

### FSM 
We structured the FSM using a three-process methodology, separating the state register, next-state combinational logic, and output logic. Decoupling these blocks made isolating state-transition bugs significantly easier during early testing. To prevent glitches on the display control lines, we encoded the control signals for the two seven-segment displays independently using 3-bit Gray code.

### Datapath (Shared Counter & Display Logic)
Rather than instantiating separate timers for the 10-cycle password window and the 3-cycle LED blink duration, we designed a single, shared 4-bit counter in the datapath. Depending on the control signal received from the FSM, the counter dynamically adjusts its terminal count to either 3 or 10. 

The seven-segment display decoders were implemented outside the clocked process using concurrent conditional assignments. This kept the sequential logic clean and avoided introducing a 1-clock-cycle latency to the display outputs.

## Results

### Behavioral Simulation
We developed a testbench covering all four scenarios specified in the lab handout. 
All four simulation scenarios executed without errors, confirming expected state transitions and timing behavior. We give a screenshot in the repository.



## Credits

* System architecture and FSM state diagrams were developed collaboratively by Group `gamboge` based on the laboratory handout specifications provided by the course instructors. To get started, we mainly took inspiration from the impulse measurement system exercise seen in class.