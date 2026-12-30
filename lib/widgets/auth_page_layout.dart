import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'app_logo_widgets.dart';
import 'my_button_widget.dart';

class AuthPageLayout extends StatelessWidget {
  const AuthPageLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.formFields,
    required this.submitLabel,
    required this.onSubmit,
    required this.footerPrompt,
    required this.footerActionLabel,
    required this.onFooterAction,
  });

  final String title;
  final String subtitle;
  final Widget formFields;
  final String submitLabel;
  final VoidCallback onSubmit;
  final String footerPrompt;
  final String footerActionLabel;
  final VoidCallback onFooterAction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primaryLight, AppColors.primary],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final shouldFillViewport = constraints.maxHeight >= 700;
                final content = _buildContent(
                  includeSpacer: shouldFillViewport,
                );
                final padding = Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: content,
                );

                return CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    if (shouldFillViewport)
                      SliverFillRemaining(hasScrollBody: false, child: padding)
                    else
                      SliverToBoxAdapter(child: padding),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent({required bool includeSpacer}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          children: [
            const SizedBox(height: 8),
            const AppLogoWidget(),
            const SizedBox(height: 16),
            SizedBox(
              height: 32,
              child: Center(
                child: Text(
                  title,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.surface,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 22,
              child: Center(
                child: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.surface),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        formFields,
        if (includeSpacer) const Spacer(),
        const SizedBox(height: 16),
        MyButtonWidget(title: submitLabel, onPressed: onSubmit),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              footerPrompt,
              style: const TextStyle(color: AppColors.surface),
            ),
            TextButton(
              onPressed: onFooterAction,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primarySoft,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(48, 48),
              ),
              child: Text(footerActionLabel),
            ),
          ],
        ),
      ],
    );
  }
}
