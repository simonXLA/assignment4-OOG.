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
}
