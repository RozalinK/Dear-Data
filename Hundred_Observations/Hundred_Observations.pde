class Drink {

  float amount;
  int drinkType;
  float x, y;
  String time;

  Drink(float amount, int drinkType, float x, float y, String time) {
    this.amount = amount;
    this.drinkType = drinkType;
    this.x = x;
    this.y = y;
    this.time = time;
  }

  void display() {
    fill(drinkColours[drinkType]);
    noStroke();
    ellipse(x, y, sizeOf(amount), sizeOf(amount));
  }

  void displayInfo() {
    if (dist(mouseX, mouseY, x, y) < sizeOf(amount) / 2) {

      fill(#FFF0F7);
      stroke(#E9B6D0);
      rect(mouseX + 10, mouseY - 60, 110, 55, 8);

      textAlign(CENTER);
      fill(#A94F79);
      textSize(12);
      text(drinkNames[drinkType], mouseX + 65, mouseY - 43);

      fill(#C76B91);
      textSize(11);
      text(int(amount) + " ml", mouseX + 65, mouseY - 28);
      text(time, mouseX + 65, mouseY - 14);

      textAlign(LEFT);
    }
  }
}


// FUNCTIONS

float sizeOf(float amount) {
  return map(amount, 200, 350, 12, 20);
}

float heightForHour(float hour) {
  return map(hour, 8, 24, 200, 600);
}


// DRINK DATA

color[] drinkColours = {
  #B2E7FF, #D8BF90, #FFF6A2, #BEFFAD,
  #FFB36B, #F57979, #FF9FBD, #E4CBFF,
  #FFDBC9, #E4CBFF, #D8BF90, #FFF6A2
};

String[] drinkNames = {
  "Water", "Latte", "Orange juice", "Matcha",
  "Apple juice", "Coca-Cola Zero", "Innocent smoothie",
  "Chamomile tea", "Turkish tea", "Peppermint tea",
  "Hot chocolate", "Lemonade"
};

float[] amounts = {
  250, 300, 200, 300, 350,
  200, 250, 350, 330, 300,
  250, 200, 250, 350, 250,
  125, 350, 250, 150, 250,
  250, 125, 350, 300, 300,

  250, 400, 500, 300, 250,
  250, 450, 300, 450, 100,
  330, 250, 150, 180, 125,
  500, 400, 250, 180, 300,
  250, 350, 125, 150, 330,

  250, 300, 125, 350, 200,
  250, 300, 350, 350, 200,
  150, 250, 330, 250, 500,
  300, 125, 200, 350, 250,
  300, 150, 330, 250, 300,

  250, 500, 350, 180, 125,
  450, 250, 250, 300, 400,
  150, 250, 250, 125, 500,
  300, 200, 200, 350, 330,
  300, 150, 250, 250, 125
};

int[] drinkTypes = {
  0, 1, 2, 0, 3,
  4, 0, 1, 5, 0,
  6, 7, 0, 1, 2,
  8, 0, 10, 8, 4,
  0, 8, 0, 3, 6,

  0, 1, 5, 0, 9,
  0, 1, 2, 0, 8,
  0, 7, 8, 4, 8,
  0, 3, 0, 6, 0,
  5, 1, 8, 8, 11,

  0, 1, 8, 0, 7,
  2, 0, 3, 1, 4,
  8, 0, 5, 6, 0,
  3, 8, 2, 0, 0,
  1, 8, 6, 7, 0,

  0, 5, 1, 4, 8,
  0, 9, 2, 0, 1,
  8, 0, 6, 8, 0,
  1, 2, 7, 0, 5,
  3, 8, 0, 4, 8
};


// CIRCLE POSITIONS

float[] xpos = {
  170, 340, 220, 400, 290,
  190, 350, 240, 410, 320,
  205, 380, 290, 160, 360,
  230, 420, 290, 160, 370,
  260, 440, 320, 230, 390,

  290, 180, 350, 250, 440,
  340, 220, 380, 270, 150,
  320, 230, 420, 300, 200,
  410, 270, 450, 350, 200,
  390, 280, 180, 340, 245,

  430, 310, 200, 370, 270,
  430, 310, 300, 390, 320,
  210, 350, 230, 440, 280,
  160, 370, 250, 210, 330,
  200, 450, 330, 230, 350,

  250, 400, 250, 180, 380,
  260, 200, 360, 230, 340,
  180, 190, 400, 270, 250,
  330, 210, 380, 230, 200,
  380, 320, 430, 380, 450
};

float[] ypos = {
  470, 410, 320, 350, 450,
  450, 440, 280, 460, 220,
  270, 400, 560, 310, 410,
  310, 310, 480, 390, 340,
  320, 400, 480, 340, 320,

  220, 350, 490, 520, 310,
  220, 450, 500, 340, 330,
  540, 420, 250, 550, 470,
  410, 280, 260, 330, 420,
  380, 250, 520, 460, 330,

  240, 370, 350, 300, 460,
  450, 400, 340, 240, 320,
  480, 390, 380, 280, 400,
  340, 470, 250, 360, 430,
  310, 240, 350, 470, 560,

  230, 530, 400, 320, 480,
  560, 540, 260, 570, 520,
  410, 250, 490, 220, 440,
  260, 570, 580, 220, 510,
  270, 460, 420, 450, 350
};


// TIMES

String[] times = {
  "19:00", "16:15", "12:35", "13:45", "18:00",
  "18:00", "17:45", "11:00", "18:45", "08:15",
  "10:30", "16:00", "23:00", "12:15", "16:30",
  "12:10", "12:15", "19:40", "15:30", "13:15",
  "12:30", "16:00", "19:40", "13:30", "12:30",

  "08:10", "14:00", "19:50", "21:00", "12:10",
  "08:15", "18:00", "20:30", "13:15", "12:50",
  "22:00", "17:00", "09:30", "22:30", "19:00",
  "16:15", "11:00", "10:00", "13:00", "17:00",
  "15:00", "09:20", "21:00", "18:30", "13:00",

  "09:15", "14:30", "13:45", "11:45", "18:30",
  "18:00", "16:10", "13:20", "09:00", "12:40",
  "19:15", "15:45", "15:00", "10:45", "16:10",
  "13:15", "18:50", "09:30", "14:20", "17:25",
  "12:00", "09:15", "13:40", "19:00", "23:00",

  "08:40", "21:45", "15:50", "12:30", "19:20",
  "22:50", "22:15", "10:00", "23:20", "21:00",
  "16:15", "09:20", "20:00", "08:10", "17:45",
  "09:45", "23:30", "23:45", "08:20", "20:50",
  "10:15", "18:30", "16:45", "18:00", "13:45"
};


// CREATE DRINKS

Drink[] drinks = new Drink[100];

void setup() {
  size(600, 700);

for (int i = 0; i < drinks.length; i++) {
  float x = xpos[i];
  float y = ypos[i];

  drinks[i] = new Drink(
    amounts[i], drinkTypes[i], x, y, times[i]
  );
}
}

// TIME KEY

void drawKey() {
  float lineX = 515;

  float[] hours = {8, 12, 16, 20, 24};

  String[] labels = {
    "Morning", "Midday", "Afternoon", "Evening", "Night"
  };

  stroke(#C76B91);
  strokeWeight(2);
  line(lineX, 200, lineX, 600);

  textAlign(LEFT, CENTER);
  textSize(13);

  for (int i = 0; i < hours.length; i++) {
    float y = heightForHour(hours[i]);

    stroke(#C76B91);
    line(lineX - 5, y, lineX + 5, y);

    noStroke();
    fill(#A94F79);
    text(labels[i], lineX + 12, y);
  }
}


// DRAW SKETCH

void draw() {
  background(#FFEAD8);

  // Cup
  fill(255);
  stroke(128);
  strokeWeight(2);
  quad(120, 200, 480, 200, 420, 600, 180, 600);

  // Drinks
  for (int i = 0; i < drinks.length; i++) {
    drinks[i].display();
  }

  // Lid and straw
  fill(255);
  stroke(128);
  strokeWeight(2);
  rect(100, 160, 400, 40);
  rect(280, 45, 40, 115);

  drawKey();

  // Hover information
  for (int i = 0; i < drinks.length; i++) {
    drinks[i].displayInfo();
  }
}
