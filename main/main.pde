PImage heroalive;
PImage herodead;
player p;
wall [] w = new wall[15];
ArrayList<firework> fire = new ArrayList<firework>();
boolean playing = true;
boolean loose = false;
boolean winning;
boolean up, down, left, right;
color c;
String state = "";
void setup(){
  size(400,400);
  heroalive = loadImage( "alive.png");
  herodead = loadImage( "dead.png");
  p = new player(heroalive);
  w[0]  = new wall(158, 34, 5, 48);
  w[1]  = new wall(207, 56, 104, 5);
  w[2]  = new wall(257, 97, 5, 88);
  w[3]  = new wall(189, 139, 140, 5);
  w[4]  = new wall(122, 193, 5, 113);
  w[5]  = new wall(167, 247, 95, 5);
  w[6]  = new wall(212, 319, 5, 149);
  w[7]  = new wall(248, 391, 77, 5);
  w[8]  = new wall(284, 292, 5, 203);
  w[9]  = new wall(221, 193, 131, 5);
  w[10] = new wall(158, 184, 5, 23);
  w[11] = new wall(221, 175, 131, 5);
  w[12] = new wall(284, 103, 5, 149);
  w[13] = new wall(236, 31, 101, 5);
  w[14] = new wall(188, 22, 5, 23);
}

void draw(){
  background(c);
  c = color (noise(frameCount * 0.03) * 255, 255, 255);
  strokeWeight(5);
  stroke(0, 255, 0);
  line(160, 10, 185, 10);
  strokeWeight(0);
  p.display();
  println(mouseX,mouseY);
   for(int i = 0; i < 15; i++){
      w[i].display();
      w[i].colision();
      if(w[i].colision()){
        loose = true;
        playing = false;
      } 
  }
  
  if (playing == true){
    c = color (noise(frameCount * 0.03) * 255, 255, 255);
    p.move();
    p.image = heroalive;
    state = "You can do it!";
  }
  if ( loose == true){
    c = color (255, 0, 0);
    p.image=herodead;
    state ="YOU LOSE:(";
}
 if ( p.pos.x < 185 && p.pos.x > 160 && p.pos.y <= 10){
   winning = true;
   fire.add(new firework(200, 200));
  }
 if( winning == true){
   playing = false;
   c = color(0, 255, 0);
   state = "YOU WIN!";
   text("Press the mouse", 10, 70);
   for (int i = 0; i < fire.size(); i++){
     fire.get(i).display();
   }
 } 
 fill(0);
 textSize(25);
 text(state, 10, 20);
}
 
void keyPressed(){
  if (key == 'r'){
    p.reset();
  }
  if (key == 'w'){
    up = true;
  }
  if (key == 's'){
    down = true;
  }
  if(key == 'a'){
    left = true;
  }
  if (key == 'd'){
    right = true;
  }
}
void keyReleased(){
  if (key == 'w'){
    up = false;
  }
  if (key == 's'){
    down = false;
  }
  if (key == 'a'){
    left = false;
  }
  if (key == 'd'){
    right = false;
  }
}

void mousePressed(){
  if ( winning == true){
    fire.add(new firework(mouseX, mouseY));
  }
  winning = true;
}
