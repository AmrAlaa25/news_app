import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart'
    show
        IntPagingStateExtension,
        PagedChildBuilderDelegate,
        PagedListView,
        PagingController,
        PagingListener,
        PagingStateExtension;
import 'package:material_ui/material_ui.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/models/news/News.dart';
import 'package:news_app/models/source/Sources.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:news_app/ui/modules/Home/category_details/news/news_items.dart';
import 'package:news_app/ui/modules/Home/widgets/main_Error_widget.dart';
import 'package:news_app/ui/modules/Home/widgets/main_loading.dart';
import 'package:provider/provider.dart';

class NewsWidget extends StatefulWidget {
  NewsWidget({super.key, required this.source});
  Sources source;

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  late final PagingController<int, News> pagingController;
  @override
  void initState() {
    super.initState();
    pagingController = PagingController<int, News>(
      getNextPageKey: (state){
        if(state.lastPageIsEmpty){
          return null;
        }
        final next=state.nextIntPageKey;
        return next>10?null:next;
      },
      fetchPage: (pageKey) async {


        final response = await ApiManager.getNews(
          sourceId: widget.source.id ?? '',
          page: pageKey,
          pageSize: 10,
        );
        return response.articles ?? [];
      },
    );
  }

  @override
  void dispose() {

    pagingController.dispose();
    super.dispose();

  }

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedListView<int, News>(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<News>(
            itemBuilder: (context, item, index) => NewsItems(news: item),
            firstPageProgressIndicatorBuilder: (context) => MainLoading(),
            firstPageErrorIndicatorBuilder: (context, error) => MainErrorWidget(
              message: state.error.toString(),
              onTryAgain: () => pagingController.fetchNextPage(),
            ),
            noItemsFoundIndicatorBuilder: (context) => Center(
              child: Text(
                'No News List Found',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
            noMoreItemsIndicatorBuilder: (context) =>Center(
                child:Text('No more News',style:Theme.of(context).textTheme.headlineLarge ,),
            ) ,

          ),
        );
      },
    );
  }
}
// FutureBuilder(
// future: ApiManager.getNews(sourceId:widget.source.id??''),
// builder:(context, snapshot)
// {
// if(snapshot.connectionState==ConnectionState.waiting){
// return MainLoading() ;
// }
// else if(snapshot.hasError){
// return  MainErrorWidget(message: snapshot.error.toString(),
// onTryAgain:() {
// ApiManager.getNews(sourceId:widget.source.id??'' )  ;
// },
//
// );
// }
// else{
// var newsList=snapshot.data?.articles??[];
// return newsList.isEmpty?
// Center(
// child:Text('No News List Found',style:Theme.of(context).textTheme.headlineLarge ,) ,
// )
//     :
// ListView.builder(
//
// itemBuilder:(context, index) {
// return  NewsItems(news:newsList[index],) ;
// } ,
// itemCount: newsList.length, );
// }
//
// },)
