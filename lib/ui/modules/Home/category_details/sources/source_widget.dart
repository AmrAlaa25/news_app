import 'package:material_ui/material_ui.dart';
import 'package:news_app/models/app_category.dart';
import 'package:news_app/models/news/Source.dart';
import 'package:news_app/models/source/Sources.dart';
import 'package:news_app/ui/modules/Home/category_details/news/news_widget.dart';
import 'package:news_app/ui/modules/Home/category_details/sources/source_name.dart';

class SourceWidget extends StatefulWidget {
 List<Sources>sourcesList=[];
 SourceWidget ({super.key,required this.sourcesList});

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
 var selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(

        length:widget.sourcesList.length,
        child:Column(
          children: [
            TabBar(
              onTap:(index) {
                selectedIndex=index;
                setState(() {
                                });
                            } ,
              tabAlignment:TabAlignment.start ,
              isScrollable: true,
                indicatorColor:Theme.of(context).dividerColor ,
                dividerColor:Colors.transparent ,
                tabs:widget.sourcesList.map((source) {
              return SourceName(source: source, isSelected:selectedIndex==widget.sourcesList.indexOf(source)) ;
            }).toList() ),
            Expanded(child: NewsWidget(
                key:ValueKey(widget.sourcesList[selectedIndex].id) ,
                source:widget.sourcesList[selectedIndex] )),
          ],
        )

    );
  }
}

