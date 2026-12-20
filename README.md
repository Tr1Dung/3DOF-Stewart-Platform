<h1 align="center">3-DOF Stewart Platform</h1>

<p align="center">
  <img width="400" alt="zU_Y-5Q1" src="https://github.com/user-attachments/assets/c0f61896-af74-4106-bda9-7770300652b1" />
</p>

A 3-DOF (pitch, roll, heave) 3-RPS Stewart platform driven by three stepper-motor electric linear actuators and controlled by an STM32H753 microcontroller. Built as an RMIT University Vietnam engineering capstone, it serves as an academic demonstrator and as the base for ongoing work on vision-based ball balancing with closed-loop control.

**Hardware**
STM32H753, 3× DM542 drivers, actuator specs (200 mm stroke, 12 mm lead), 24V power supply.

**Build and flash**
1. Open /firmware in STM32CubeIDE → build → flash via ST-Link.
2. Putty manual input via serial communication.
3. Press Start/Stop button to Start and Stop the machine, respectively. An MCU reset brings all leg to home position.
4. In putty, 2 desired Mode is available: IMU (Sensor mode)/Manual.

**Repository layout**
| Folder | Contents |
|---|---|
| `Core/`, `Drivers/` | STM32H753 firmware (inverse kinematics, stepper drive, BNO055 IMU, serial comms) |
| `cad/digital_twin/` | SolidWorks parts and assembly used for the digital twin (base, platform, actuator cylinders) |
| `cad/industrial/` | SolidWorks model of the industrial platform (base, cover, ball joint, top linear-actuator mount, pin, control panel layout) and its assembly |
| `simulation/matlab/` | Simulink / Simscape Multibody models (Stewart model, controller algorithm, IMU, stepper motor, full digital twin), the generated `Stewart_Model_DataFile.m`, STEP geometry and a simulation video |

The industrial assembly also uses a pillow block (KP08) and a ZT-SMTA1-100 stepper motor model. These are vendor parts and are not included, so they show as missing when the assembly opens.

**Running the simulation**
1. Open MATLAB with Simulink and Simscape Multibody installed.
2. Run `simulation/matlab/setup_simulation.m`. It adds the folder to the path so the models find the data file and STEP geometry.
3. Open `Stewart_Model.slx`, `Stewart_Controller_Algorithm.slx` or `Full_Digital_Twin.slx`.
