import processing.serial.*;
import ddf.minim.*;
import ddf.minim.analysis.*;

Minim minim;
AudioPlayer song;
BeatDetect beat;
BeatListener bl;

Serial megaPort;
PGraphics canvas;
PGraphics blank_canvas;

int panelW = 32;
int panelH = 32;
boolean readyToSend = true;
boolean sendBlank = false;
boolean mainPattern = false;

void setup() {
  size(100, 100);
  surface.setVisible(false);
  
  canvas = createGraphics(panelW, panelH);
  blank_canvas = createGraphics(panelW, panelH);
  
  minim = new Minim(this);
  
  song = minim.loadFile("midnight_sun.mp3", 2048);
  song.play();
  // a beat detection object that is FREQ_ENERGY mode that 
  // expects buffers the length of song's buffer size
  // and samples captured at songs's sample rate
  beat = new BeatDetect(song.bufferSize(), song.sampleRate());
  // set the sensitivity to 300 milliseconds
  // After a beat has been detected, the algorithm will wait for 300 milliseconds 
  // before allowing another beat to be reported. You can use this to dampen the 
  // algorithm if it is giving too many false-positives. The default value is 10, 
  // which is essentially no damping. If you try to set the sensitivity to a negative value, 
  // an error will be reported and it will be set to 10 instead. 
  beat.setSensitivity(10);  
  //bl = new BeatListener(beat, song);  
  
  // Print available ports to console and select your Mega's index
  printArray(Serial.list());
  String portName = Serial.list()[0];
  megaPort = new Serial(this, portName, 115200);
  megaPort.buffer(1);
  
  // Wait 2 seconds for Arduino Mega auto-reset on serial connect
  delay(2000);
}

