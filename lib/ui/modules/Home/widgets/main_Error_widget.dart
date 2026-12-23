import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Style.dart';

class MainErrorWidget extends StatelessWidget {
  MainErrorWidget({super.key,required this.message,required this.onTryAgain});
String message;
VoidCallback onTryAgain;
  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        children: [
          Text(message, style:Theme.of(context).textTheme.bodySmall,),
          ElevatedButton(onPressed:onTryAgain, child:Text('Try Again',style:AppStyle.medium14black,))


        ],

      ),
    );
  }
}

