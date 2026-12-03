class DashboardModel {
  final int totalUser;
  final int totalRuangan;
  final int totalBooking;
  final int ruanganTersedia;

  DashboardModel({
    required this.totalUser,
    required this.totalRuangan,
    required this.totalBooking,
    required this.ruanganTersedia,
  });
  
  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalUser: json['totalUser'] ?? 0,
      totalRuangan: json['totalRuangan'] ?? 0,
      totalBooking: json['totalBooking'] ?? 0,
      ruanganTersedia: json['ruanganTersedia'] ?? 0,
    );
  }
}