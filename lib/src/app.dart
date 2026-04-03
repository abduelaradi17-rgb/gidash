import 'package:flutter/material.dart';

import 'core/localization/app_localization.dart';
import 'core/routing/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'data/backend/backend_client.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/listing_repository.dart';
import 'data/services/backend_sync_service.dart';
import 'features/auth/presentation/auth_screen.dart';
import 'features/shell/presentation/main_shell_screen.dart';

class GidashScope extends InheritedNotifier<AuthRepository> {
  const GidashScope({
    super.key,
    required AuthRepository auth,
    required this.listings,
    required this.backendClient,
    required super.child,
  }) : super(notifier: auth);

  final ListingRepository listings;
  final BackendClient backendClient;

  static GidashScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<GidashScope>();
    assert(scope != null, 'GidashScope not found in context');
    return scope!;
  }

  AuthRepository get auth => notifier!;
}

class GidashApp extends StatefulWidget {
  const GidashApp({super.key});

  @override
  State<GidashApp> createState() => _GidashAppState();
}

class _GidashAppState extends State<GidashApp> {
  final _authRepository = AuthRepository();
  final _listingRepository = ListingRepository();
  late final BackendClient _backendClient = BackendClient(
    authRepository: _authRepository,
    listingRepository: _listingRepository,
  );

  @override
  void initState() {
    super.initState();
    _authRepository.attachBackend(_backendClient.backend);
    _listingRepository.attachBackend(
      backend: _backendClient.backend,
      currentUserIdProvider: () => _authRepository.currentUser?.id,
    );
    BackendSyncService(
      backend: _backendClient.backend,
      listingRepository: _listingRepository,
    ).hydrateInitialData();
    ).hydrateInitialData().catchError((error) {
      debugPrint('Initial backend sync failed: $error');
    });
  }

  @override
  Widget build(BuildContext context) {
    return GidashScope(
      auth: _authRepository,
      listings: _listingRepository,
      backendClient: _backendClient,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        onGenerateTitle: (context) => AppLocalization.of(context).appName,
        theme: AppTheme.light,
        routes: {
          AppRoutes.auth: (_) => const AuthScreen(),
          AppRoutes.home: (_) => const MainShellScreen(),
        },
        home: AnimatedBuilder(
          animation: _authRepository,
          builder: (context, _) {
            return _authRepository.isAuthenticated
                ? const MainShellScreen()
                : const AuthScreen();
          },
        ),
      ),
    );
  }
}
