//main tab

//gamestate integers
int PLAYING = 0;
int LOST = 1;
int WON = 2;
int gameState = PLAYING;

//creating objects
Ball ball;
Goal goal;
//store walls in an arraylist
ArrayList<Wall> walls = new ArrayList<Wall>();


void setup() {
  size(600, 600);
  ball = new Ball(45, 550);
  goal = new Goal(50, 60, 22);

  //outer walls
  walls.add(new Wall(0, 0, 600, 15));
  walls.add(new Wall(0, 585, 600, 15));
  walls.add(new Wall(0, 0, 15, 600));
  walls.add(new Wall(585, 0, 15, 600));

  //maze walls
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

  //gamestate check to decide which screen to display
  if (gameState == PLAYING) {

    //display objects
    ball.update();
    ball.display();
    goal.display();
  
  // enhanced loop for each wall in array list to display each wall
    
  //Shiffman, D. [The Coding Train]. (2015, july 30).
  //4.2: ArrayLists in Processing - The Nature of Code [video].YouTube.
  //https://www.youtube.com/watch?v=HnSJZ4qTcwY&list=PLRqwX-V7Uu6aFlwukCmDf0-1-uSR7mklK&index=26
    for (Wall w : walls) {
      w.display();

      //collison check for wall and ball. if ball and wall touch gametate = lost
      if (w.touches(ball)) {
        gameState = LOST;
      }
    }
    //collison check goal and ball. if ball touches goal gamestate = won
    if (goal.reached(ball)) {
      gameState = WON;
    }
  } 

    //set text preferences
    textAlign(CENTER, CENTER);
    textSize(36);
    fill(255);

    //display each gamestate screen depending on loss or win
    if (gameState == LOST) {
      background(200, 35, 35);
      text("GAME OVER", width/2, height/2 - 25);
    } else if (gameState == WON) {
      background(35, 180, 75);
      text("YOU WIN!", width/2, height/2 - 25);
    }

    //r to restart prompt
    textSize(18);
    text("Press R to restart", width/2, height/2 + 30);
  }


//press r to restart game to playing gamestate
void keyPressed() {
  if (key == 'R' || key == 'r') {
    gameState = PLAYING;
    ball.reset();
  }
}
