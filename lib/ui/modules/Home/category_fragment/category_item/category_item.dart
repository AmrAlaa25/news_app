import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Style.dart';
import 'package:news_app/core/utils/app_Size.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/app_category.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class CategoryItem extends StatelessWidget {
  CategoryItem({super.key,required this.category,required this.isLeft});
  AppCategory category;
  bool isLeft;

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var languageProvider = Provider.of<LanguageProvider>(context);
    var isDark = themeProvider.isDark();
    var height = context.height;
    return  Container(
      clipBehavior:Clip.antiAlias ,
      height:height*0.23,
      decoration:BoxDecoration(
        color:Theme.of(context).dividerColor,
        borderRadius:BorderRadius.circular(16),
      ) ,
      child:Row(
        textDirection:isLeft? TextDirection.ltr :TextDirection.rtl,
        children: [
          Expanded(
              flex:2 ,
              child: Image(image:AssetImage(category.image) ,height:height*0.23,fit:BoxFit.fill,)),
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment:MainAxisAlignment.spaceAround ,
              children: [
                Text(languageProvider.appLanguage=='en'?
                  category.englishName
                    :
              category.arabicName

              ,style:isDark?AppStyle.bold24black.copyWith(fontSize: 30):AppStyle.bold24white.copyWith(fontSize: 30),),
                Container(
                  decoration: BoxDecoration(
                      color:Theme.of(context).primaryColor.withValues(alpha: 0.5),
                      borderRadius:BorderRadius.circular(360)
                  ) ,
                  child:Row(
                    mainAxisSize: MainAxisSize.min,
                    textDirection:isLeft? TextDirection.ltr :TextDirection.rtl,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(AppLocalizations.of(context)!.viewAll,style:Theme.of(context).textTheme.bodyLarge ,),
                      ),
                      CircleAvatar(
                        radius: 27,
                        backgroundColor:Theme.of(context).primaryColor ,
                        foregroundColor:Theme.of(context).dividerColor,
                        child: (isLeft)?
                        Icon(Icons.arrow_forward_ios_rounded,size: 30,):
                        Icon(Icons.arrow_back_ios_rounded,size: 30,),
                      )
                    ],
                  ) ,

                )

              ],

            ),
          )

        ],

      ) ,

    )
    ;
  }
}
