import 'package:evently/core/utils/app_assets.dart';
import 'package:evently/core/utils/app_routes.dart';
import 'package:evently/core/utils/app_styles.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/custom_elevated_button.dart';
import 'option_button.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final themeProvider = context.watch<AppThemeProvider>();
    final languageProvider = context.watch<AppLanguageProvider>();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEnglish = languageProvider.isEnglish();
    final isDarkMode = themeProvider.appTheme == ThemeMode.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  isDark ? AppAssets.logoDarkImage : AppAssets.logoLightImage,
                  height: 28,
                ),
              ),
              Expanded(
                child: Center(
                  child: Image.asset(
                    isDark ? AppAssets.onBoardingDarkImage : AppAssets.onBoardingLightImage,
                  ),
                ),
              ),
              Text(
                loc.onboarding_personalize_title,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 12),
              Text(
                loc.onboarding_personalize_desc,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    loc.language,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Row(
                    children: [
                      OptionButton(
                        isSelected: isEnglish,
                        onTap: () => languageProvider.changeLanguage('en'),
                        child: Text(loc.english),
                      ),
                      const SizedBox(width: 8),
                      OptionButton(
                        isSelected: !isEnglish,
                        onTap: () => languageProvider.changeLanguage('ar'),
                        child: Text(loc.arabic),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    loc.theme,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Row(
                    children: [
                      OptionButton(
                        isSelected: !isDarkMode,
                        onTap: () =>
                            themeProvider.changeTheme(ThemeMode.light),
                        child: const Icon(Icons.wb_sunny_outlined, size: 20),
                      ),
                      const SizedBox(width: 8),
                      OptionButton(
                        isSelected: isDarkMode,
                        onTap: () => themeProvider.changeTheme(ThemeMode.dark),
                        child: const Icon(Icons.nightlight_outlined, size: 20),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: CustomElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.onboarding,
                    );
                  },
                  backgroundColor: Theme.of(context).cardColor,
                  verticalPadding: 16,
                  child: Text(loc.lets_start, style: AppStyles.medium20White),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


