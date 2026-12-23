import 'package:flutter/material.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/core/utils/app_Size.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: AppColors.whiteColor,
      endIndent:context.width * 0.06,
      indent:context.width * 0.06,
    );
  }
}
