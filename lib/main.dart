import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Shared/theme/theme.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';
import 'package:chamsou/Pages/bottom_navigation/bottom_navigation_page.dart';
import 'package:chamsou/Pages/agency_shell/agency_shell.dart';
import 'package:chamsou/Features/auth/presentation/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final authState = ref.watch(authStateProvider);
    final roleAsync = ref.watch(userRoleProvider);

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Chamsou Immo',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          home: authState.when(
            loading: () => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
            error: (err, _) => const LoginScreen(),
            data: (state) {
              if (state.session == null) return const LoginScreen();
              return roleAsync.when(
                loading: () => const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                ),
                error: (err, _) => const LoginScreen(),
                data: (role) => role == UserRole.agency
                    ? const AgencyShell()
                    : const MainShell(),
              );
            },
          ),
        );
      },
    );
  }
}
