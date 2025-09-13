import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// class OnboardingScreen extends StatelessWidget {
//   const OnboardingScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             CircularZinah(),
//             Column(
//               children: [
//                 // الجزء العلوي (زر التخطي ومؤشر التنقل)
//                 _buildTopSection(context),
//                 // المساحة الفارغة المرنة لدفع المحتوى للأسفل
//                 const Spacer(),
//                 // الأيقونة المركزية
//                 _buildCentralIcon(),
//                 const SizedBox(height: 40),
//                 // العنوان الرئيسي
//                 _buildMainTitle(),
//                 const SizedBox(height: 10),
//                 // الوصف التفصيلي
//                 _buildDescription(),
//                 const SizedBox(height: 60),
//                 // مؤشرات الصفحات وزر التنقل
//                 _buildBottomNavigation(context),
//                 const SizedBox(height: 40), // مسافة من الأسفل
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // سيتم تعريف الدوال المساعدة هنا
//   Widget _buildTopSection(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           TextButton(
//             onPressed: () {
//               // TODO: إضافة وظيفة تخطي
//             },
//             child: const Text(
//               'تخطي',
//               style: TextStyle(color: Colors.grey, fontSize: 16),
//             ),
//           ),
//           Row(
//             children: const [
//               Icon(Icons.arrow_back_ios, color: Colors.grey, size: 16),
//               // سهم لليمين
//               SizedBox(width: 5),
//               Text(
//                 'اسحب للتنقل',
//                 style: TextStyle(color: Colors.grey, fontSize: 16),
//               ),
//               SizedBox(width: 5),
//               Icon(
//                 Icons.arrow_forward_ios,
//                 color: Colors.grey,
//                 size: 16,
//               ), // سهم لليسار
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCentralIcon() {
//     return Container(
//       width: 150,
//       height: 150,
//       decoration: BoxDecoration(
//         color: const Color(0xFFE0E0F8), // لون بنفسجي فاتح للخلفية
//         borderRadius: BorderRadius.circular(30),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 3,
//             blurRadius: 7,
//             offset: const Offset(0, 3), // تغيير موضع الظل
//           ),
//         ],
//       ),
//       child: const Icon(
//         Icons.upload_file_rounded,
//         size: 80,
//         color: Color(0xFF673AB7), // لون بنفسجي داكن للأيقونة
//       ),
//     );
//   }

//   Widget _buildMainTitle() {
//     return const Text(
//       'ارفع مستنداتك بأربع خطوات',
//       textAlign: TextAlign.center,
//       style: TextStyle(
//         fontSize: 28,
//         fontWeight: FontWeight.bold,
//         color: Color(0xFF333333), // رمادي داكن
//       ),
//     );
//   }

//   Widget _buildDescription() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 40.0),
//       child: const Text(
//         'بوليصة الشحن، الفاتورة التجارية، الباكنج ليست، شهادة سابر',
//         textAlign: TextAlign.center,
//         style: TextStyle(
//           fontSize: 16,
//           color: Color(0xFF666666), // رمادي أفتح
//         ),
//       ),
//     );
//   }

//   Widget _buildBottomNavigation(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               _buildPageIndicator(false), // نقطة غير نشطة
//               const SizedBox(width: 8),
//               _buildPageIndicator(true), // نقطة نشطة (الصفحة الحالية)
//               const SizedBox(width: 8),
//               _buildPageIndicator(false), // نقطة غير نشطة
//             ],
//           ),
//           FloatingActionButton(
//             onPressed: () {
//               // TODO: إضافة وظيفة التنقل للصفحة التالية
//             },
//             backgroundColor: const Color(0xFF673AB7), // لون بنفسجي داكن
//             child: const Icon(
//               Icons.arrow_back_ios,
//               color: Colors.white,
//             ), // سهم لليسار
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPageIndicator(bool isActive) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 150),
//       margin: const EdgeInsets.symmetric(horizontal: 4.0),
//       height: 8.0,
//       width: isActive ? 24.0 : 8.0,
//       decoration: BoxDecoration(
//         color: isActive
//             ? const Color(0xFF673AB7)
//             : Colors.grey.withOpacity(0.5),
//         borderRadius: const BorderRadius.all(Radius.circular(12)),
//       ),
//     );
//   }
// }

