# Juice Spectrometer STM32

A USB spectrophotometer for identifying apple, blackcurrant, orange and pineapple juices and estimating their concentration in water. See Appendix A of the report for parts, assembly, calibration and operating instructions.

## Hardware and firmware

- Print the six parts using the [Bambu Studio project](Hardware/V15.1-Complete-P2S.3mf). Use the [OpenSCAD model](Hardware/V15.1-Direct.scad) to edit the parts. See Section A.3 of the report for the wiring diagram.
- Program the STM32F103C8T6 with the [firmware image](DeviceFirmware/JuiceSpectrometer.hex) using STM32CubeProgrammer and ST-LINK over SWD. Verify the download before disconnecting the programmer.

## Desktop application 2.2

| Platform | Download |
| --- | --- |
| macOS 12 or later, Intel or Apple Silicon | [Mac application](Mac/JuiceSpectrometer-macOS.zip) |
| Windows 10 or 11, Intel or AMD | [Windows x64](Windows/v2.2/Juice%20Spectrometer%20STM32%202.2%20x64.exe) |
| Windows 11 on Arm | [Windows ARM64](Windows/v2.2/Juice%20Spectrometer%20STM32%202.2%20ARM64.exe) |

Connect the instrument with a USB data cable. Extract the Mac application or run the Windows executable. Choose a writable folder and wait for **STM32 connected**. Use **Calibrate water** with pure water before **Measure sample**. The reference spectra are built in. Check a new instrument with known standards.

## Source code

- [Firmware source](DeviceFirmware/JuiceSpectrometer-STM32CubeIDE.zip) — extract and import the JuiceSpectrometer project into STM32CubeIDE. Select Release and build.
- [Software source](SoftwareSource-v2.2.zip) — extract the archive and keep Mac, Shared and Windows together. From the extracted folder run `zsh Mac/build.command` with Xcode Command Line Tools on macOS. With Zig 0.14.1, run `Windows\build-v22.cmd` on Windows or `sh Windows/build-v22.sh` on macOS or Linux.

## Licences

Copyright (c) 2026 Qihan Zhao for the original hardware designs and software.

- **Hardware** — The original mechanical designs in the OpenSCAD and 3MF files under `Hardware/` are licensed under the [CERN Open Hardware Licence Version 2 – Permissive (CERN-OHL-P-2.0)](LICENSE-HARDWARE.txt). Keep applicable notices when sharing the designs. If you distribute modified designs, include the date and a brief description of your changes. Give recipients of physical products access to the applicable notices.
- **Software** — The original STM32 firmware code and the macOS and Windows application code are licensed under the [MIT License](LICENSE-SOFTWARE.txt). Include the copyright and permission notices with copies or substantial portions of the software.

### Third-party components

Third-party code, including vendor-supplied startup and configuration files, retains its own terms. The following notices are included in the [firmware source archive](DeviceFirmware/JuiceSpectrometer-STM32CubeIDE.zip). Paths are relative to the extracted `JuiceSpectrometer/` directory.

| Component | Licence | Notice |
| --- | --- | --- |
| CMSIS core | Apache-2.0 | `Drivers/CMSIS/LICENSE` |
| CMSIS device files | Apache-2.0 | `Drivers/CMSIS/Device/License.md` |
| STM32F1 HAL driver | BSD-3-Clause | `Drivers/STM32F1xx_HAL_Driver/LICENSE.md` |
| STM32 USB Device Library | Applicable package licence, or ST SLA0044 if none applies | `Middlewares/STM32_USB_Device_Library/LICENSE.md` |
