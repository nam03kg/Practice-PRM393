class Car {
  String brand;
  int year;

  Car(this.brand, this.year);

  Car.vintage(this.brand) : year = 1960;

  void drive() {
    print('The $year $brand is driving down the highway.');
  }
}

class ElectricCar extends Car {
  int batteryCapacity;

  ElectricCar(String brand, int year, this.batteryCapacity) : super(brand, year);

  @override
  void drive() {
    print('The $year $brand electric car silently glides. Battery: $batteryCapacity kWh.');
  }
}

void main() {
  print('===================================================');
  print('🚀 LAB 2 - EXERCISE 4: INTRO TO OOP');
  print('===================================================\n');

  Car regularCar = Car('Toyota Corolla', 2022);
  regularCar.drive();

  Car classicCar = Car.vintage('Ford Mustang');
  classicCar.drive();

  ElectricCar myTesla = ElectricCar('Tesla Model 3', 2024, 75);
  myTesla.drive();

  print('\n===================================================');
}
