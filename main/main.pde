PImage heroalive;
PImage herodead;
player p;
boolean playing = true;
boolean loose = true;
void setup(){
  size(400,400);
  heroalive = loadImage( "alive.png");
  herodead = loadImage( "dead.png");
  p = new player(heroalive);
}

void draw(){
  background(0);
  if ( loose == true){
    p.image=herodead;
  }
  else{
    p.image = heroalive;
  }
  p.display();
  p.move();
  println(loose, p.vel.x);
}

void mousePressed(){
  loose =!loose;
}
