import 'package:flutter/material.dart';

class HeadContainer extends StatelessWidget {
  const HeadContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min, // مهم هنا بدل max
        children: [
          Stack(
            alignment: Alignment.center, // لمحاذاة العناصر في المنتصف
            children: [
              // الدائرة الحمراء (الطبقة السفلية)

              // مربع الشعار (الطبقة العلوية)
              Container(
                width: 120,
                height: 120,
                margin: const EdgeInsets.only(top: 70),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 80,
                    height: 80,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20), // بدل Spacer كبير
          GradientText(
            'فوري',
            style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            gradient: const LinearGradient(
              colors: [Color(0xFF726f92), Color(0xFFf39868)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'الأسرع لتخليص شحنتك',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.normal,
              fontSize: 24,
            ),
          ),
        ],
      ),
    );
  }
}

class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    super.key,
    required this.gradient,
    this.style,
  });

  final String text;
  final TextStyle? style;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      // The `gradient` is applied here.
      shaderCallback: (bounds) {
        return gradient.createShader(
          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
        );
      },
      child: Text(
        text,
        style:
            style?.copyWith(color: Colors.white) ??
            const TextStyle(color: Colors.white),
      ),
    );
  }
}
