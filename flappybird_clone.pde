float x = 0; 
float y = 0; 
float speedX = 0; 
float speedY = 0; 
float boxWidth = 0; 
float boxX = 0; 
float boxHeight = 0; 
float ballSize = 0; 
int score = 0;
 

void setup() { 
  size(600, 400); 
  fill(random(122, 255), random(122, 255), random(122, 255)); 
  speedY = 0;
  x = width/7; 
  y = height/2; 
  boxWidth = 50; 
  boxX = width; 
  boxHeight = random(100, 300); 
  ballSize = 30; 

} 

 

void draw() { 

  background(200); 
  fill(0);
  textSize(32);
  text(score, 25, 45);
  circle(x, y, ballSize); 
  rect(boxX, 0, boxWidth, boxHeight);   
  if(boxX < x + ballSize/2) {
    if(boxX + boxWidth > x - ballSize / 2) { 
      if(y < boxHeight + ballSize / 2) { 
        resetGame(); 

      } 

    } 

 } 

  boxX = boxX - 1; 
  if(boxX + boxWidth < 0) { 
    boxX = width; 
    boxHeight = random(100, 300); 
    score++;

  } 

  speedY = speedY + .2; 
  y = y + speedY; 
  if (y > height) { 
    resetGame(); 

  } 

 } 

void mousePressed()  { 
    speedY = -5; 

       

} 

void resetGame(){ 
size(600, 400); 
  fill(random(122, 255), random(122, 255), random(122, 255)); 
  speedY = 0; 
  x = width/7; 
  y = height/2; 
  boxWidth = 50; 
  boxX = width; 
  boxHeight = random(100, 300); 
  ballSize = 30; 
  score= 0;

} 

 
