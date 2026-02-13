float fromageX1, fromageX2, fromageX3, fromageX4;
float fromageY1, fromageY2, fromageY3, fromageY4;
float sourisX = 0;
float sourisY = 0;
float distSourisFromage;
float distMax;
float couleurSouris;
float  diametreFromage1;
float  diametreFromage2;
float v1, v2, v3, v4;
float dist1, dist2, dist3, dist4;
boolean changementCouleur = true;
float couleurBackground;

void setup() {
  size(700, 700);
  frameRate(60);
  couleurBackground = 255;
  fromageX1 = width/2;
  fromageY1 = -width/7.5;
  distMax = dist(0, 0, width, height);
  colorMode(RGB, 255, 255, 255);
  rectMode(CENTER);
  couleurSouris=random(0, 127);
  diametreFromage1=width/30;
  diametreFromage2=height/40;
  v1=1;
  v2=1;
  v3=1;
  v4=1;
  fromageX2=-width/7.5;
  fromageX3=3*width/4;
  fromageX4=width+width/7.5;
  fromageY2=height/2;
  fromageY3=height+width/7.5;
  fromageY4=3*height/4;
}

void draw() {
  background(couleurBackground);

  //Fromage
  noStroke();
  fill(255, 255, 0);
  // FROMAGE1
  rect(fromageX1, fromageY1, width/7.5, height/10);
  fill(216, 207, 11);
  ellipse(fromageX1 +width/30, fromageY1 +height/115, diametreFromage1, diametreFromage2);
  ellipse(fromageX1 - width/30, fromageY1 +height/40, diametreFromage1, diametreFromage2 );
  ellipse(fromageX1 - width/40, fromageY1 - height/60, diametreFromage1, diametreFromage2);
  //FROMAGE2
  fill(255, 255, 0);
  rect(fromageX2, fromageY2, width/7.5, height/10);
  fill(216, 207, 11);
  ellipse(fromageX2 +width/30, fromageY2 +height/115, diametreFromage1, diametreFromage2);
  ellipse(fromageX2 - width/30, fromageY2 +height/40, diametreFromage1, diametreFromage2 );
  ellipse(fromageX2 - width/40, fromageY2- height/60, diametreFromage1, diametreFromage2);
  // FROMAGE3
  fill(255, 255, 0);
  rect(fromageX3, fromageY3, width/7.5, height/10);
  fill(216, 207, 11);
  ellipse(fromageX3 +width/30, fromageY3 +height/115, diametreFromage1, diametreFromage2);
  ellipse(fromageX3 - width/30, fromageY3 +height/40, diametreFromage1, diametreFromage2 );
  ellipse(fromageX3 - width/40, fromageY3 - height/60, diametreFromage1, diametreFromage2);
  //FROMAGE4
  fill(255, 255, 0);
  rect(fromageX4, fromageY4, width/7.5, height/10);
  fill(216, 207, 11);
  ellipse(fromageX4 +width/30, fromageY4 +height/115, diametreFromage1, diametreFromage2);
  ellipse(fromageX4 - width/30, fromageY4 +height/40, diametreFromage1, diametreFromage2 );
  ellipse(fromageX4 - width/40, fromageY4 - height/60, diametreFromage1, diametreFromage2);
  fromageY1+=v1;
  fromageX2+=v2;
  fromageY3-=v3;
  fromageX4-=v4;

  //Calculer la distance entre la souris et le fromage
  distSourisFromage = dist(sourisX, sourisY, fromageX1, fromageY1);

  stroke(1);
  //Tête
  fill(127);
  triangle(sourisX, sourisY, sourisX, sourisY - height/15, sourisX - width/8.5, sourisY);
  //Corps
  fill(couleurSouris);
  arc(sourisX+ width/8, sourisY, width/4, height/6, PI, TWO_PI, PIE);
  //Nez
  fill(0);
  ellipse(sourisX - width/8.8, sourisY - height/600, width/120, height/300);
  //Oeil et changement de sa couleur du noir au rouge selon la distance
  colorMode(RGB, distMax, distMax, distMax);
  fill(distMax - distSourisFromage, 0, 0);
  ellipse(sourisX - width/40, sourisY - height/30, width/60, height/120);
  colorMode(RGB, 255, 255, 255);
  //Pattes
  fill(0);
  ellipse(sourisX + width/15, sourisY, width/30, height/60);
  ellipse(sourisX + width/5.4, sourisY, width/30, height/60);
  //Queue
  strokeWeight(3);
  line(sourisX + width/4, sourisY, sourisX + width/3, sourisY);
  noFill();
  arc(sourisX + width/3, sourisY + height/60, width/40, height/30, -PI/2, PI/2);
  //Oreilles
  strokeWeight(1);
  fill(127);
  ellipse(sourisX, sourisY - height/12, width/30, height/30 );
  ellipse(sourisX - width/33.3, sourisY - height/14.2, width/30, height/30);
  //déplacement de la souris() {
  sourisX = constrain(sourisX, 0, width);
  sourisY = constrain(sourisY, 0, height);

  //Le corps de la souris change de couleur en fonction de sa position
  if (sourisX > 0 && sourisY > 0 && sourisX  <= width/2 && sourisY <= height/2) {
    couleurSouris = random(180, 200);
    fill(couleurSouris, couleurSouris/8, couleurSouris/16);
    arc(sourisX+width/8, sourisY, width/4, height/6, PI, TWO_PI, PIE);
  } else   if (sourisX > width/2 && sourisY > 0 && sourisX  <= width && sourisY <= height/2) {
    couleurSouris = random(190, 210);
    fill(couleurSouris, couleurSouris, couleurSouris/2);
    arc(sourisX+width/8, sourisY, width/4, height/6, PI, TWO_PI, PIE);
  } else   if (sourisX > 0 && sourisY > height/2 && sourisX  <= width/2 && sourisY <= height) {
    couleurSouris = random(180, 185);
    fill(couleurSouris, couleurSouris/1.43, couleurSouris/4);
    arc(sourisX+width/8, sourisY, width/4, height/6, PI, TWO_PI, PIE);
  }
  //Placement des fromages
  dist1=dist(sourisX+width/4, sourisY + height/6, fromageX1+width/7, fromageY1 + height/10);
  dist2=dist(sourisX+width/4, sourisY + height/6, fromageX2+width/7, fromageY2 + height/10);
  dist3=dist(sourisX+width/4, sourisY + height/6, fromageX3+width/7, fromageY3 + height/10);
  dist4=dist(sourisX+width/4, sourisY + height/6, fromageX4+width/7, fromageY4 + height/10);

  //Interaction entre la souris et le fromage
  if (dist1 <= 2*diametreFromage1 || fromageY1 >= height + diametreFromage2) {
    fromageX1 = width/2;
    fromageY1 = -width/7.5;
  }
  if (dist2 <= 2*diametreFromage1 || fromageY2 >= height + diametreFromage2) {
    fromageX2=-width/7.5;
    fromageY2=height/2;
  }
  if (dist3 <= 2*diametreFromage1 || fromageY3 >= height + diametreFromage2) {
    fromageX3=3*width/4;
    fromageY3=height+width/7.5;
  }
  if (dist4 <= 2*diametreFromage1 || fromageY4 >= height + diametreFromage2) {
    fromageX4=width+width/7.5;
    fromageY4=3*height/4;
  }

  //Changer la couleur du fond
  if (changementCouleur) {
    fill(255, 0, 0);
    rect(19*width/20, height/20, 50, 50);
    couleurBackground = 255;
  } else {
    fill(0, 0, 255);
    rect(19*width/20, height/20, 50, 50);
    couleurBackground = 100;
  }
}

//Déplacement de la souris
void keyPressed() {
  if (key == CODED) {
    if (keyCode == RIGHT) {
      sourisX += 20;
    }
    if (keyCode == LEFT) {
      sourisX -=20;
    }
    if (keyCode == UP) {
      sourisY -= 20;
    }
    if (keyCode == DOWN) {
      sourisY += 20;
    }
  }
}

//Gérer le bouton
void mousePressed() {
  if (mouseX < 19*width/20 + 50 && mouseX > 19*width/20 - 50 && mouseY < height/20 + 50 && mouseY > height/20 - 50 && mousePressed) {
    changementCouleur = !changementCouleur;
  }
}
