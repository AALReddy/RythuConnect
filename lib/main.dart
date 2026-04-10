import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rythu_connect/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:rythu_connect/screens/onboarding_screen.dart';
import 'package:rythu_connect/screens/create_listing_screen.dart';
import 'package:rythu_connect/screens/storage_locator_screen.dart';
import 'package:rythu_connect/screens/auth_screen.dart';
import 'package:rythu_connect/screens/login_screen.dart';
import 'package:rythu_connect/screens/signup_screen.dart';
import 'package:rythu_connect/screens/home_shell.dart';
import 'package:rythu_connect/screens/public_schemes_screen.dart';
import 'package:rythu_connect/screens/public_alerts_screen.dart';

void main() {
  runApp(const ProviderScope(child: RythuApp()));
}

final localeProvider = StateProvider<Locale?>((ref) {
  return null; // Use system locale by default
});

class RythuApp extends ConsumerWidget {
  const RythuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLocale = ref.watch(localeProvider);

    final router = GoRouter(
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          name: 'auth',
          builder: (context, state) => const AuthScreen(),
        ),
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => const HomeShell(),
        ),
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/signup',
          name: 'signup',
          builder: (context, state) => const SignupScreen(),
        ),
        GoRoute(
          path: '/public-schemes',
          name: 'public-schemes',
          builder: (context, state) => const PublicSchemesScreen(),
        ),
        GoRoute(
          path: '/public-alerts',
          name: 'public-alerts',
          builder: (context, state) => const PublicAlertsScreen(),
        ),
        GoRoute(
          path: '/onboarding',
          name: 'onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/create-listing',
          name: 'create-listing',
          builder: (context, state) => const CreateListingScreen(),
        ),
        GoRoute(
          path: '/storage',
          name: 'storage',
          builder: (context, state) => const StorageLocatorScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Rythu Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      routerConfig: router,
      locale: selectedLocale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final isTelugu = Localizations.localeOf(context).languageCode == 'te';
    return Scaffold(
      appBar: AppBar(title: Text(t.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              t.homeGreeting,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: <Widget>[
                ElevatedButton.icon(
                  onPressed: () => context.push('/create-listing'),
                  icon: const Icon(Icons.storefront),
                  label: Text(t.listings),
                ),
                ElevatedButton.icon(
                  onPressed: () => context.push('/storage'),
                  icon: const Icon(Icons.warehouse),
                  label: Text(t.storage),
                ),
                ElevatedButton.icon(
                  onPressed: () => context.push('/onboarding'),
                  icon: const Icon(Icons.campaign),
                  label: Text(t.schemes),
                ),
              ],
            ),
            const Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(localeProvider.notifier).state =
                      isTelugu ? const Locale('en') : const Locale('te');
                },
                icon: const Icon(Icons.language),
                label: Text(t.languageToggle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
