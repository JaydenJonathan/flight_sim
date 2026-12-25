float cx;
float cy;
float cz;
float vel;
float pitch;
float roll;
// humble beginings of a basic flight sim 

// no AI was used in generation of this code, but for all maths
// and physics alongside debugging was assisted by AI

void setup(){
   size(300, 300, P3D);
   cx = 0;
   cy = -50;
   cz = 0;
   vel = 0;
   pitch = 30;
}


float lift(float v, float cl, float area) {
  return 0.1 * 1.225 * v * v * area * cl;
}

void draw(){
  background(0, 0, 200);
  
  camera(cx, cy, cz, cx, cy + pitch, cz - 1000, 0, 1, 0);
  
  drawBiplane();
  rectMode(CENTER);
  fill(0);
  stroke(0, 255, 0);
  int s = 100;
  float gz = floor(cz / s) * s;
  translate(0, 0, gz);
  rotateX(HALF_PI);
  for (int i = -1500; i <= 1500; i += s) {
    line(i, -1500, i, 1500);
  }
  for (int j = -1500; j <= 1500; j += s) {
    line(-1500, j, 1500, j);
  }
  cz -= vel;
  cy -= lift(vel/2, -pitch/1000, 40) * cos(roll) - 10;
  cx -= sin(roll) * vel * 0.5;
  if (cy > -50) {
    cy = -50;
  }
  vel = max(vel, 0);
  pitch = constrain(pitch, -400, 400);
  
  drawHUD();
}

void keyPressed(){
  if (key == 'w') {
    vel += 2;
  } else if (key == 's'){
    vel -= 2;
  }
  
  if (key == 'w') {
    vel += 1;
  } else if (key == 's'){
    vel -= 1;
  }
  if (key == 'q') {
    roll -= 0.1;
  } else if (key == 'e'){
    roll += 0.1;
  }
  
  if (keyCode == UP) {
    pitch -= 30;
  }
  else if (keyCode == DOWN) {
    pitch += 30;
  }
}

void drawHUD() {
  camera(); // reset to screen-pixel space
  hint(DISABLE_DEPTH_TEST);

  fill(0, 255, 0);
  stroke(0, 255, 0);
  strokeWeight(1);
  textSize(11);
  textAlign(LEFT, TOP);

  float alt = -cy - 50;          // ground = 0
  float pitchDeg = degrees(atan2(-pitch, 1000));

  text("VEL  " + nf(vel, 1, 1), 10, 10);
  text("ALT  " + int(alt),       10, 24);
  text("ROLL " + int(degrees(roll)), 10, 38);
  text("PIT  " + int(pitchDeg),  10, 52);

  // center crosshair
  line(width/2 - 8, height/2, width/2 + 8, height/2);
  line(width/2, height/2 - 8, width/2, height/2 + 8);

  // tilting artificial horizon
  pushMatrix();
  translate(width/2, height/2);
  rotate(roll);
  stroke(0, 180, 0);
  line(-50, 0, 50, 0);
  popMatrix();

  hint(ENABLE_DEPTH_TEST);
}

void drawBiplane() {
  pushMatrix();
  // place ahead of camera, slightly below (remember +Y is down)
  translate(cx, cy + 35, cz - 220);
  scale(0.8);
  rotateZ(roll);
  stroke(0);
  strokeWeight(1);

  // fuselage
  fill(180, 40, 40);
  box(18, 18, 90);

  // engine + spinning propeller
  fill(80);
  translate(0, 0, -55);
  box(20, 20, 20);
  pushMatrix();
  translate(0, 0, -12);
  rotateZ(frameCount * 0.5);
  fill(220, 220, 220);
  box(70, 4, 4);
  popMatrix();
  translate(0, 0, 55);

  // upper wing
  fill(220, 200, 60);
  translate(0, -28, 0);
  box(130, 6, 32);
  translate(0, 28, 0);

  // lower wing
  translate(0, 12, 0);
  box(110, 6, 30);
  translate(0, -12, 0);

  // struts
  stroke(200);
  strokeWeight(3);
  line(-45, -28, -12, -45, 12, -12);
  line(-45, -28,  12, -45, 12,  12);
  line( 45, -28, -12,  45, 12, -12);
  line( 45, -28,  12,  45, 12,  12);
  strokeWeight(1);

  // tail
  fill(180, 40, 40);
  translate(0, 0, 55);
  box(50, 4, 18);
  translate(0, -18, 0);
  box(4, 32, 18);
  translate(0, 18, -55);

  // cockpit
  fill(60, 120, 200);
  translate(0, -14, -5);
  box(14, 10, 20);

  popMatrix();
}
