Ball ball;

void setup() {
  size(600, 600);
  ball = new Ball(45,500);
}

void draw() {
  background (30);
  ball.display();
  ball.update();
}
