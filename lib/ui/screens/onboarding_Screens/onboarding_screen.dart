import 'package:evently/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_routes.dart';
import '../../../core/utils/app_styles.dart';
import '../widgets/custom_elevated_button.dart';

class OnboardingItem {
  final String lightImage;
  final String darkImage;
  final String title;
  final String description;

  const OnboardingItem({
    required this.lightImage,
    required this.darkImage,
    required this.title,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;


  void goToLogin() {
    Navigator.pushReplacementNamed(context, AppRoutes.loginRouteName);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final List<OnboardingItem> items = [
      OnboardingItem(
        lightImage: AppAssets.onBoarding2LightImage,
        darkImage: AppAssets.onBoarding2DarkImage,
        title: loc.onboarding_1_title,
        description: loc.onboarding_1_desc,
      ),
      OnboardingItem(
        lightImage: AppAssets.onBoarding3LightImage,
        darkImage: AppAssets.onBoarding3DarkImage,
        title: loc.onboarding_2_title,
        description: loc.onboarding_2_desc,
      ),
      OnboardingItem(
        lightImage: AppAssets.onBoarding4LightImage,
        darkImage: AppAssets.onBoarding4DarkImage,
        title: loc.onboarding_3_title,
        description: loc.onboarding_3_desc,
      ),
    ];

    final item = items[currentIndex];
    final isLast = currentIndex == items.length - 1;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  currentIndex > 0
                      ? IconButton(
                    onPressed: () {
                      setState(() {
                        currentIndex--;
                      });
                    },
                    icon: Icon(
                      Icons.arrow_back_ios,
                      color: Theme.of(context).cardColor,
                    ),
                  )
                      : const SizedBox(width: 48),

                  Image.asset(
                    isDark ? AppAssets.logoDarkImage : AppAssets.logoLightImage,
                    height: 28,
                  ),

                  !isLast
                      ? TextButton(
                    onPressed: goToLogin,
                    child: Text(
                      loc.skip,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  )
                      : const SizedBox(width: 48),
                ],
              ),

              Expanded(
                child: Center(
                  child: Image.asset(isDark ? item.darkImage : item.lightImage),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildDot(0),
                  buildDot(1),
                  buildDot(2),
                ],
              ),
              const SizedBox(height: 20),

              Text(
                item.title,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 12),
              Text(
                item.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: CustomElevatedButton(
                  onPressed: () {
                    if (isLast) {
                      goToLogin();
                    } else {
                      setState(() {
                        currentIndex++;
                      });
                    }
                  },
                  backgroundColor: Theme.of(context).cardColor,
                  verticalPadding: 16,
                  child: Text(
                    isLast ? loc.get_started : loc.next,
                    style: AppStyles.medium20White,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDot(int index) {
    final isSelected = index == currentIndex;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isSelected ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isSelected
            ? Theme.of(context).cardColor
            : Theme.of(context).dividerColor,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}