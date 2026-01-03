class enemy {
  int x, y, Xspeed, Yspeed;
  PImage meteor = loadImage("meteor.png");


  enemy(int randomX, int randomY) {
    x = randomX;
    y = randomY;
  }

  void display() {
    imageMode(CENTER);
    image(meteor, x, y, 60, 60);


    x += Xspeed;
    y += Yspeed;
  }
}