// class CircularZinah extends StatelessWidget {
//   const CircularZinah({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         // عناصر الخلفية الزخرفية (الدوائر)
//         Positioned(
//           top: -50,
//           right: -50,
//           child: Container(
//             width: 150,
//             height: 150,
//             decoration: BoxDecoration(
//               color: Colors.orange.withOpacity(0.1), // لون برتقالي فاتح
//               shape: BoxShape.circle,
//             ),
//           ),
//         ),
//         Positioned(
//           bottom: -70,
//           left: -70,
//           child: Container(
//             width: 200,
//             height: 200,
//             decoration: BoxDecoration(
//               color: Colors.blue.withOpacity(0.1), // لون أزرق فاتح
//               shape: BoxShape.circle,
//             ),
//           ),
//         ),
//         Positioned(
//           top: 150,
//           left: -30,
//           child: Container(
//             width: 100,
//             height: 100,
//             decoration: BoxDecoration(
//               color: Colors.green.withOpacity(0.1), // لون أخضر فاتح
//               shape: BoxShape.circle,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            CircularZinah(),
            Column(
              children: [
                // الجزء العلوي (زر التخطي )
                _buildTopSection(context), const SizedBox(height: 30),
                _buildCenterSection(),
                const SizedBox(height: 50),
                // المساحة الفارغة المرنة لدفع المحتوى للأسفل

                // الأيقونة المركزية
                _buildCentralIcon(),
                const SizedBox(height: 50),
                // العنوان الرئيسي
                _buildMainTitle(),
                const SizedBox(height: 10),
                // الوصف التفصيلي
                _buildDescription(),
                const SizedBox(height: 60),
                // مؤشرات الصفحات وزر التنقل
                _buildBottomNavigation(context),
                const SizedBox(height: 40), // مسافة من الأسفل
              ],
            ),
          ],
        ),
      ),
    );
  }

  // تم تعديل هذه الدالة لجعل نص "اسحب للتنقل" في المنتصف
  Widget _buildTopSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // زر التخطي على اليسار
          TextButton(
            onPressed: () {
              // TODO: إضافة وظيفة تخطي
            },
            child: const Text(
              'تخطي',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ),
          // نص "اسحب للتنقل" مع الأسهم في المنتصف

          // مساحة فارغة على اليمين للحفاظ على التوازن
          const SizedBox(width: 60), // نفس عرض زر التخطي تقريباً
        ],
      ),
    );
  }

  Widget _buildCenterSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.arrow_back_ios, color: Colors.grey, size: 16),
          SizedBox(width: 5),
          Text(
            'اسحب للتنقل',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          SizedBox(width: 5),
          Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
        ],
      ),
    );
  }

  Widget _buildCentralIcon() {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0F8), // لون بنفسجي فاتح للخلفية
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 3,
            blurRadius: 7,
            offset: const Offset(0, 3), // تغيير موضع الظل
          ),
        ],
      ),
      child: Center(
        child: SvgPicture.asset(
          'assets/icons/upload.svg',
          width: 80,
          height: 80,
          color: const Color.fromARGB(255, 73, 81, 152),
        ),
      ),
    );
  }

  Widget _buildMainTitle() {
    return const Text(
      'ارفع مستنداتك بأربع خطوات',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333), // رمادي داكن
      ),
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: const Text(
        'بوليصة الشحن، الفاتورة التجارية، الباكنج ليست، شهادة سابر',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: Color(0xFF666666), // رمادي أفتح
        ),
      ),
    );
  }

  // تم تعديل هذه الدالة لجعل مؤشرات الصفحات وزر التنقل في المنتصف
  Widget _buildBottomNavigation(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                onPressed: () {
                  // TODO: إضافة وظيفة التنقل للصفحة التالية
                },
                backgroundColor: const Color.fromARGB(
                  255,
                  73,
                  81,
                  152,
                ), // لون بنفسجي داكن
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    50.0,
                  ), // جعل الحواف دائرية بالكامل
                  side: const BorderSide(
                    color: Color.fromARGB(255, 73, 81, 152), // لون الحدود
                    width: 2.0, // سُمك الحدود
                  ),
                ),
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                ), // سهم لليسار
              ),
            ],
          ),
          // مؤشرات الصفحات في المنتصف
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPageIndicator(false), // نقطة غير نشطة
              const SizedBox(width: 8),
              _buildPageIndicator(false), // نقطة نشطة (الصفحة الحالية)
              const SizedBox(width: 8),
              _buildPageIndicator(true), // نقطة غير نشطة
            ],
          ),

          // const SizedBox(height: 20), // مسافة بين المؤشرات والزر
          // زر التنقل في اليمين
        ],
      ),
    );
  }

  Widget _buildPageIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      height: 8.0,
      width: isActive ? 24.0 : 8.0,
      decoration: BoxDecoration(
        color: isActive
            ? const Color.fromARGB(255, 73, 81, 152)
            : Colors.grey.withOpacity(0.5),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
  }
}

class CircularZinah extends StatelessWidget {
  const CircularZinah({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // عناصر الخلفية الزخرفية (الدوائر)
        Positioned(
          top: -50,
          right: -50,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1), // لون برتقالي فاتح
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          bottom: -70,
          left: -70,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1), // لون أزرق فاتح
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          top: 150,
          left: -30,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1), // لون أخضر فاتح
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
