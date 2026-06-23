// lib/main.dart
import 'package:flutter/material.dart';
import 'login.dart';
import 'constant/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlue,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // 1. TOP LOGO & BRAND SECTION (Fixed Errors & Spacing)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    padding: const EdgeInsets.all(4.0),

                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),

                    // FIXED: 20 se 29 kiya taaki image ekdum perfect gol kategi
                    child: Image.asset(
                      'assets/laundarylogo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ), // Kafi behtar spacing logo aur text ke beech
                  // FIXED: Single text widget with \n column ke andar crash kar raha tha, ab ekdum clean hai
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'On',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w400,

                          height: 1.0,
                        ),
                      ),

                      const SizedBox(
                        height: 1,
                      ), // Dono lines ke beech ka gap ekdum zero/perfect control
                      Text(
                        'Demand',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w400,
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Spacer(flex: 1),

            // 2. MAIN HEADER TEXT (FIXED: Ab perfect Left Shift ho jayega bina errors ke)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 60.0,
              ), // Logo ke barabar align kiya
              child: Align(
                alignment:
                    Alignment.centerLeft, // Text block ko left khiskayega
                child: Text(
                  'Laundry for\nEveryone',
                  textAlign: TextAlign.left, // Lines left se shuru hongi
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 45,
                    // FIXED: Font family ko environment variable se le raha hai
                    fontWeight: FontWeight.w700,
                    height: 1.0,
                  ),
                ),
              ),
            ),

            const Spacer(flex: 1),

            // 3. ILLUSTRATION SECTION (Rocket & Clouds) - No Errors
            // 3. ILLUSTRATION SECTION (Saly-1 Image in Expanded Area)
            // 3. ILLUSTRATION SECTION (Perfect Big Size & No Cutting)
            Expanded(
              flex: 12, // Layout ko safe rakhne ke liye flex tameez se 12 rakha
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: Transform.scale(
                  scale:
                      1.6, // === IS NUMBER KO 1.6 SE 1.8 TAK BADHAO JITNA BADA CHAHIYE! ===
                  child: Image.asset(
                    'assets/Saly-1.png',
                    fit: BoxFit.contain, // Isse dono clouds kabhi nahi katenge
                    alignment: Alignment.center, // Bilkul center mein rahegi
                  ),
                ),
              ),
            ),

            const Spacer(flex: 1),

            // capsule button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 35.0,
                vertical: 30.0,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AuthScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Get started',
                    style: TextStyle(
                      color: AppColors.primaryBlue,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
