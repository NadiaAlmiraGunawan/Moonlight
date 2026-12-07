class ReservationModel {
  final int id;
  final int tableId;
  final String tableNumber;
  final int numberOfPeople;
  final String reservationDate;
  final String startTime;
  final int duration;
  final String status;
  final String? notes;

  ReservationModel({
    required this.id,
    required this.tableId,
    required this.tableNumber,
    required this.numberOfPeople,
    required this.reservationDate,
    required this.startTime,
    required this.duration,
    required this.status,
    this.notes,
  });

  factory ReservationModel.fromJson(Map<String, dynamic> json) {
    return ReservationModel(
      id: json['id'],
      tableId: json['table_id'],
      tableNumber: json['table_number']?.toString() ?? '',
      numberOfPeople: json['number_of_people'],
      reservationDate: json['reservation_date'],
      startTime: json['start_time'],
      duration: json['duration'],
      status: json['status'],
      notes: json['notes'],
    );
  }
}