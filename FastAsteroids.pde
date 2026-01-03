class enemy2 {
  int x, y, Xspeed, Yspeed;
  PImage FastMeteor = loadImage("FastMeteor.png");


  enemy2(int randomX, int randomY) {
    x = randomX;
    y = randomY;
  }

  void display() {
    imageMode(CENTER);
    image(FastMeteor, x, y, 60, 60);


    x += Xspeed;
    y += Yspeed;
  }
}
