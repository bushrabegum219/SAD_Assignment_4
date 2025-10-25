import 'dart:io';

void main() {
  var file = File('hello.txt');
  String myName = 'Bushra Zaman';
  file.writeAsStringSync(myName);

  print('Your name has been written to hello.txt');
}
