class Wall {

  float x;
  float y;
  float w;
  float h;

  Wall(float wallx, float wally, float wallw, float wallh) {
    x=wallx;
    y=wally;
    w=wallw;
    h=wallh;
  }

  void display() {
    fill(255, 10, 10);
    noStroke();
    rect(x, y, w, h);
  }
  boolean touches(Ball b) {

    float closestX = constrain(b.position.x, x, x+w);
    float closestY = constrain(b.position.y, y, y+h);

    float distance = dist(b.position.x, b.position.y, closestX, closestY);

    return distance < b.radius;
  }
}
