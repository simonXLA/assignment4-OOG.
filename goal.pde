
//created goal object
class Goal {
  PVector position;
  float radius;

  //temporary variables for goal so i can place and size freely on main tab
  Goal(float x, float y, float r) {
    position = new PVector(x, y);
    radius = r;
  }
  // display function for goal
  void display() {
    fill(30, 220, 80);
    noStroke();
    ellipse(position.x, position.y, radius*2, radius*2);
  }
  //boolean expression to check distance and collison of goal to ball
  
  boolean reached(Ball b) {
    //calculates the distance between the ball and the closest point
    float distance = PVector.dist(position, b.position);
    //https://processing.org/reference/return.html
    return distance < radius + b.radius;
  }
}
