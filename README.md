# Low-Cost Spectrophotometer

This USB spectrophotometer identifies apple, blackcurrant, orange and pineapple juices and estimates their concentration in water. It uses an AS7343 spectral sensor, three LEDs and an STM32F103C8T6 Blue Pill board. The **Juice Spectrometer** desktop application displays the spectra and saves a CSV file for each scan.

To build the instrument, select **Code → Download ZIP** on GitHub and extract the archive. See **Appendix A of the project report** for the bill of materials, tools, wiring diagrams and illustrated assembly instructions. If your instrument is already assembled and programmed, go to [Desktop application](#desktop-application).

## Hardware

![Exploded view of the enclosure base, integrated optical mount, LED retainer, two lids and cuvette cap](3Ddesignfiles_and_drawings/Drawings/All-Parts.png)

Open the [assembly model](3Ddesignfiles_and_drawings/V15.1-All-Parts.scad) in OpenSCAD. Keep the [CAD folder](3Ddesignfiles_and_drawings/CAD/) beside it. Each part has its own editable model, listed below in the same order as the [six dimensioned drawings](3Ddesignfiles_and_drawings/Drawings/MechanicalDrawings.pdf). All dimensions are in millimetres.

| Printed part | OpenSCAD model |
| --- | --- |
| Enclosure base | [base.scad](3Ddesignfiles_and_drawings/CAD/base.scad) |
| Electronics lid | [electronics_lid.scad](3Ddesignfiles_and_drawings/CAD/electronics_lid.scad) |
| Optical lid | [optical_lid.scad](3Ddesignfiles_and_drawings/CAD/optical_lid.scad) |
| Cuvette cap | [cuvette_cap.scad](3Ddesignfiles_and_drawings/CAD/cuvette_cap.scad) |
| Integrated optical mount | [optical_mount.scad](3Ddesignfiles_and_drawings/CAD/optical_mount.scad) |
| LED retainer | [retainer.scad](3Ddesignfiles_and_drawings/CAD/retainer.scad) |

Open the [3MF project](3Ddesignfiles_and_drawings/V15.1-Complete-P2S.3mf) in Bambu Studio. It contains all six parts on three build plates for a Bambu Lab P2S with a 0.4 mm nozzle. Use black PLA, 0.20 mm layers and 15% gyroid infill. Keep the supplied orientations and manual supports for the optical mount. Print each plate once at 100% scale.

## Firmware

Follow **Sections A.3 and A.4** of the report for wiring and assembly. At Step 7, use the pin assignments in the Serial Wire Debug (SWD) table to connect the ST-LINK/V2 to the Blue Pill.

Open [JuiceSpectrometer.hex](DeviceFirmware/JuiceSpectrometer.hex) in STM32CubeProgrammer. Follow **Section A.5** to program the board over SWD and verify the firmware. Unplug the programmer from the computer before removing the SWD leads.

## Desktop application

Choose the file for your computer. On macOS, extract the ZIP and open `Juice Spectrometer.app`. On Windows, run the matching executable.

| Platform | Application file |
| --- | --- |
| macOS 12 or later, Apple silicon or Intel | [JuiceSpectrometer-macOS.zip](Mac/JuiceSpectrometer-macOS.zip) |
| Windows 10 or 11, Intel or AMD x64 | [Juice Spectrometer x64.exe](Windows/Juice%20Spectrometer%20x64.exe) |
| Windows 11 on Arm | [Juice Spectrometer ARM64.exe](Windows/Juice%20Spectrometer%20ARM64.exe) |

### First measurement

1. Connect the instrument with a USB data cable. Open the application, choose a folder for your CSV files and wait for **STM32 connected**.
2. Fill a clean cuvette with pure water, insert it and fit the cap. Click **Calibrate water** and wait for **Water ready**.
3. Rinse and refill the cuvette with the sample. Wipe the outside, insert it in the same orientation and refit the cap. Enter a **Sample ID** or leave it blank for automatic numbering. Click **Measure sample**.
4. Record the juice type and estimated concentration shown below the graph. These results appear only on screen. Click **Show files** to view the CSV files containing raw readings, transmittance and absorbance.

Repeat the water calibration after restarting the application, reconnecting the instrument or changing the output folder. The juice calibration curves are built in. Check a newly assembled instrument with known standards as described in Appendix A.

## Build from source

### Firmware source

Extract the [STM32CubeIDE project](DeviceFirmware/JuiceSpectrometer-STM32CubeIDE.zip), import the `JuiceSpectrometer` project into STM32CubeIDE, select **Release** and build.

### Desktop source

Extract the [desktop source archive](SoftwareSource-v2.2.zip) and keep `Mac`, `Shared` and `Windows` together. Run the appropriate command from the extracted `DesktopSource-v2.2` folder.

| Target | Build environment | Command |
| --- | --- | --- |
| macOS, Apple silicon and Intel | macOS with Xcode Command Line Tools | `zsh Mac/build.command` |
| Windows x64 | Windows Command Prompt with Zig 0.14.1 | `Windows\build-v22.cmd x64` |
| Windows ARM64 | Windows Command Prompt with Zig 0.14.1 | `Windows\build-v22.cmd ARM64` |
| Both Windows versions | macOS or Linux with Zig 0.14.1 | `sh Windows/build-v22.sh` |

If `zig rc` fails while building the Windows executables on macOS, run the two Windows commands above on a Windows machine.

## Licences

Copyright © 2026 Qihan Zhao.

- The original mechanical designs in the [OpenSCAD and 3MF files](3Ddesignfiles_and_drawings/) are licensed under the [CERN Open Hardware Licence Version 2 – Permissive (CERN-OHL-P-2.0)](LICENSE-HARDWARE.txt).
- The original STM32 firmware and desktop application code are licensed under the [MIT License](LICENSE-SOFTWARE.txt).

### Third-party components

Third-party code retains its own licence terms. The following paths are relative to the `JuiceSpectrometer` folder in the [firmware source archive](DeviceFirmware/JuiceSpectrometer-STM32CubeIDE.zip).

| Component | Licence | Notice |
| --- | --- | --- |
| CMSIS core | Apache-2.0 | `Drivers/CMSIS/LICENSE` |
| CMSIS device files | Apache-2.0 | `Drivers/CMSIS/Device/License.md` |
| STM32F1 HAL driver | BSD-3-Clause | `Drivers/STM32F1xx_HAL_Driver/LICENSE.md` |
| STM32 USB Device Library | Applicable package licence, or ST SLA0044 if none applies | `Middlewares/STM32_USB_Device_Library/LICENSE.md` |
