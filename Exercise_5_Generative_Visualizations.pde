float angle = 0; // Rotation angle
import peasy.*; // Import the library for PeasyCam for viewing 3D


PeasyCam cam; // Initiate PeasyCam

void setup() {
    fullScreen(P3D); // instead of size(800, 800, P3D);
    pixelDensity(displayDensity()); // Need this for my Retina Display to correct x,y for higher density display 
}

void draw() {

  // background(30);    // Clears the screen or don't use new background to fill screen with objects
  
  lights(); // Adds a different color to 3D object to create depth - (pointlight illumination)
  
  
//   Rotate cube around the new centered origin
//   rotateX(angle);
//   rotateY(angle * 0.7);
  
// Randomly generate stroke and color
  stroke(random(255), random(255), random(255)); // Instead of stroke(255);
  fill(random(255), random(255), random(255));

// Create random location x,y to use with translate
  float x = random(width);
  float y = random(height);
  
// Use translate and draw cube 
  pushMatrix(); // Save coordinate system
  translate(x, y, 0); // Move center of coordinate system to random spot
  box(40); // Draw a 40 pixel cube
  popMatrix(); // Restore coordinate system
  
// frameRate(2); // Slow down to see better 
//  angle += 0.02; // change angle of rotation for rotating object

}