void draw() {  
  beat.detect(song.mix);
  
  blank_canvas.beginDraw();
  blank_canvas.pushMatrix();
  blank_canvas.background(20);
  
  if (beat.isKick()) {
    blank_canvas.background(254, 52, 126);
  }
  
  if (beat.isSnare()) {
    blank_canvas.background(5, 217, 255);
  }
  
  if (beat.isHat()) {
    blank_canvas.background(31, 255, 15);
  }
  
  blank_canvas.popMatrix();
  blank_canvas.endDraw();
  
  canvas.beginDraw();
  canvas.background(0);
  
  canvas.pushMatrix();
  canvas.translate(panelW, 0); // Move origin to bottom-right
  canvas.rotate(HALF_PI); 
  
  //canvas.fill(254, 52, 126);
  //canvas.stroke(254, 52, 126);
  //canvas.ellipse(8, 8, 6, 6);
  
  if (mainPattern) {
    canvas.textSize(12);
    canvas.textAlign(0, CENTER);
    
    
    if(beat.isKick()) {
        canvas.fill(254, 52, 126);
        canvas.stroke(254, 52, 126);
        canvas.text("PARTY", 0, 6);
    }
    if(beat.isSnare()) {
        canvas.fill(5, 217, 255);
        canvas.stroke(5, 217, 255);
        canvas.text("PARTY", 0, 16);
    }
    if(beat.isHat()) {
        canvas.fill(31, 255, 15);
        canvas.stroke(31, 255, 15);
        canvas.text("PARTY", 0, 26);
    }
    
    else {
      canvas.fill(100);
      canvas.stroke(75);
      canvas.text("PARTY", 0, 6);
      canvas.text("PARTY", 0, 16);
      canvas.text("PARTY", 0, 26);
    }
  }
  
  else {
    //canvas.fill(50);
    //canvas.stroke(50);
    
    if(beat.isKick()) {
      canvas.fill(254, 52, 126);
      canvas.stroke(254, 52, 126);
      
      float circle1X = (cos(frameCount * 0.4) + 2) * (panelW / 4.0);
      float circle1Y = (sin(frameCount * 0.4) + 2) * (panelH / 4.0);
      //float size1 = (sin(frameCount * 0.2) + 1.5) * (panelH / 12.0);
      canvas.ellipse(circle1X, circle1Y, 6, 6);
      
      float circle2X = (cos((frameCount - 3) * 0.4) + 2) * (panelW / 4.0);
      float circle2Y = (sin((frameCount - 3) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle2X, circle2Y, 6, 6);
      
      float circle3X = (cos((frameCount - 6) * 0.4) + 2) * (panelW / 4.0);
      float circle3Y = (sin((frameCount - 6) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle3X, circle3Y, 6, 6);
      
      float circle4X = (cos((frameCount - 9) * 0.4) + 2) * (panelW / 4.0);
      float circle4Y = (sin((frameCount - 9) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle4X, circle4Y, 6, 6);
      
      float circle5X = (cos((frameCount - 12) * 0.4) + 2) * (panelW / 4.0);
      float circle5Y = (sin((frameCount - 12) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle5X, circle5Y, 6, 6);
    }
    
    if(beat.isSnare()) {
      canvas.fill(5, 217, 255);
      canvas.stroke(5, 217, 255);
      
      float circle1X = (cos(frameCount * 0.4) + 2) * (panelW / 4.0);
      float circle1Y = (sin(frameCount * 0.4) + 2) * (panelH / 4.0);
      //float size1 = (sin(frameCount * 0.2) + 1.5) * (panelH / 12.0);
      canvas.ellipse(circle1X, circle1Y, 6, 6);
      
      float circle2X = (cos((frameCount - 3) * 0.4) + 2) * (panelW / 4.0);
      float circle2Y = (sin((frameCount - 3) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle2X, circle2Y, 6, 6);
      
      float circle3X = (cos((frameCount - 6) * 0.4) + 2) * (panelW / 4.0);
      float circle3Y = (sin((frameCount - 6) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle3X, circle3Y, 6, 6);
      
      float circle4X = (cos((frameCount - 9) * 0.4) + 2) * (panelW / 4.0);
      float circle4Y = (sin((frameCount - 9) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle4X, circle4Y, 6, 6);
      
      float circle5X = (cos((frameCount - 12) * 0.4) + 2) * (panelW / 4.0);
      float circle5Y = (sin((frameCount - 12) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle5X, circle5Y, 6, 6);
    }
    
    if(beat.isHat()) {
      canvas.fill(31, 255, 15);
      canvas.stroke(31, 255, 15);
      
      float circle1X = (cos(frameCount * 0.4) + 2) * (panelW / 4.0);
      float circle1Y = (sin(frameCount * 0.4) + 2) * (panelH / 4.0);
      //float size1 = (sin(frameCount * 0.2) + 1.5) * (panelH / 12.0);
      canvas.ellipse(circle1X, circle1Y, 6, 6);
      
      float circle2X = (cos((frameCount - 3) * 0.4) + 2) * (panelW / 4.0);
      float circle2Y = (sin((frameCount - 3) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle2X, circle2Y, 6, 6);
      
      float circle3X = (cos((frameCount - 6) * 0.4) + 2) * (panelW / 4.0);
      float circle3Y = (sin((frameCount - 6) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle3X, circle3Y, 6, 6);
      
      float circle4X = (cos((frameCount - 9) * 0.4) + 2) * (panelW / 4.0);
      float circle4Y = (sin((frameCount - 9) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle4X, circle4Y, 6, 6);
      
      float circle5X = (cos((frameCount - 12) * 0.4) + 2) * (panelW / 4.0);
      float circle5Y = (sin((frameCount - 12) * 0.4) + 2) * (panelH / 4.0);
      canvas.ellipse(circle5X, circle5Y, 6, 6);
    }
    
    else {
      canvas.fill(100);
      canvas.stroke(100);
      
      float circle1X = (cos(frameCount * 0.4) + 1) * (panelW / 2.0);
      float circle1Y = (sin(frameCount * 0.4) + 1) * (panelH / 2.0);
      //float size1 = (sin(frameCount * 0.2) + 1.5) * (panelH / 12.0);
      canvas.ellipse(circle1X, circle1Y, 6, 6);
      
      float circle2X = (cos((frameCount - 3) * 0.4) + 1) * (panelW / 2.0);
      float circle2Y = (sin((frameCount - 3) * 0.4) + 1) * (panelH / 2.0);
      canvas.ellipse(circle2X, circle2Y, 6, 6);
      
      float circle3X = (cos((frameCount - 6) * 0.4) + 1) * (panelW / 2.0);
      float circle3Y = (sin((frameCount - 6) * 0.4) + 1) * (panelH / 2.0);
      canvas.ellipse(circle3X, circle3Y, 6, 6);
      
      float circle4X = (cos((frameCount - 9) * 0.4) + 1) * (panelW / 2.0);
      float circle4Y = (sin((frameCount - 9) * 0.4) + 1) * (panelH / 2.0);
      canvas.ellipse(circle4X, circle4Y, 6, 6);
      
      float circle5X = (cos((frameCount - 12) * 0.4) + 1) * (panelW / 2.0);
      float circle5Y = (sin((frameCount - 12) * 0.4) + 1) * (panelH / 2.0);
      canvas.ellipse(circle5X, circle5Y, 6, 6);
    }
  }

  canvas.popMatrix();
  canvas.endDraw();

  if (readyToSend) {
    sendFrame(canvas);
  }
  
  if (sendBlank) {
    sendFrame(blank_canvas);
  }
}

void serialEvent(Serial p) {
  if (p.read() == 'K'){
     readyToSend = true;
  }
  else {
    sendBlank = true;
  }
}

void sendFrame(PGraphics pg) {
  readyToSend = false;
  sendBlank = false;
  pg.loadPixels();
  byte[] buffer = new byte[1 + (panelW * panelH * 2)];
  buffer[0] = (byte) 0xFF; // Start-of-frame sync byte
  
  int idx = 1;
  for (int i = 0; i < pg.pixels.length; i++) {
    color c = pg.pixels[i];
    int r = (c >> 16) & 0xFF;
    int g = (c >> 8) & 0xFF;
    int b = c & 0xFF;
    
    // Convert 24-bit RGB to 16-bit RGB565
    int rgb565 = ((r & 0xF8) << 8) | ((g & 0xFC) << 3) | (b >> 3);
    byte hi = (byte) ((rgb565 >> 8) & 0xFF);
    byte lo = (byte) (rgb565 & 0xFF);
    
    // Prevent pixel data from matching the 0xFF sync byte
    if (hi == (byte) 0xFF) hi = (byte) 0xFE;
    if (lo == (byte) 0xFF) lo = (byte) 0xFE;
    
    buffer[idx++] = hi;
    buffer[idx++] = lo;
  }
  megaPort.write(buffer);
}

void stop() {
  // always close Minim audio classes when you are finished with them
  song.close();
  // always stop Minim before exiting
  minim.stop();
  // this closes the sketch
  super.stop();
  readyToSend = false;
}
