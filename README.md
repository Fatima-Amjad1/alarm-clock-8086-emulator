# Digital Clock & Alarm System (8086 Assembly)

A Digital Clock and Alarm System developed using **8086 Assembly Language** in EMU8086. The program displays the current system time in HH:MM:SS format and allows users to set a custom alarm.

## Features
- Real-time digital clock display (HH:MM:SS).
- Custom alarm setting.
- Two-digit hour and minute input.
- Automatic time monitoring.
- Personalized wake-up alarm message.
- BIOS and DOS interrupt handling.

## Technologies Used
- 8086 Assembly Language
- EMU8086 Emulator
- DOS Interrupts (INT 21h)
- BIOS Interrupts (INT 10h, INT 16h)
- System Time Service (INT 21h, AH=2Ch)

## How It Works
1. Displays the current system time.
2. Press any key to set an alarm.
3. Enter the desired alarm hour (00–23).
4. Enter the desired alarm minute (00–59).
5. The program continuously checks the system time.
6. When the specified time is reached, a personalized wake-up message appears.

## How to Run
1. Open the `.asm` file in EMU8086.
2. Compile and emulate the program.
3. Run the program and follow the on-screen instructions.

## Project Type
Academic Project | Computer Architecture | 8086 Assembly Language

## Author
Fatima Amjad
