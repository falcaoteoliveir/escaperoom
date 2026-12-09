//declaration of images
PImage heroalive;
PImage herodead;
//declaration of objects
player p;
wall [] w = new wall[15];
//array list to generate new fireworks at every click
ArrayList<firework> fire = new ArrayList<firework>();
//declation of the game states
boolean playing = true;
boolean loose = false;
boolean winning = false;
//booleans to check inputs
boolean up, down, left, right;
//declaration of collor for the background
color c;
//declaration of text that changes based on the game state
String state = "";
void setup(){
  size(400,400);
  //loading the images
  heroalive = loadImage( "alive.png");
  herodead = loadImage( "dead.png");
  //initializing the player and using a variable to change the image
  p = new player(heroalive);
  //initializing each wall individually(eachwall has collision)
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
  //background color variable
  background(c);
  //color changes using noise
  c = color (noise(frameCount * 0.03) * 255, 255, 255);
  //winning green line
  strokeWeight(5);
  stroke(0, 255, 0);
  line(160, 10, 185, 10);
  strokeWeight(0);
  //displaying the player
  p.display();
  //using the walls propeties
   for(int i = 0; i < 15; i++){
      w[i].display();
      w[i].colision();
      //check if there is collision and changes the game state
      if(w[i].colision()){
        loose = true;
        playing = false;
      } 
  }
  //propeties of the playing state
  if (playing == true){
    //changes background color
    c = color (noise(frameCount * 0.03) * 255, 255, 255);
    //player moves
    p.move();
    //image variaple used
    p.image = heroalive;
    //changes the text
    state = "You can do it!";
  }
  //propeties of the loose state
  if ( loose == true){
    //changes background coloe
    c = color (255, 0, 0);
    //changes square's image variable
    p.image=herodead;
    //changes the text
    state ="YOU LOSE:(";
}
//check if the player crossed the winning line
 if ( p.pos.x < 185 && p.pos.x > 160 && p.pos.y <= 10){
   winning = true;
   //fire.add(new firework(200, 200));
  }
  //propeties of the winning state
 if( winning == true){
   playing = false;
   //changes background color
   c = color(0, 255, 0);
   //changes text
   state = "YOU WIN!";
   text("Press the mouse", 10, 100);
   //displays fireworks
   for (int i = 0; i < fire.size(); i++){
     fire.get(i).display();
   }
 } 
 fill(0);
 textSize(25);
 text(state, 10, 20);
}
 // checks the inputss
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
  //explodes a new firework everytime mouse is pressed
  if ( winning == true){
    fire.add(new firework(mouseX, mouseY));
  }
}
