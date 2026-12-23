import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/core/utils/app_Size.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/app_category.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/modules/Home/category_details/category_details.dart';
import 'package:news_app/ui/modules/Home/category_fragment/category_fragment.dart';
import 'package:news_app/ui/modules/Home/drawer/drawer.dart';
import 'package:news_app/ui/modules/Home/search.dart';
import 'package:provider/provider.dart';

class LayOutScreen extends StatefulWidget {
  const LayOutScreen({super.key});

  @override
  State<LayOutScreen> createState() => _LayOutScreenState();
}

class _LayOutScreenState extends State<LayOutScreen> {
 AppCategory? selectedCategory;
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var languageProvider = Provider.of<LanguageProvider>(context);
    var width = context.width;
    var height = context.height;
    var isDark = themeProvider.isDark();
    // bool isSearch=false;
    return Scaffold(
      appBar:AppBar(
        title: Text(
           languageProvider.appLanguage=='en'?
           selectedCategory?.englishName??'Home'
              :
          selectedCategory?.arabicName ??'الرئيسية', style: Theme.of(context).textTheme.bodySmall),
        actions: [
          IconButton(onPressed: (){
          showSearch(context: context, delegate: DataSearch());
          },icon:Icon(Icons.search, size: 35))

        ],
      ),
      drawer:AppDrawer(
        onTap: backToHome,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.03,
          vertical: height * 0.02,
        ),
        child:selectedCategory==null?
        CategoryFragment (onTap:changeCategory)
            :
        CategoryDetails( category: selectedCategory!,  )
        ,
      ),
    );
  }
  void changeCategory(AppCategory category){
selectedCategory=category;
setState(() {
});
  }
  void backToHome(){
selectedCategory=null;
setState(() {
});
Navigator.pop(context);
  }
}
