int PLAYING = 0;
int LOST = 1;
int WON = 2;
int gameState = PLAYING;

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
  background(30);

  if (gameState == PLAYING) {

    ball.update();
    ball.display();
    goal.display();

    for (Wall w : walls) {
      w.display();

      if (w.touches(ball)) {
        gameState = LOST;
      }
    }

    if (goal.reached(ball)) {
      gameState = WON;
    }
  } else {

    textAlign(CENTER, CENTER);
    textSize(36);
    fill(255);

    if (gameState == LOST) {
      background(200, 35, 35);
      text("GAME OVER", width/2, height/2 - 25);
    } else if (gameState == WON) {
      background(35, 180, 75);
      text("YOU WIN!", width/2, height/2 - 25);
    }

    textSize(18);
    text("Press R to restart", width/2, height/2 + 30);
  }
}
void keyPressed() {
  if (key == 'R' || key == 'r') {
    gameState = PLAYING;
    ball.reset();
  }
}
