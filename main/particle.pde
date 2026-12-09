class particle{
  PVector pos;
  float randomizedx = random (-2, 2);
  float randomizedy  = random(-2,2);
  color cor = color(int(random(256)), int(random(256)), int(random(256)));
  particle(PVector origem){
    pos = origem.copy();
  }
  void generate(){
    fill (cor);
    pos.add(randomizedx, randomizedy);
    strokeWeight(0);
    circle(pos.x, pos.y, 3);
  }
}
