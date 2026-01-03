class Timer {
  float timeCounter=0;
  float bestTime=0;
  boolean isRunning;

  boolean obstacle2Spawn;

  void display() {
    float roundedTime = floor(timeCounter * 100) / 100.0;
    text("Time:" + roundedTime, 100, 50);
    if (isRunning == true)
      timeCounter+=1;

    if (timeCounter>250) {
      obstacle2Spawn = true;
    }
  }
  void start() {
    isRunning=true;
  }
}
