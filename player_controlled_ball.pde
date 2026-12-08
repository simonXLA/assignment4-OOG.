class Ball {

  PVector position;
  PVector velocity;
  PVector acceleration;

  float radius = 13;

  float maxspeed = 4.5;
  float magni = 0.35;

  Ball(float tempx, float tempy) {
    position = new PVector(tempx, tempy);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }
  void update() {

    PVector mouse = new PVector(mouseX, mouseY);
    PVector follow = PVector.sub(mouse, position);
    if (follow.mag() > 2) {
      follow.setMag(maxspeed);
    } else {
      follow.mult(0);
    }

    PVector steering = PVector.sub(follow, velocity);
    steering.limit(magni);
    acceleration.add(steering);
    velocity.add(acceleration);
    velocity.limit(maxspeed);
    position.add(velocity);
    acceleration.mult(0);
  }
  void display() {
    fill(255);
    noStroke();
    ellipse(position.x, position.y, radius *2, radius *2);
  }
   void reset() {
    position.set(45, 550);
    velocity.set(0, 0);
    acceleration.set(0, 0);
  }
}
