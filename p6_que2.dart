class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);
}

void main() {
  var house1 = House(1, 'Dream Villa', 2500000);
  var house2 = House(2, 'City Apartment', 1800000);
  var house3 = House(3, 'Beach House', 3200000);

  var houses = [house1, house2, house3];

  print('House Details:\n');
  for (var h in houses) {
    print('ID: ${h.id}, Name: ${h.name}, Price: ${h.price}');
  }
}
