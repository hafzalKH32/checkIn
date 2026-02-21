class Employee {
  final String id;
  final String name;
  final String role;
  final bool isCheckedIn;
  final DateTime? checkInTime;
  final DateTime? checkOutTime;

  Employee({
    required this.id,
    required this.name,
    required this.role,
    required this.isCheckedIn,
    this.checkInTime,
    this.checkOutTime,
  });

  factory Employee.fromMap(Map<String, dynamic> map, String id) {
    return Employee(
      id: id,
      name: map['name'],
      role: map['role'],
      isCheckedIn: map['isCheckedIn'] ?? false,
      checkInTime: map['checkInTime']?.toDate(),
      checkOutTime: map['checkOutTime']?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "role": role,
      "isCheckedIn": isCheckedIn,
      "checkInTime": checkInTime,
      "checkOutTime": checkOutTime,
    };
  }

  Employee copyWith({
    bool? isCheckedIn,
    DateTime? checkInTime,
    DateTime? checkOutTime,
  }) {
    return Employee(
      id: id,
      name: name,
      role: role,
      isCheckedIn: isCheckedIn ?? this.isCheckedIn,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
    );
  }
}