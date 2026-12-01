class player{
  PVector pos;
  PVector vel;
  float ace = 1;
  PImage image;
  player(PImage iminicial){
    pos = new PVector(230, 310);
    vel = new PVector(0, 0);
    image = iminicial;
    
  }
  
  void move(){
    pos.add(vel);
    vel.limit(3);
    vel.mult(0.95);
    
    if (keyPressed){
      if (key == 'w'){
        vel.y-=0.08;
      }
      if (key == 's'){
        vel.y+=0.08;
      }
      if (key == 'a'){
        vel.x-=0.08;
      }
      if (key == 'd'){
        vel.x+=0.08;
      }
    
    }
  }
  void display(){
    pushMatrix();
    imageMode(CENTER);
    image(image, pos.x, pos.y);
    popMatrix();
  }
  
}
