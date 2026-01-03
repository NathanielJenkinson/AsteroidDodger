class Player {
  int x, y;
  PImage downFacing;
  PImage leftFacing;
  PImage rightFacing;
  PImage upFacing;
  PImage currentImage;

  Player(int x, int y) {
    this.x = x;
    this.y = y;

    // Load all the images for the player's directions
    downFacing = loadImage("downFacing.png");
    leftFacing = loadImage("leftFacing.png");
    rightFacing = loadImage("rightFacing.png");
    upFacing = loadImage("upFacing.png");

    // Set the default image as down-facing
    currentImage = downFacing;
  }

  void display() {
    imageMode(CENTER);
    image(currentImage, x, y, 50, 50); // Draw the ship with the current image
  }
}
