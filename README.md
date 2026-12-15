# Flash_LED_Panel_On_Beat
Arduino IDE and Processing code to flash an LED panel to the beat of a song

## System Summary
This code allows for an LED panel to display a light pattern that flashes to the beat of an uploaded .mp3 file. The physical panel is wired to an Arduino Mega 2560 which facilitates communication between the LED panel and Processing, a software for designing and creating graphics. Additionally, a button behind the LED panel connects to the Arduino and changes the display on the LED panel.

## User Guide
1. Plug the 5V power supply into the wall, ensuring that it is properly connected to the LED panel
2. Plug the USB port connected to the Arduino into your computer
3. Ensure both Arduino IDE and Processing are installed into your computer
    - Arduino IDE download instructions can be found here
    - Processing download instructions can be found here
4. Download the .zip file of code included below and extract all
5. Open `BeatOnPanel_arduino.ino` and `BeatOnPanel_processing.pde` in Arduino IDE and Processing respectively
6. Ensure that line 46 in the Processing code (`String portName = Serial.list()[0];`) calls the port on your computer that the Arduino is connected to
7. First upload the Arduino code and wait until the lights on the Arduino Mega have stopped flashing
8. Now, run the Processing code and enjoy the show!

Notes: 
- To change the song either:
    1. Choose from the list of .mp3 files in the data folder within BeatOnPanel_processing and change "midnight_sun.mp3" in line 29 in the Processing code to “your_choice.mp3”
    2. Upload your own .mp3 file into the data folder and change "midnight_sun.mp3" in line 29 in the Processing code to “your_song_name.mp3”
- To change the switch the design of the LED panel set mainPattern in line 18 of the Processing code to true
- Hold down the button behind the LED panel to flash a uniform color to the beat

## Bill of Materials
- HUB75 32x32 RGB LED Panel - the central inspiration for the project
- 5V power supply - the power from the Arduino Mega was not sufficient to effectively power the LED panel
- Arduino Mega 2560 - an Arduino UNO does not have the processing power to control all LEDs on the 32x32 panel
- SPST push button - to temporarily change the design of the LED panel at any time

## Circuit Schematic
![schematic of arduino mega](/src/ArduinoSchematic.png)

Notes:
- The 32 pin connector on the bottom of the schematic is just an enlarged view of the 32 pin connector at the bottom of the Arduino (SchemaLite wouldn’t let me connect wires to that connector)
- The LED Panel is also connected to a 5V power supply by a direct plug

