import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FeaturesRow extends StatelessWidget {
  const FeaturesRow({super.key});

  Widget _buildFeatureCard(Widget iconWidget, String text) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(width: 5),
            iconWidget,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildFeatureCard(
          const Icon(
            Icons.check_circle_outline,
            color: Colors.orangeAccent,
            size: 20,
          ),
          'موثوق',
        ),
        const SizedBox(width: 20),
        _buildFeatureCard(
          const Icon(
            Icons.shield_outlined,
            color: Colors.orangeAccent,
            size: 20,
          ),
          'آمن',
        ),
        const SizedBox(width: 20),
        _buildFeatureCard(
          SvgPicture.asset(
            'assets/icons/bolt.svg',
            width: 20,
            height: 20,
            color: Colors.orangeAccent,
          ),
          'سريع',
        ),
      ],
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class FeaturesRow extends StatelessWidget {
//   final List<FeatureItem> features; // قائمة العناصر التي ستظهر

//   const FeaturesRow({super.key, required this.features});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: features.map((feature) {
//         return _buildFeatureCard(
//           iconWidget: feature.iconWidget,
//           text: feature.text,
//         );
//       }).toList(),
//     );
//   }

//   Widget _buildFeatureCard({required Widget iconWidget, required String text}) {
//     return Card(
//       color: Colors.white,
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               text,
//               style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.grey,
//                 fontFamily: 'Cairo',
//               ),
//             ),
//             const SizedBox(width: 5),
//             iconWidget,
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// كلاس يمثل عنصر واحد (يمكن أن يكون أي Widget)
// class FeatureItem {
//   final Widget iconWidget;
//   final String text;

//   FeatureItem({required this.iconWidget, required this.text});
// }
