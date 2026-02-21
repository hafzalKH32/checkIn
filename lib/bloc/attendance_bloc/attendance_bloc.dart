import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../model/employee.dart';
import 'attendance_event.dart';
import 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AttendanceBloc() : super(const AttendanceState([])) {
    on<LoadEmployees>(_loadEmployees);
    on<CheckInEvent>(_checkIn);
    on<CheckOutEvent>(_checkOut);
  }

  /// 🔹 Load Employees (Proper Stream Handling)
  Future<void> _loadEmployees(
      LoadEmployees event,
      Emitter<AttendanceState> emit,
      ) async {

    await emit.forEach<QuerySnapshot>(
      _firestore.collection("employees").snapshots(),
      onData: (snapshot) {
        final employees = snapshot.docs
            .map((doc) =>
            Employee.fromMap(doc.data() as Map<String, dynamic>, doc.id))
            .toList();

        return AttendanceState(employees);
      },
    );
  }

  /// 🔹 Check In
  Future<void> _checkIn(
      CheckInEvent event,
      Emitter<AttendanceState> emit,
      ) async {

    final employeeRef =
    _firestore.collection("employees").doc(event.id);

    // Prevent double check-in
    final doc = await employeeRef.get();
    final isCheckedIn = doc.data()?["isCheckedIn"] ?? false;

    if (isCheckedIn) return;

    await employeeRef.collection("attendance").add({
      "checkIn": FieldValue.serverTimestamp(),
      "checkOut": null,
      "date": FieldValue.serverTimestamp(),
    });

    await employeeRef.update({
      "isCheckedIn": true,
    });
  }

  /// 🔹 Check Out
  Future<void> _checkOut(
      CheckOutEvent event,
      Emitter<AttendanceState> emit,
      ) async {

    final employeeRef =
    _firestore.collection("employees").doc(event.id);

    final query = await employeeRef
        .collection("attendance")
        .where("checkOut", isEqualTo: null)
        .limit(1)
        .get();

    if (query.docs.isNotEmpty) {
      await query.docs.first.reference.update({
        "checkOut": FieldValue.serverTimestamp(),
      });
    }

    await employeeRef.update({
      "isCheckedIn": false,
    });
  }
}