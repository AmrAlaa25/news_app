import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Assets.dart';
import 'package:news_app/core/utils/app_Size.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/modules/Home/layout_screen.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var width = context.width;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ZoomIn(
                duration:Duration(seconds: 2) ,
                child: Center(
                  child: Image(
                    image: AssetImage(
                      themeProvider.isDark()
                          ? AppAssets.newsLogoDarkImage
                          : AppAssets.newsLogoLightImage,
                    ),
                  ),
                ),
              ),
            ),
            FadeInUp(
              delay:Duration(seconds:2) ,
              onFinish:(direction) {
                        Navigator.pushReplacement(context,MaterialPageRoute(builder:
                        (context) {
                          return LayOutScreen();
                                                },
                        ) );
                            } ,
              child: Center(
                child: Image(
                  image: AssetImage(
                    themeProvider.isDark()
                        ? AppAssets.newsBrandDarkImage
                        : AppAssets.newsBrandLightImage,
                  ),
                  width: width * 0.55,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
