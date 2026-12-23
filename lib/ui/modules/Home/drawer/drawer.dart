import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/core/utils/App_Style.dart';
import 'package:news_app/core/utils/app_Size.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/modules/Home/drawer/widgets/dividerWidget.dart';
import 'package:news_app/ui/modules/Home/drawer/widgets/drawer_item_title.dart';
import 'package:news_app/ui/modules/Home/drawer/widgets/outlined_container.dart';
import 'package:news_app/ui/modules/Home/drawer/widgets/popupMenu.dart';
import 'package:provider/provider.dart';
class AppDrawer extends StatefulWidget {
  AppDrawer({super.key,required this.onTap});
VoidCallback onTap;
  @override
  State<AppDrawer> createState() => _DrawerState();
}

class _DrawerState extends State<AppDrawer> {

  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<LanguageProvider>(context);
    var themeProvider=Provider.of<ThemeProvider>(context);
    var width=context.width;
    var height=context.height;
    bool isDark=themeProvider.isDark();
    return  Drawer(
      width: width * 0.68,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppColors.whiteColor),
            child: Center(
              child: Text('News App', style: AppStyle.bold24black),
            ),
          ),
          InkWell(
            onTap:widget.onTap ,
            child: DrawerItemTitle(
              text: AppLocalizations.of(context)!.goToHome,
              icon: Icons.home_rounded,
            ),
          ),
          SizedBox(height: height * 0.02),
          DividerWidget(),
          DrawerItemTitle(
            text: AppLocalizations.of(context)!.theme,
            icon: Icons.imagesearch_roller_rounded,
          ),
          OutlinedContainer(
            text: isDark
                ? AppLocalizations.of(context)!.dark
                : AppLocalizations.of(context)!.light,
            item: PopUpMenuButton(
              textItem1: AppLocalizations.of(context)!.dark,
              textItem2: AppLocalizations.of(context)!.light,
              icon1: Icons.check,
              selectedValue: themeProvider.isDark() ? 1 : 2,
              value1: 1,
              value2: 2,
              onSelected: (selected) {
                if (selected != 1) {
                  themeProvider.changeTheme(ThemeMode.light);
                } else {
                  themeProvider.changeTheme(ThemeMode.dark);
                }
                setState(() {});
              },
            ),
          ),
          SizedBox(height: height * 0.02),
          DividerWidget(),
          DrawerItemTitle(
            text: AppLocalizations.of(context)!.language,
            icon: Icons.language,
          ),
          OutlinedContainer(
            text: (languageProvider.appLanguage == 'en')
                ? AppLocalizations.of(context)!.english
                : AppLocalizations.of(context)!.arabic,
            item: PopUpMenuButton(
              textItem1: AppLocalizations.of(context)!.english,
              textItem2: AppLocalizations.of(context)!.arabic,
              icon1: Icons.check,
              selectedValue: languageProvider.appLanguage == 'en' ? 1 : 2,
              value1: 1,
              value2: 2,
              onSelected: (selected) {
                if (selected != 1) {
                  languageProvider.changeLanguage('ar');
                } else {
                  languageProvider.changeLanguage('en');
                }
                setState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }

}
