import 'package:flutter/material.dart';
import 'package:ftoast/ftoast.dart';

void emptyAddTaskFieldsWarning(
  BuildContext context,
  String title,
  String subtitle,
) {
  FToast.toast(
    context,
    msg: title,
    subMsg: subtitle,
    corner: 20.0,
    duration: 2000,
    padding: const EdgeInsets.all(20),
  );
}
