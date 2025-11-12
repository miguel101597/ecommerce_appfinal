import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';


const Color cozyBurntOrange = Color(0xFFD84315);
const Color cozyAmber = Color(0xFFFFC107);
const Color cozyCoffee = Color(0xFF4E342E);
const Color cozyCream = Color(0xFFFFF8E1);
const Color kRichBlack = Color(0xFF1D1F24);
const Color kBrown = Color(0xFFB88746);


void main() async {

  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
  final cartProvider = CartProvider();

  cartProvider.initializeAuthListener();

  runApp(
    ChangeNotifierProvider.value(
      value: cartProvider,
      child: const MyApp(),
    ),
  );

  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cozy Glow - Lighting & Lamp Shop',
      theme: ThemeData(
        // 1. Color Scheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: cozyBurntOrange,
          brightness: Brightness.light,
          primary: cozyBurntOrange,
          onPrimary: Colors.white,
          secondary: cozyAmber,
          background: cozyCream,
          surface: Colors.white,
          onSurface: cozyCoffee,
          onBackground: cozyCoffee,
        ),
        useMaterial3: true,

        scaffoldBackgroundColor: cozyCream,


        textTheme: TextTheme(
          // Use Montserrat for display (large headings/titles)
          displayLarge: GoogleFonts.montserrat(color: cozyCoffee, fontWeight: FontWeight.bold),
          displayMedium: GoogleFonts.montserrat(color: cozyCoffee, fontWeight: FontWeight.bold),
          displaySmall: GoogleFonts.montserrat(color: cozyCoffee, fontWeight: FontWeight.bold),
          headlineLarge: GoogleFonts.montserrat(color: cozyCoffee, fontWeight: FontWeight.bold),
          headlineMedium: GoogleFonts.montserrat(color: cozyCoffee),
          headlineSmall: GoogleFonts.montserrat(color: cozyCoffee),


          titleLarge: GoogleFonts.lato(color: cozyCoffee),
          titleMedium: GoogleFonts.lato(color: cozyCoffee),
          titleSmall: GoogleFonts.lato(color: cozyCoffee),
          bodyLarge: GoogleFonts.lato(color: cozyCoffee),
          bodyMedium: GoogleFonts.lato(color: cozyCoffee),
          bodySmall: GoogleFonts.lato(color: cozyCoffee),
          labelLarge: GoogleFonts.lato(color: cozyCoffee),
          labelMedium: GoogleFonts.lato(color: cozyCoffee),
          labelSmall: GoogleFonts.lato(color: cozyCoffee),
        ),



        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: cozyBurntOrange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            shadowColor: cozyCoffee.withOpacity(0.5),
            elevation: 4,
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: cozyCoffee.withOpacity(0.5)),
          ),
          labelStyle: TextStyle(color: cozyCoffee.withOpacity(0.8)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: cozyAmber, width: 2.0),
          ),
        ),

        cardTheme: CardTheme.of(context).copyWith(
          elevation: 3,
          color: Colors.white,
          shadowColor: cozyCoffee.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
        ),

        appBarTheme: AppBarTheme(
          backgroundColor: cozyBurntOrange,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.montserrat(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        chipTheme: ChipThemeData(
          backgroundColor: cozyCream,
          selectedColor: cozyAmber.withOpacity(0.7),
          labelStyle: TextStyle(color: cozyCoffee),
          secondaryLabelStyle: TextStyle(color: cozyCoffee),
        ),

        radioTheme: RadioThemeData(
          fillColor: MaterialStateProperty.resolveWith(
                (states) {
              if (states.contains(MaterialState.selected)) {
                return cozyCoffee;
              }
              return cozyCoffee.withOpacity(0.6); 
            },
          ),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.resolveWith(
                (states) {
              if (states.contains(MaterialState.selected)) {
                return cozyCoffee;
              }
              return null;
            },
          ),
        ),

      ),

      home: const AuthWrapper(),
    );
  }
}