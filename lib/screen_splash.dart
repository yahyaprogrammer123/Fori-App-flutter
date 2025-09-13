import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:test/head_container.dart';
import 'package:test/onboarding.dart';
import 'package:test/start_button.dart';

import 'feature_row.dart';

class ScreenSplash extends StatelessWidget {
  const ScreenSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // عناصر الخلفية الزخرفية (الدوائر)
            Positioned(
              top: 50,
              right: 50,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Color.fromARGB(
                    209,
                    216,
                    154,
                    138,
                  ).withOpacity(0.1), // لون برتقالي فاتح
                  shape: BoxShape.circle,
                ),
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                HeadContainer(),
                const SizedBox(height: 20),
                Row(
                  // mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [FeaturesRow()],
                ),
                const SizedBox(height: 30),
                StartButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 80),
                Text(
                  'منصة متكاملة للخدمات الجمركية واللوجستية',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Widget _buildFeatureCard(IconData icon, String text) {
//   return Card(
//     color: Colors.white,
//     elevation: 2,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//     child: Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       child: Row(
//         children: [
//           Text(
//             text,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey,
//             ),
//           ),
//           const SizedBox(width: 5),

//           Icon(icon, color: Colors.orangeAccent),
//         ],
//       ),
//     ),
//   );
// }
