import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/platform_utils.dart';

class AdaptiveDialogs {
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required String content,
    required List<AdaptiveDialogAction> actions,
  }) {
    if (PlatformUtils.isIOS) {
      return showCupertinoDialog<T>(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(title),
          content: Text(content),
          actions: actions
              .map(
                (action) => CupertinoDialogAction(
                  onPressed: () {
                    action.onPressed?.call();
                    Navigator.of(context).pop(action.returnValue);
                  },
                  child: Text(action.text),
                ),
              )
              .toList(),
        ),
      );
    } else {
      return showDialog<T>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: actions
              .map(
                (action) => TextButton(
                  onPressed: () {
                    action.onPressed?.call();
                    Navigator.of(context).pop(action.returnValue);
                  },
                  child: Text(action.text),
                ),
              )
              .toList(),
        ),
      );
    }
  }
}

class AdaptiveDialogAction<T> {
  final String text;
  final VoidCallback? onPressed;
  final T? returnValue;

  AdaptiveDialogAction({
    required this.text,
    this.onPressed,
    this.returnValue,
  });
}
