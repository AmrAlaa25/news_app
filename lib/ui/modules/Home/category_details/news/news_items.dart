import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Assets.dart';
import 'package:news_app/core/utils/App_Style.dart';
import 'package:news_app/core/utils/app_Size.dart';
import 'package:news_app/models/news/News.dart';
import 'package:news_app/ui/modules/Home/category_details/news/widget/bottem_sheet.dart';
import 'package:news_app/ui/modules/Home/widgets/main_loading.dart';
import 'package:webview_flutter/webview_flutter.dart';


class NewsItems extends StatefulWidget {
   NewsItems({super.key,required this.news});
News news;

  @override
  State<NewsItems> createState() => _NewsItemsState();
}

class _NewsItemsState extends State<NewsItems> {
late  WebViewController webViewController ;
  @override
    void initState() {
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.news.url ?? ''));
  }
  @override
  Widget build(BuildContext context) {

    var theme=Theme.of(context);
    var textTheme=Theme.of(context).textTheme;
    var height=context.height;
    var width=context.width;
    return InkWell(
      onTap:() =>bottomSheet(

        onTap:(){
           Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => Scaffold(
                  appBar: AppBar(),
                  body: webView(),
                ),
              ),
            );
          }
      )  ,
      child: Container(
         margin:EdgeInsets.symmetric(
           horizontal:width*0.035,
           vertical:height*0.015,
         ) ,
        padding:EdgeInsets.symmetric(
          horizontal:width*0.02,
          vertical: height*0.01,
        ) ,
        decoration:BoxDecoration(
          borderRadius:BorderRadius.circular(16),
          color: theme.primaryColor,
          border:BoxBorder.all(
            color:theme.dividerColor,
            width:2,
          )
        ) ,
       child:Column(
         crossAxisAlignment:CrossAxisAlignment.start ,
         spacing:height*0.015 ,
         children: [
          ClipRRect(
           borderRadius:BorderRadius.circular(8)
            , child: CachedNetworkImage(
            height:height*0.25,
               width:double.infinity ,

            fit:BoxFit.cover,

               imageUrl:  widget.news.urlToImage??'',
               placeholder: (context, url) => MainLoading(),
               errorWidget: (context, url, error) => Center(child: Icon(Icons.error,color:Colors.red ,)),
             ),
           ),
           Text(widget.news.title??'',style:textTheme.headlineLarge,),
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
              Expanded(child: Text("By :${widget.news.author??''}",style:AppStyle.medium12gray ,)),
              Text(timeAgo(d:DateTime.parse(widget.news.publishedAt??'') ),style:AppStyle.medium12gray),
             ],
           ),



         ],

       ) ,


      ),
    );
  }

   String timeAgo({required DateTime d}) {
     Duration diff = DateTime.now().difference(d);
      // if (diff.inHours > 0)
      //   return "${diff.inHours} ${diff.inHours == 1 ? "hour" : "hours"} ago";
     if (diff.inMinutes > 0)
       return "${diff.inMinutes} ${diff.inMinutes == 1 ? "minute" : "minutes"} ago";
     return "just now";
   }

   Future<dynamic> bottomSheet({required VoidCallback onTap} ){
    return showModalBottomSheet(context: context,
      backgroundColor:Colors.transparent,
        isScrollControlled:true ,
        constraints:BoxConstraints(
           maxHeight: context.height*0.75,
          maxWidth:context.width*0.92
        ) ,
       builder: (context) {
          return Bottom_Sheet( news:widget.news,
                                onPressed:onTap ,   );


        },

    );

   }



Widget webView(){
    return WebViewWidget(
        controller: webViewController
    );
}








}
