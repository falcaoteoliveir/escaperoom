class player{
  PVector pos;
  PVector vel;
  float ace = 1;
  PImage image;
  player(PImage iminicial){
    pos = new PVector(200, 50);
    vel = new PVector(0, 0);
    image = iminicial;
    
  }
  
  void move(){
    pos.add(vel);
    vel.limit(3);
    if (keyPressed){
      if (key == 'w'){
        vel.y-=0.03;
      }
      if (key == 's'){
        vel.y+=0.03;
      }
      if (key == 'a'){
        vel.x-=0.03;
      }
      if (key == 'd'){
        vel.x+=0.03;
      }
    
    }
    else{
      vel.mult(0.98);
    }
  }
  void display(){
    image(image, pos.x, pos.y);
  }
  
}
