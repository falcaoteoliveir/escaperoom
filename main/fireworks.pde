// they will generate 12  balls  and move with random directions, speed and collor
class firework{
  PVector pos;
  ArrayList<particle> particles = new ArrayList<>();

  // 
  firework(float x, float y){
    pos = new PVector(x, y);
  }
  void display(){
    for (int i = 0; i < 12; i++){
  particles.add(new particle(pos));
}
    for (int i = 0; i < 12; i++){
      particles.get(i).generate();
    }
  }
}
