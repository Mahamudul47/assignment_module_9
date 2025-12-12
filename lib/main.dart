
class Book {
  String title;
  String author;
  double price;

  // Constructor
  Book(this.title, this.author, this.price);

  // Discounted price method
  double discountedPrice(double discountPercent) {
    return price - (price * discountPercent / 100);
  }

  // Display book info
  void displayInfo(double discountPercent) {
    print("Title: $title");
    print("Author: $author");
    print("Original Price: $price");
    print(
        "Discounted Price (${discountPercent}%): ${discountedPrice(discountPercent)}");
    print("---------------------------");
  }
}


class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);
}

// Manager subclass
class Manager extends Employee {
  String department;

  Manager(String name, double salary, this.department)
      : super(name, salary);

  void displayInfo() {
    print("Name: $name");
    print("Salary: $salary");
    print("Department: $department");
    print("---------------------------");
  }
}

// Developer subclass
class Developer extends Employee {
  String programmingLanguage;

  Developer(String name, double salary, this.programmingLanguage)
      : super(name, salary);

  void displayInfo() {
    print("Name: $name");
    print("Salary: $salary");
    print("Programming Language: $programmingLanguage");
    print("---------------------------");
  }
}


abstract class Appliance {
  void turnOn();
  void turnOff();
}

// Fan class
class Fan extends Appliance {
  @override
  void turnOn() {
    print("Fan is now running");
  }

  @override
  void turnOff() {
    print("Fan is turned off");
  }
}

class Light extends Appliance {
  @override
  void turnOn() {
    print("Light is switched on");
  }

  @override
  void turnOff() {
    print("Light is switched off");
  }
}

void main() {
  // -------- Book Demo --------
  print("=== Book Details ===");
  Book book1 = Book("Flutter Basics", "John Doe", 500);
  Book book2 = Book("Dart Advanced", "Jane Smith", 650);

  book1.displayInfo(10);
  book2.displayInfo(15);


  print("\n=== Employee Details ===");
  Manager manager = Manager("Alice", 80000, "HR");
  Developer developer = Developer("Bob", 70000, "Flutter");

  manager.displayInfo();
  developer.displayInfo();


  print("\n=== Appliance Actions ===");
  Fan fan = Fan();
  Light light = Light();

  fan.turnOn();
  fan.turnOff();

  light.turnOn();
  light.turnOff();
}
