import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/models/app_category.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:news_app/ui/modules/Home/category_details/sources/source_widget.dart';
import 'package:news_app/ui/modules/Home/widgets/main_Error_widget.dart';
import 'package:news_app/ui/modules/Home/widgets/main_loading.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
   CategoryDetails({super.key,required this.category});
AppCategory category;
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<LanguageProvider>(context);
    return  FutureBuilder(future:ApiManager.getSource(categoryId:widget.category.id,locale:languageProvider.appLanguage ),
      builder:(context, snapshot) {
      if(snapshot.connectionState==ConnectionState.waiting ){
        return MainLoading();
      }
      else if(snapshot.hasError){
return MainErrorWidget(
    message: 'Something went wrong',
    onTryAgain:() {
          ApiManager.getSource( categoryId:widget.category.id);
          setState(() {

                    });
        }, ) ;
      }
      else if(snapshot.data!.status!='ok'){
        return MainErrorWidget(
          message: snapshot.data!.message!,
          onTryAgain:() {
            ApiManager.getSource(categoryId:widget.category.id );
            setState(() {

            });

          }, );
      } else{
        var sourceList= snapshot.data!.sources??[];
            return SourceWidget(sourcesList:sourceList );
      }



        },  )   ;
  }
}

