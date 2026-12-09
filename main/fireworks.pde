// they will generate 12  balls  and move with random directions, speed and collor
class firework{
  //declares pvector for the position of the firework
  PVector pos;
  //declares the arraylist for the particles of the firework
  ArrayList<particle> particles = new ArrayList<>();
  // captures mouse x and mouse y from main
  firework(float x, float y){
    //stores the values of mousex,y
    pos = new PVector(x, y);
  }
  void display(){
    //loop to generate the 12 particles
    for (int i = 0; i < 12; i++){
      particles.add(new particle(pos));
}   //display and generates the effects of each particles
    for (int i = 0; i < 12; i++){
      particles.get(i).move();
      particles.get(i).display();
    }
  }
}
