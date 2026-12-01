class wall{
  int x, y, w, h;
  wall(int x, int y, int w, int h){
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }
  void display(){
    fill(255, 0, 0);
    rectMode( CENTER);
    rect(x,y,w,h);
  }
  boolean colision(){
    return p.pos.x +10 > x - w/2.0 &&
    p.pos.x - 10 < x + w/2.0 &&
    p.pos.y + 10 > y - h/2.0 &&
    p.pos.y - 10 < y + h/2.0;
    
  }
}
