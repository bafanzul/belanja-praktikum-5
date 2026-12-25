import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_theme.dart';
import 'models/item.dart';
import 'pages/home_page.dart';
import 'pages/item_page.dart';

void main() {
  GoRouter.optionURLReflectsImperativeAPIs = true;
  runApp(BelanjaApp(router: createRouter()));
}

GoRouter createRouter({String? initialLocation}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => HomePage(
          onOpenItem: (item) => context.push('/detail/${item.id}', extra: item),
        ),
        routes: [
          GoRoute(
            path: 'detail/:id',
            pageBuilder: (context, state) {
              final id = state.pathParameters['id'];
              final extra = state.extra;
              final item = extra is Item && extra.id == id
                  ? extra
                  : catalog.where((item) => item.id == id).firstOrNull;

              if (item == null) {
                return MaterialPage<void>(
                  key: state.pageKey,
                  child: const MissingPage(message: 'Produk tidak ditemukan.'),
                );
              }

              final reduceMotion = MediaQuery.disableAnimationsOf(context);
              return CustomTransitionPage<void>(
                key: state.pageKey,
                child: HeroMode(
                  enabled: !reduceMotion,
                  child: ProductDetail(item: item),
                ),
                transitionDuration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 420),
                reverseTransitionDuration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 320),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      return FadeTransition(
                        opacity: animation.drive(
                          CurveTween(curve: Curves.easeOut),
                        ),
                        child: child,
                      );
                    },
              );
            },
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        const MissingPage(message: 'Halaman tidak ditemukan.'),
  );
}

class BelanjaApp extends StatelessWidget {
  const BelanjaApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Belanja',
      theme: appTheme,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}

class MissingPage extends StatelessWidget {
  const MissingPage({super.key, required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Belanja')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 40),
            const SizedBox(height: 12),
            Text(message),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Buka katalog'),
            ),
          ],
        ),
      ),
    );
  }
}
