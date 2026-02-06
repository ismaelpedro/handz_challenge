import 'package:flutter/material.dart';
import 'package:handz_ds/handz_ds.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ValueNotifier<Brand> _brandNotifier = ValueNotifier<Brand>(Brand.brandA);

  @override
  void dispose() {
    _brandNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Brand>(
      valueListenable: _brandNotifier,
      builder: (context, brand, child) {
        return MaterialApp(
          title: 'Handz Design System',
          debugShowCheckedModeBanner: false,
          theme: DSThemeFactory.create(
            extension: brand == Brand.brandA ? brandATheme : brandBTheme,
          ),
          home: PlaygroundPage(brandNotifier: _brandNotifier),
        );
      },
    );
  }
}

enum Brand { brandA, brandB }

class PlaygroundPage extends StatelessWidget {
  final ValueNotifier<Brand> brandNotifier;

  const PlaygroundPage({super.key, required this.brandNotifier});

  @override
  Widget build(BuildContext context) {
    final dsTheme = context.dsTheme;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const DSText.headline2('DS Playground'),
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: dsTheme.onBackground,
          actions: [
            ValueListenableBuilder<Brand>(
              valueListenable: brandNotifier,
              builder: (context, brand, child) {
                return Row(
                  children: [
                    DSText.body2(
                      brand == Brand.brandA ? 'Brand A' : 'Brand B',
                      fontWeight: FontWeight.bold,
                    ),
                    Switch(
                      value: brand == Brand.brandB,
                      activeThumbColor: brandBTheme.primary,
                      onChanged: (bool value) {
                        brandNotifier.value = value ? Brand.brandB : Brand.brandA;
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(DSSpacing.primary),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionTitle(title: 'Typography'),
              const DSSpacingBox.secondary(),
              const DSText.headline1('Headline 1'),
              const DSText.headline2('Headline 2'),
              const DSText.body1('Body 1 - Regular text for content'),
              const DSText.body2('Body 2 - Smaller text for details'),
              const DSText.caption('Caption - Very small text'),
              const DSSpacingBox.huge(),
              const _SectionTitle(title: 'Buttons'),
              const DSSpacingBox.secondary(),
              DSButton(
                label: 'Primary Action',
                icon: Icons.rocket_launch_outlined,
                onPressed: () {},
              ),
              const DSSpacingBox.secondary(),
              DSButton(
                label: 'Secondary Action',
                variant: DSButtonVariant.secondary,
                icon: Icons.info_outline,
                onPressed: () {},
              ),
              const DSSpacingBox.secondary(),
              Row(
                children: [
                  Expanded(
                    child: DSButton(
                      label: 'Small',
                      size: DSButtonSize.small,
                      onPressed: () {},
                    ),
                  ),
                  const DSSpacingBox.primary(),
                  const Expanded(
                    child: DSButton(
                      label: 'Loading',
                      isLoading: true,
                    ),
                  ),
                ],
              ),
              const DSSpacingBox.huge(),
              const _SectionTitle(title: 'Text Fields'),
              const DSSpacingBox.secondary(),
              DSTextField(
                label: 'Full Name',
                hintText: 'John Doe',
                prefixIcon: const Icon(Icons.person_outline),
              ),
              const DSSpacingBox.secondary(),
              DSTextField(
                label: 'Email Address',
                hintText: 'john@example.com',
                errorText: 'Invalid email format',
                prefixIcon: const Icon(Icons.email_outlined),
              ),
              const DSSpacingBox.secondary(),
              DSTextField(
                label: 'Password',
                hintText: '••••••••',
                isObscure: true,
                prefixIcon: const Icon(Icons.lock_outline),
              ),
              const DSSpacingBox.xHuge(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final dsTheme = context.dsTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DSText.caption(
          title.toUpperCase(),
          color: dsTheme.primary,
          fontWeight: FontWeight.w900,
        ),
        Container(
          height: 4,
          width: 40,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: dsTheme.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}
