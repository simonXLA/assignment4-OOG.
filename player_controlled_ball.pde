
//created ball object
class Ball {

  //Vectors used to control the ball's movement
  PVector position;
  PVector velocity;
  PVector acceleration;

  //Controls the size of the ball
  float radius = 13;

  //Controls how fast the ball can move and turn
  float maxspeed = 4.5;
  float magni = 0.35;

  //temporary variables so i can place ball freely on main tab
  Ball(float tempx, float tempy) {
    position = new PVector(tempx, tempy);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  //Updates the ball's movement
  void update() {
  //code for realistic orbit movement of fish is very similar to video example(because there is only one way to do it).
  //i did not directly copy the code and instead used it as a reference.
  //i will cite it here.

  //Shiffman, D. [The Coding Train]. (2015, july 30).
  //1.6: Vectors: Acceleration towards Mouse - The Nature of Code [video].YouTube.
  //https://www.youtube.com/watch?v=7eBLAgT0yUs&list=PLRqwX-V7Uu6aFlwukCmDf0-1-uSR7mklK&index=12

    PVector mouse = new PVector(mouseX, mouseY);
    PVector follow = PVector.sub(mouse, position);

    //Makes the ball move towards the mouse
    if (follow.mag() > 2) {
      follow.setMag(maxspeed);
    } else {
      follow.mult(0);
    }

    //Calculates the steering needed to change direction
    PVector steering = PVector.sub(follow, velocity);

    //Limits how quickly the ball can change direction
    steering.limit(magni);

    //Adds the steering to the acceleration
    acceleration.add(steering);

    velocity.add(acceleration);
    velocity.limit(maxspeed);
    position.add(velocity);

    //Resets acceleration for the next frame
    acceleration.mult(0);
  }

  //display function for ball
  void display() {
    fill(255);
    noStroke();
    ellipse(position.x, position.y, radius * 2, radius * 2);
  }

  //Returns the ball to its starting position
  void reset() {
    position.set(45, 550);
    velocity.set(0, 0);
    acceleration.set(0, 0);
  }
}
