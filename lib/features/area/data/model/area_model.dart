// class AreaModel {
//   final String id;
//   final int areaId;
//   final String prefix;
//   final String finalAreaId;
//   final String areaName;
//   final double deliveryCharges;
//   final bool isActive;
//
//   AreaModel({
//     required this.id,
//     required this.areaId,
//     required this.prefix,
//     required this.finalAreaId,
//     required this.areaName,
//     required this.deliveryCharges,
//     required this.isActive,
//   });
//
//   factory AreaModel.fromJson(Map<String, dynamic> json) {
//     return AreaModel(
//       id: json['id']?.toString() ?? '',
//       areaId: int.tryParse(json['area_id']?.toString() ?? '0') ?? 0,
//       prefix: json['prefix']?.toString() ?? '',
//       finalAreaId: json['final_area_id']?.toString() ?? '',
//       areaName: json['area_name']?.toString() ?? 'Unknown Area',
//       deliveryCharges:
//           double.tryParse(json['delivery_charges']?.toString() ?? '0') ?? 0.0,
//       isActive: json['active_status']?.toString() == '1',
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'area_id': areaId.toString(),
//         'prefix': prefix,
//         'final_area_id': finalAreaId,
//         'area_name': areaName,
//         'delivery_charges': deliveryCharges.toStringAsFixed(2),
//         'active_status': isActive ? '1' : '0',
//       };
//
//   @override
//   String toString() {
//     return '$areaName (₹$deliveryCharges)';
//   }
// }
