class Alarm {
  final String id;
  final String time;
  final String location;
  final String plate;
  final int ringelmannLevel;
  final String status; // 'unprocessed', 'pending', 'processed'
  final String imageUrl;

  Alarm({
    required this.id,
    required this.time,
    required this.location,
    required this.plate,
    required this.ringelmannLevel,
    required this.status,
    required this.imageUrl,
  });
}
