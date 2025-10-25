import 'dart:io';

void main() {
  var file = File('hello.txt');
  String friendName = 'suhra Khan';
  file.writeAsStringSync('\n$friendName', mode: FileMode.append);

  print('Your friend\'s name has been appended to hello.txt');
}
