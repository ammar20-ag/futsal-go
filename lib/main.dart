import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'theme.dart';

import 'providers/auth_provider.dart';
import 'providers/booking_provider.dart';

import 'services/notification_service.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/dashboard_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions
            .currentPlatform,
  );

  // FCM
  await NotificationService.initialize();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness:
          Brightness.light,
    ),
  );

  runApp(
    MultiProvider(
      providers: [

        ChangeNotifierProvider(
          create: (_) =>
              BookingProvider()
                ..loadBookings(),
        ),

        ChangeNotifierProvider(
          create: (_) =>
              AuthProvider(),
        ),
      ],

      child: const FutsalGoApp(),
    ),
  );
}

class FutsalGoApp
    extends StatelessWidget {

  const FutsalGoApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return MaterialApp(
      title: 'FutsalGo',
      theme: appTheme(),
      debugShowCheckedModeBanner:
          false,

      home: Consumer<AuthProvider>(
  builder: (context, auth, child) {

          if (auth.user != null) {
      return const MainNavigator();
    }

          return const LoginScreen();
  },
),
    );
  }
}

class MainNavigator
    extends StatefulWidget {

  const MainNavigator({
    super.key,
  });

  @override
  State<MainNavigator>
      createState() =>
          _MainNavigatorState();
}

class _MainNavigatorState
    extends State<MainNavigator> {

  int _currentIndex = 0;

  final List<Widget> _screens =
      const [
    HomeScreen(),
    SearchScreen(),
    DashboardScreen(),
  ];

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          AppColors.dark,

      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      bottomNavigationBar:
          _buildNavBar(),
    );
  }

  Widget _buildNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        border: Border(
          top: BorderSide(
            color:
                AppColors.surface,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.3),
            blurRadius: 20,
            offset:
                const Offset(0, -5),
          ),
        ],
      ),

      child: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),

          child: Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceAround,

            children: [

              _navItem(
                0,
                Icons.home_rounded,
                Icons.home_outlined,
                'Beranda',
              ),

              _navItem(
                1,
                Icons.search_rounded,
                Icons.search_outlined,
                'Cari',
              ),

              _navItem(
                2,
                Icons.dashboard_rounded,
                Icons.dashboard_outlined,
                'Dashboard',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    int index,
    IconData activeIcon,
    IconData inactiveIcon,
    String label,
  ) {

    final isActive =
        _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },

      child: AnimatedContainer(
        duration:
            const Duration(
          milliseconds: 200,
        ),

        padding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary
                  .withOpacity(0.15)
              : Colors.transparent,

          borderRadius:
              BorderRadius.circular(
            14,
          ),
        ),

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [

            Icon(
              isActive
                  ? activeIcon
                  : inactiveIcon,
              color: isActive
                  ? AppColors.primary
                  : AppColors
                      .textSecondary,
              size: 24,
            ),

            const SizedBox(
              height: 4,
            ),

            Text(
              label,
              style:
                  GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: isActive
                    ? FontWeight.w700
                    : FontWeight.w500,
                color: isActive
                    ? AppColors.primary
                    : AppColors
                        .textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}