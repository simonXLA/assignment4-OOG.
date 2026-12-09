Ball ball;
Goal goal;

ArrayList<Wall> walls = new ArrayList<Wall>();

void setup() {
  size(600, 600);
  ball = new Ball(45, 550);
  goal = new Goal(50, 60, 22);

  walls.add(new Wall(0, 0, 600, 15));
  walls.add(new Wall(0, 585, 600, 15));
  walls.add(new Wall(0, 0, 15, 600));
  walls.add(new Wall(585, 0, 15, 600));

  walls.add(new Wall(1, 500, 500, 16));
  walls.add(new Wall(200, 400, 400, 16));
  walls.add(new Wall(1, 400, 100, 16));
  walls.add(new Wall(500, 300, 385, 16));
  walls.add(new Wall(1, 300, 385, 16));
  walls.add(new Wall(100, 200, 500, 16));
  walls.add(new Wall(1, 100, 500, 16));
}

void draw() {
  background (30);
  ball.update();
  ball.display();
  goal.display();

  for (Wall w : walls) {
    w.display();

    if (w.touches(ball)) {
      ball.reset();
    }
  }
  if (goal.reached(ball)) {
    ball.reset();
  }
}
