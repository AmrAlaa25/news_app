
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/core/utils/App_Style.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:provider/provider.dart';

class PopUpMenuButton extends StatelessWidget {
   PopUpMenuButton({super.key,required this.textItem1,required this.textItem2,
     required this.icon1,
     required this.onSelected,required this.value1,required this.value2 ,required this.selectedValue   });
  String textItem1;
  String textItem2;
  IconData  icon1;
  int selectedValue;
  int  value1;
  int value2;
  void Function(int)?onSelected;
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<LanguageProvider>(context);

    return     PopupMenuButton(
        icon: Icon(Icons.arrow_drop_down),
        iconSize: 25,
        iconColor:AppColors.whiteColor,
        color:AppColors.whiteColor ,
        onSelected:onSelected ,
        offset:  Offset(0, 35),
        itemBuilder:(context) =>[
          PopupMenuItem<int>(
              value:value1,
              child:Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(textItem1,style:AppStyle.medium20black,),
              selectedValue==1?Icon(icon1):SizedBox.shrink()
                ],
              )


          ),
          PopupMenuItem<int>(
              value:value2,
              child:Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(textItem2, style:AppStyle.medium20black,),
                  selectedValue==2?Icon(icon1):SizedBox.shrink()

                ],
              )

          ),
        ]

    )  ;
  }
}
