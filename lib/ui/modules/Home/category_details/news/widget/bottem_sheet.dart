import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/app_Size.dart';
import 'package:news_app/models/news/News.dart';
import 'package:news_app/ui/modules/Home/widgets/main_loading.dart';

class Bottom_Sheet extends StatelessWidget {
  News news;
  Bottom_Sheet({super.key,required  this.onPressed,required this.news});
  VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    var height=context.height;
    var width=context.width;
    var theme=Theme.of(context);
    var textTheme=Theme.of(context).textTheme;
    return SingleChildScrollView(
      child: Padding(
        padding:  EdgeInsets.only(
            bottom:height*0.03
        ),
        child: Container(
          height:height*0.48,
          padding:EdgeInsets.symmetric(
              horizontal:width*0.02,
              vertical:height*0.01
          ) ,
          decoration:BoxDecoration(
              color:theme.dividerColor,
              borderRadius:BorderRadius.circular(16)
          ) ,
          clipBehavior:Clip.antiAlias ,

          child: Column(
            spacing:height*0.01 ,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius:BorderRadius.circular(8)
                , child: CachedNetworkImage(
                imageUrl: news.urlToImage??'',
                height:height*0.25,
                fit:BoxFit.cover,
                placeholder: (context, url) => MainLoading(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
              ),
              Expanded(child: Text(news.content??'',style:theme.textTheme.displaySmall ,)),
              ElevatedButton(onPressed: onPressed,
                  style:ElevatedButton.styleFrom(
                      shape:RoundedRectangleBorder(
                        borderRadius:BorderRadius.circular(8),
                      ) ,
                      backgroundColor:theme.primaryColor,
                      padding:EdgeInsets.symmetric(
                          vertical: height*0.02,
                          horizontal:width*0.02
                      )

                  )

                  ,child:
                  Text('View Full Articel',style:theme.textTheme.headlineSmall ,)
              )

            ],


          ),
        ),
      ),
    );
  }
}

