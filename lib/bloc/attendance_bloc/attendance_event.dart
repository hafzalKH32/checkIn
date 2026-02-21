import 'package:equatable/equatable.dart';

abstract class AttendanceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadEmployees extends AttendanceEvent {}
class CheckInEvent extends AttendanceEvent {
  final String id;
  CheckInEvent(this.id);
}
class CheckOutEvent extends AttendanceEvent {
  final String id;
  CheckOutEvent(this.id);
}