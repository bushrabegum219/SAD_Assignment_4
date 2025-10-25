class Laptop {
  int id;
  String name;
  String ram;

  Laptop(this.id, this.name, this.ram);
}

void main() {
  var laptop1 = Laptop(1, 'HP Pavilion', '8GB');
  var laptop2 = Laptop(2, 'Dell Inspiron', '16GB');
  var laptop3 = Laptop(3, 'Lenovo IdeaPad', '12GB');

  print('Laptop Details:\n');
  print('ID: ${laptop1.id}, Name: ${laptop1.name}, RAM: ${laptop1.ram}');
  print('ID: ${laptop2.id}, Name: ${laptop2.name}, RAM: ${laptop2.ram}');
  print('ID: ${laptop3.id}, Name: ${laptop3.name}, RAM: ${laptop3.ram}');
}
