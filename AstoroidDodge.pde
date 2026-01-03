Player ship;
Timer clock;
ArrayList<enemy> asteroid = new ArrayList<enemy>();
ArrayList<enemy2> FastAsteroids = new ArrayList<enemy2>();//stores multiple enemies
boolean collided = false;

void setup() {
  size(700, 700);

  ship = new Player(width/2, height/2);
  clock = new Timer();
  //adds 15 enemies that spawn in random postitions
  asteroid = new ArrayList <enemy>();
  for (int i=0; i<15; i++) {
    asteroid.add(new enemy((int) random(0, displayWidth), (int) random(0, displayHeight/4)));
  }
  FastAsteroids = new ArrayList <enemy2>();
  for (int a=0; a<15; a++) {
    FastAsteroids.add(new enemy2((int) random(0, displayWidth), (int) random(0, displayHeight/4)));
  }
}

void draw() {
  background(0);
  ship.display();
  clock.start();
  clock.display();


  for (int i=0; i<asteroid.size(); i++) {
    enemy currentEnemy=asteroid.get(i);
    currentEnemy.display();

    currentEnemy.Yspeed = -2; //moves asteroids up

    boolean close = (dist(currentEnemy.x, currentEnemy.y, ship.x, ship.y) < 35);
    if (close) {
      collided = true;
    }


    if (collided) {
      exit(); //if player is hit game closes
    }

    if (currentEnemy.x<-30 ||currentEnemy.y<-30 ||currentEnemy.x>width ||currentEnemy.y>height) {
      asteroid.remove(i); //if asteroid goes off screen asteroid is removed
      asteroid.add(new enemy((int) random(0, displayWidth), (int) random(displayHeight-400, displayHeight-500))); //replaces removed asteroid
    }
  }
  if (clock.obstacle2Spawn) {
    for (int a=0; a<FastAsteroids.size(); a++) {
      enemy2 currentEnemy2=FastAsteroids.get(a);
      currentEnemy2.display();

      currentEnemy2.Yspeed = -4; //moves asteroids up

      boolean close2 = (dist(currentEnemy2.x, currentEnemy2.y, ship.x, ship.y) < 35);
      if (close2) {
        collided = true;
      }


      if (collided) {
        exit(); //if player is hit game closes
      }

      if (currentEnemy2.x<-30 ||currentEnemy2.y<-30 ||currentEnemy2.x>width ||currentEnemy2.y>height) {
        FastAsteroids.remove(a); //if asteroid goes off screen asteroid is removed
        FastAsteroids.add(new enemy2((int) random(0, displayWidth), (int) random(displayHeight-400, displayHeight-500)));
      }
    }
  }
}

void keyPressed() {
  for (int i=0; i<asteroid.size(); i++) {
    enemy currentEnemy = asteroid.get(i);
    currentEnemy.Xspeed= 0;
    currentEnemy.Yspeed = 2;

    if (keyCode==RIGHT) {
      currentEnemy.Xspeed = -5;
      ship.currentImage = ship.rightFacing;
    }
    if (keyCode==LEFT) {
      currentEnemy.Xspeed = 5;
      ship.currentImage = ship.leftFacing;
    }
    if (keyCode==UP) {
      currentEnemy.Yspeed = 5;
      ship.currentImage = ship.upFacing;
    }
    if (keyCode==DOWN) {
      currentEnemy.Yspeed = -5;
      ship.currentImage = ship.downFacing;
    }
  }

  for (int a=0; a<FastAsteroids.size(); a++) {
    enemy2 currentEnemy2 = FastAsteroids.get(a);
    currentEnemy2.Xspeed= 0;
    currentEnemy2.Yspeed = 2;

    if (keyCode==RIGHT) {
      currentEnemy2.Xspeed = -5;
      ship.currentImage = ship.rightFacing;
    }
    if (keyCode==LEFT) {
      currentEnemy2.Xspeed = 5;
      ship.currentImage = ship.leftFacing;
    }
    if (keyCode==UP) {
      currentEnemy2.Yspeed = 5;
      ship.currentImage = ship.upFacing;
    }
    if (keyCode==DOWN) {
      currentEnemy2.Yspeed = -5;
      ship.currentImage = ship.downFacing;
    }
  }
}

void keyReleased() {
  for (int i=0; i<asteroid.size(); i++) {
    enemy currentEnemy = asteroid.get(i);
    currentEnemy.Xspeed = 0;
    currentEnemy.Yspeed = 2;
    ship.currentImage = ship.downFacing;
  }
  for (int a=0; a<FastAsteroids.size(); a++) {
    enemy2 currentEnemy2 = FastAsteroids.get(a);
    currentEnemy2.Xspeed = 0;
    currentEnemy2.Yspeed = 2;
    ship.currentImage = ship.downFacing;
  }
}
