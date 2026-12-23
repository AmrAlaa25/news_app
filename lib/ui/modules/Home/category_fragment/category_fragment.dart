import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/app_Size.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/app_category.dart';
import 'package:news_app/ui/modules/Home/category_fragment/category_item/category_item.dart';

class CategoryFragment extends StatelessWidget {
  CategoryFragment ({super.key,required this.onTap});
void Function(AppCategory) onTap;
  @override
  Widget build(BuildContext context) {
    var height=context.height;
    return  SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: height * 0.02,
        children: [
          Text(
            AppLocalizations.of(context)!.goodMorning,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
             ListView.separated(
              physics:NeverScrollableScrollPhysics(),
              shrinkWrap:true,
              itemBuilder: (context, index) => InkWell(
                onTap:(){
                  onTap(AppCategory.categories[index]);
                },
                child: CategoryItem(
                  category: AppCategory.categories[index],
                  isLeft: index % 2 == 0,
                ),
              ),
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.02),
              itemCount: AppCategory.categories.length,
            ),
        ],
      ),
    ) ;
  }
}
