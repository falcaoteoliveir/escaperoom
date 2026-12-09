class particle{
  //declares pvectors for the position of eachparticle and to store the values of mousex,y from firework
  PVector pos;
  PVector start;
  //declare the variable for the distance of the start point and the current position
  float dist;
  // randomize velocities so each particle has a diferent direction and speed
  float randomizedx = random (-2, 2);
  float randomizedy  = random(-2,2);
  //randomizes trought any color
  color cor = color(int(random(256)), int(random(256)), int(random(256)));
  //store the values of mousex,y from firework
  particle(PVector origem){
    //use mosue x/mousey as initial position
    pos = origem.copy();
    //store the initial value of origem
    start = origem.copy();
  }
  void display(){
    fill (cor);
      //stores distance
      dist = pos.dist( start);
      //checks distance to generate a cool effect and save data
     if (dist < 150) {
      fill(cor);
      strokeWeight(0);
      circle(pos.x, pos.y, 3);
  }
    }
 void move(){
    if (dist < 150) {
      //adds velocity
      pos.add(randomizedx, randomizedy);
  }
 }   
  }
