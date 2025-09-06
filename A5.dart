// answer no-01. Laptop Class
class Laptop {
  int id;
  String name;
  int ram;

  Laptop(this.id, this.name, this.ram);

  void display() {
    print('ID: $id, Name: $name, RAM: $ram GB');
  }
}

// answer no-02. House Class
class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  void display() {
    print('ID: $id, Name: $name, Price: $price');
  }
}

// answer no-03. Gender Enum
enum Gender {
  male,
  female,
  others
}

// answer no-04. Animal & Cat Class
class Animal {
  int id;
  String name;
  String color;

  Animal(this.id, this.name, this.color);
}

class Cat extends Animal {
  String sound;

  Cat(int id, String name, String color, this.sound) : super(id, name, color);

  void display() {
    print('ID: $id, Name: $name, Color: $color, Sound: $sound');
  }
}

// answer no-05. Camera Class with setter & setter
class Camera {
  int _id;
  String _brand;
  String _color;
  double _price;

  Camera(this._id, this._brand, this._color, this._price);

  int get id => _id;
  set id(int id) => _id = id;

  void display() {
    print('ID: $_id, Brand: $_brand, Color: $_color, Price: $_price');
  }
}

// answer no-06. Bottle Interface and CokeBottle Implementation with Factory Constructor
abstract class Bottle {
  void open();
}

class CokeBottle implements Bottle {
  CokeBottle._(); // private named constructor

  @override
  void open() {
    print("Coke bottle is opened");
  }

  factory CokeBottle.create() {
    return CokeBottle._();
  }
}

// answer no-07. Simple Quiz App
class Quiz {
  String question;
  String answer;

  Quiz(this.question, this.answer);

  void ask() {
    print(question);
    print('Answer: $answer');
  }
}

void main() {
  // 1. 
  Laptop laptop1 = Laptop(1, 'HP', 8);
  Laptop laptop2 = Laptop(2, 'Dell', 16);
  Laptop laptop3 = Laptop(3, 'Lenovo', 32);
  laptop1.display();
  laptop2.display();
  laptop3.display();

  // 2. 
  House house1 = House(1, 'Villa', 120000);
  House house2 = House(2, 'Apartment', 80000);
  House house3 = House(3, 'Cottage', 50000);
  house1.display();
  house2.display();
  house3.display();

  // 3. 
  for (Gender g in Gender.values) {
    print(g);
  }

  // 4. 
  Cat cat = Cat(1, 'Jerry', 'Brown', 'Meow');
  cat.display();

  // 5. 
  Camera cam1 = Camera(1, 'Canon', 'Black', 300.0);
  Camera cam2 = Camera(2, 'Nikon', 'Red', 400.0);
  Camera cam3 = Camera(3, 'Sony', 'Blue', 500.0);
  cam1.display();
  cam2.display();
  cam3.display();

  // 6. 
  Bottle bottle = CokeBottle.create();
  bottle.open();

  // 7.
  Quiz quiz1 = Quiz('What is 4 + 6?', '10');
  Quiz quiz2 = Quiz('What is the capital of Turkey?', 'Ankara');
  quiz1.ask();
  quiz2.ask();
}
