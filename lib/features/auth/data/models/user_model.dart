class AreaDetails {
  final String id;
  final String areaId;
  final String areaName;

  AreaDetails({required this.id, required this.areaId, required this.areaName});

  factory AreaDetails.fromJson(Map<String, dynamic> json) {
    return AreaDetails(
      id: json['id'].toString(),
      areaId: json['area_id'].toString(),
      areaName: json['area_name'] ?? '',
    );
  }
}

class UserModel {
  final String? deliveryBoyId;
  final String? email;
  final String? name;
  final String? phoneNumber;
  final String? areaId;
  final AreaDetails? areaDetails;

  UserModel({
    this.deliveryBoyId,
    this.email,
    this.name,
    this.phoneNumber,
    this.areaId,
    this.areaDetails,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      deliveryBoyId: json['delivery_boy_id']?.toString(),
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      areaId: json['area_id']?.toString(),
      areaDetails: json['area_details'] != null
          ? AreaDetails.fromJson(json['area_details'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'delivery_boy_id': deliveryBoyId,
      'email': email,
      'name': name,
      'phone_number': phoneNumber,
      'area_id': areaId,
      'area_details': areaDetails != null
          ? {
              'id': areaDetails!.id,
              'area_id': areaDetails!.areaId,
              'area_name': areaDetails!.areaName,
            }
          : null,
    };
  }
}
