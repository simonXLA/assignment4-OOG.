class Goal{
   PVector position;
   float radius;
   
   Goal(float x, float y, float r){
     position = new PVector(x,y);
     radius = r;
   }
   
   void display(){
     fill(30, 220, 80);
     noStroke();
     ellipse(position.x, position.y, radius*2, radius*2);
   }
   
   boolean reached(Ball b){
     float distance = PVector.dist(position, b.position);
     return distance < radius + b.radius;
   }
}
