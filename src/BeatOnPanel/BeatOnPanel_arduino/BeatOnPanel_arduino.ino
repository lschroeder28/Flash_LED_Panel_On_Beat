#include <RGBmatrixPanel.h>
#include <LiquidCrystal.h>
#include <BigCrystal.h>

LiquidCrystal lcd(7, 6, 5, 4, 3, 2);
BigCrystal bigLcd(&lcd);

// Pins for Arduino Mega + 32x32 RGB LED Matrix
#define CLK 11
#define OE   9
#define LAT 10
#define A   A0
#define B   A1
#define C   A2
#define D   A3
#define E   A15

#define WIDTH 32
#define HEIGHT 32

RGBmatrixPanel matrix(A, B, C, D, CLK, LAT, OE, false, WIDTH);

const int NUM_PIXELS = WIDTH * HEIGHT;
const int FRAME_BYTES = NUM_PIXELS * 2;

void setup() {
  Serial.begin(115200);
  matrix.begin();
  matrix.fillScreen(0);
}

void loop() {
  // 1. Wait for the 0xFF start-of-frame sync byte
  if (Serial.available() > 0) {
    if (Serial.read() == 0xFF) {
      
      // 2. Read all 2,048 pixel bytes (2 bytes per pixel)
      for (int i = 0; i < NUM_PIXELS; i++) {
        // Wait for both hi and lo bytes to arrive
        while (Serial.available() < 2) {
          // Wait for incoming serial bytes
        }
        uint8_t hi = Serial.read();
        uint8_t lo = Serial.read();
        uint16_t color565 = (hi << 8) | lo;

        int x = i % WIDTH;
        int y = i / WIDTH;
        matrix.drawPixel(x, y, color565);
      }
      
      // 3. Tell Processing we are ready for the next frame!
      if (analogRead(E) == 0) {
        Serial.write('A');
      }
      else {
        Serial.write('K');
      }
    }
  }
}
