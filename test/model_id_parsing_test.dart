import 'package:flutter_test/flutter_test.dart';
import 'package:hovedopgave_flutter_app/models/employee_model.dart';
import 'package:hovedopgave_flutter_app/models/school_model.dart';

void main() {
  test('School.fromJson reads the API id field', () {
    final school = School.fromJson({'id': 42});

    expect(school.schoolId, 42);
  });

  test('Employee.fromJson reads the API schoolID field', () {
    final employee = Employee.fromJson({
      'schoolID': 42,
      'role': {'roleName': 'Principal'},
      'name': 'Alex Example',
    });

    expect(employee.schoolId, 42);
  });
}
