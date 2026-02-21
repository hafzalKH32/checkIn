import 'package:equatable/equatable.dart';
import '../../model/employee.dart';

class AttendanceState extends Equatable {
  final List<Employee> employees;
  const AttendanceState(this.employees);

  @override
  List<Object?> get props => [employees];
}