import 'package:flutter/material.dart';
import 'package:news_app/core/utils/App_Colors.dart';

class MainLoading extends StatelessWidget {
  const MainLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color:  AppColors.grayColor,
      ),
    );
  }
}

