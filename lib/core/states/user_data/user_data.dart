import 'package:flutter/material.dart';

import '../../../features/auth/data/models/user_model.dart';
import '../../../features/auth/viewmodel/auth_provider.dart';
import '../helpers/provider_helper.dart';

class UserData {
  static AuthProvider _auth(BuildContext context) =>
      ProvidersHelper.auth(context);

  static String? deliveryBoyId(BuildContext context) =>
      _auth(context).user?.deliveryBoyId;
  static String? email(BuildContext context) => _auth(context).user?.email;
  static String? name(BuildContext context) => _auth(context).user?.name;
  static String? phoneNumber(BuildContext context) =>
      _auth(context).user?.phoneNumber;
  static String? areaId(BuildContext context) => _auth(context).user?.areaId;
  static AreaDetails? areaDetails(BuildContext context) =>
      _auth(context).user?.areaDetails;
}
