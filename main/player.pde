class player{
  PVector pos;
  PVector vel;
  PVector ace;
  PImage image;
  player(PImage iminicial){
    pos = new PVector(250, 370);
    vel = new PVector(0, 0);
    ace = new PVector(0, 0);
    image = iminicial;
    
  }
  
  void move(){
    pos.add(vel);
    vel.add(ace);
    vel.limit(5);
    vel.mult(0.95);
    ace.set(0,0);
    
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
  }
  void display(){
    pushMatrix();
    imageMode(CENTER);
    image(image, pos.x, pos.y);
    popMatrix();
  }
  void reset(){
    pos.set(250, 370);
    vel.set(0, 0);
    loose = false;
    playing = true;
    winning = false;
    
  }
  
}
