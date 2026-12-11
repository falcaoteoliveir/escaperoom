class player{
  //declaring vectors
  PVector pos;
  PVector vel;
  PVector ace;
  //declaring image variable
  PImage image;
  //stores the image from main
  player(PImage iminicial){
    //initializes vectors
    pos = new PVector(250, 370);
    vel = new PVector(0, 0);
    ace = new PVector(0, 0);
    //cacaptures a new image based on the game state
    image = iminicial;
    
  }
  
  void move(){
    //add velocity
    pos.add(vel);
    //add aceleration
    vel.add(ace);
    //limit the velocity
    vel.limit(5);
    //slows down
    vel.mult(0.95);
    //stops acelerating when there is no input
    ace.set(0,0);
    // based on inputs, add movement
      if (up == true){
        ace.y -=0.08;
      }
      if (down == true){
        ace.y+=0.08;
      }
      if (left == true){
        ace.x-=0.08;
      }
      if (right == true){
        ace.x+=0.08;
      }
  }//shows the image of the square
  void display(){
    pushMatrix();
    imageMode(CENTER);
    image(image, pos.x, pos.y);
    popMatrix();
  }
  //sets what happened when the game is reseted
  void reset(){
    //gets back to the beggining
    pos.set(250, 370);
    //makes it stop moving
    vel.set(0, 0);
    //changes game states
    // i just repeatd one of the classes quizzes that i managed to make during class
    loose = false;
    playing = true;
    winning = false;
    
  }
  
}
