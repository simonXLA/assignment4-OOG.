//created wall object
class Wall {

  float x;
  float y;
  float w;
  float h;

  //temporary variables for wall so i can place and size walls freely on main tab
  Wall(float wallx, float wally, float wallw, float wallh) {
    x = wallx;
    y = wally;
    w = wallw;
    h = wallh;
  }

  //display function for wall
  void display() {
    fill(255, 10, 10);
    noStroke();
    rect(x, y, w, h);
  }

  //boolean expression to check distance and collision between wall and ball
  boolean touches(Ball b) {

    //finds the closest point on the wall to the ball
    float closestX = constrain(b.position.x, x, x+w);
    float closestY = constrain(b.position.y, y, y+h);

    //calculates the distance between the ball and the closest point
    float distance = dist(b.position.x, b.position.y, closestX, closestY);

    //checks if the ball is touching the wall
    //https://processing.org/reference/return.html
    return distance < b.radius;
  }
}
