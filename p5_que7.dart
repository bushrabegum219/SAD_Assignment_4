import 'dart:io';

void main() async {
  var file = File('students.csv');
  var students = [
    ['Name', 'Age', 'Address'],
    ['Bushra Zaman', '21', 'Sylhet'],
    ['suhra zaman', '22', 'Chittagong'],
    ['zuhra zaman', '20', 'Dhaka']
  ];
  var sink = file.openWrite();
  for (var student in students) {
    sink.writeln(student.join(','));
  }
  await sink.close(); 

  print('Students data has been written to students.csv');
  print('\nReading data from students.csv:\n');
  List<String> lines = await file.readAsLines();
  for (var line in lines) {
    print(line);
  }
}
