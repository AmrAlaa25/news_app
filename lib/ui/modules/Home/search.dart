import 'package:material_ui/material_ui.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/models/news/New_response.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/modules/Home/category_details/news/news_items.dart';
import 'package:news_app/ui/modules/Home/widgets/main_Error_widget.dart';
import 'package:news_app/ui/modules/Home/widgets/main_loading.dart';
import 'package:provider/provider.dart';

class DataSearch extends SearchDelegate<String?> {

  ThemeData appBarTheme(BuildContext context) {
   var themeProvider=Provider.of<ThemeProvider>(context);
    final theme = Theme.of(context);
    final fg = theme.dividerColor;
    return theme.copyWith(
      appBarTheme: theme.appBarTheme.copyWith(
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: fg),
      ),
      textSelectionTheme: TextSelectionThemeData(cursorColor:fg),
      textTheme: theme.textTheme.copyWith(
        titleLarge: TextStyle(color: fg, fontSize: 18),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.grey),
      ),
    );
  }

  @override
  Widget buildFlexibleSpace(BuildContext context)=> SafeArea(
      child: Container(
        decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: BoxBorder.all(
            color:Theme.of(context).dividerColor,
            width: 2
          )
        ) ,
      )


  );

  List<Widget> buildActions(BuildContext context) {
    //Actions for app bar
    return [IconButton(icon: Icon(Icons.close,color:AppColors.whiteColor,),
        onPressed:()=> query.isEmpty?close(context, null) :query=''
    )];
  }
  @override
  Widget buildLeading(BuildContext context)=>Icon(Icons.search,color: AppColors.whiteColor,);

  Future<NewResponse?> suggest(String q)async{
   await Future.delayed(Duration(milliseconds: 500));
    if(q!=query){
      return  null;
    }
  return ApiManager.searchNews(searchQuery:q );
  }

  Widget buildSuggestions(BuildContext context){
    if(query.trim().isEmpty) return  Center(child: Text('Write here'));
      return FutureBuilder(future:suggest(query),
          builder:(context, snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
          return MainLoading();
        }

        if(snapshot.hasError){
          return MainErrorWidget(message: snapshot.error.toString(), onTryAgain:(){} );
        }
        final suggestArticles=snapshot.data?.articles??[];
                  if(suggestArticles.isEmpty){
                    return Center(child: Text('No results',style:Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: Colors.red
                    ) ,) ,);
                  }
              return ListView.builder(itemBuilder:(context, index) => NewsItems(news:suggestArticles[index]),
            itemCount: suggestArticles.length
            ,);


                    }
      )   ;

  }

  Widget buildResults(BuildContext context){
 if(query.trim().isEmpty) return buildSuggestions(context);

    return  FutureBuilder(
        future:ApiManager.searchNews(searchQuery:query),
        builder:(context, snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting){
            return  Center(child: MainLoading());
          }
          else if(snapshot.hasError){

            return Center(
              child: MainErrorWidget(
              message: snapshot.error.toString(),
              onTryAgain: () => ApiManager.searchNews(searchQuery: query),)   ,  )  ;

          }else{
            final articles=snapshot.data?.articles??[];
            return  ListView.builder(itemBuilder: (context, index) => NewsItems(news:articles[index] )  ,
            itemCount: articles.length,
            );
          }



                },


    )  ;



    }

}