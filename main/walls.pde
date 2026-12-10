class wall{
  //one variable for each coordinate of the wall
  int x, y, w, h;
  wall(int x, int y, int w, int h){
    //captures the values from main
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }
  void display(){
    //displays the walls
    fill(255, 0, 0);
    noStroke();
    rectMode( CENTER);
    rect(x,y,w,h);
  }
  boolean colision(){
    //check if the square is coliding with the walls
    return p.pos.x +8 > x - w/2.0 &&
    p.pos.x - 8 < x + w/2.0 &&
    p.pos.y + 8 > y - h/2.0 &&
    p.pos.y - 8  < y + h/2.0;
  }
}
