import 'package:material_ui/material_ui.dart';
import 'package:news_app/models/source/Sources.dart';

class SourceName extends StatelessWidget {
 SourceName({super.key,required this.source,required this.isSelected});
Sources  source;
bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Text(source.name??'',
      style:isSelected?
      Theme.of(context).textTheme.headlineLarge  :
      Theme.of(context).textTheme.headlineMedium,);
  }
}

