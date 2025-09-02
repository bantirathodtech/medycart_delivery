// class Product {
//   final String id;
//   final String areaId;
//   final String mainCategoryId;
//   final String categoryId;
//   final String subCategoryId;
//   final String sellerId;
//   final String productId;
//   final String productName;
//   final String productDesc;
//   final String productImage;
//   final double productPrice;
//   final double productSellingPrice;
//   final String availabilityStatus;
//   final String availableStatusDesc;
//
//   Product({
//     required this.id,
//     required this.areaId,
//     required this.mainCategoryId,
//     required this.categoryId,
//     required this.subCategoryId,
//     required this.sellerId,
//     required this.productId,
//     required this.productName,
//     required this.productDesc,
//     required this.productImage,
//     required this.productPrice,
//     required this.productSellingPrice,
//     required this.availabilityStatus,
//     required this.availableStatusDesc,
//   });
//
//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       id: json['id'] as String,
//       areaId: json['area_id'] as String,
//       mainCategoryId: json['main_category_id'] as String,
//       categoryId: json['category_id'] as String,
//       subCategoryId: json['sub_category_id'] as String,
//       sellerId: json['seller_id'] as String,
//       productId: json['product_id'] as String,
//       productName: json['product_name'] as String,
//       productDesc: json['product_desc'] as String,
//       productImage: json['product_image'] as String,
//       productPrice: double.parse(json['product_price'] as String),
//       productSellingPrice:
//           double.parse(json['product_selling_price'] as String),
//       availabilityStatus: json['availability_status'] as String,
//       availableStatusDesc: json['available_status_desc'] as String,
//     );
//   }
// }
