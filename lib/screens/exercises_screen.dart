import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/app_colors.dart';
import '../core/localization/app_localizations.dart';
import '../widgets/ad_banner.dart';
import 'full_body_exercises_screen.dart';

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    
    final List<Map<String, String>> exerciseCategories = [
      {'title': loc.translate('all_body'), 'image': 'assets/images/exercises/tumVucut.png'},
      {'title': loc.translate('abs'), 'image': 'assets/images/exercises/karinEgzersiz.png'},
      {'title': loc.translate('legs'), 'image': 'assets/images/exercises/bacakEgzersiz.png'},
      {'title': loc.translate('glutes'), 'image': 'assets/images/exercises/kalcaEgzersizi.png'},
      {'title': loc.translate('arms'), 'image': 'assets/images/exercises/kolEgzersiz.png'},
      {'title': loc.translate('chest'), 'image': 'assets/images/exercises/sirt.png'},
      {'title': loc.translate('back'), 'image': 'assets/images/exercises/BCO.1c9dd7b1-e9ca-43d4-82b2-9de7ab455556.png'},
      {'title': loc.translate('cardio'), 'image': 'assets/images/exercises/kardiyo.png'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          loc.translate('egzersizler'), 
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, fontSize: 18.sp)
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(20.w),
              itemCount: exerciseCategories.length,
              separatorBuilder: (context, index) => SizedBox(height: 20.h),
              itemBuilder: (context, index) {
                return _buildExerciseCategoryCard(context, exerciseCategories[index], index);
              },
            ),
          ),
          const AdBanner(),
        ],
      ),
    );
  }

  Widget _buildExerciseCategoryCard(BuildContext context, Map<String, String> category, int index) {
    final String imagePath = category['image']!;
    final bool isAsset = imagePath.startsWith('assets/');

    return GestureDetector(
      onTap: () {
        if (index == 0) { // All Body index
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FullBodyExercisesScreen()),
          );
        }
      },
      child: Container(
        height: 200.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          image: DecorationImage(
            image: isAsset 
                ? AssetImage(imagePath) as ImageProvider 
                : NetworkImage(imagePath),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20.r),
                    bottomRight: Radius.circular(20.r),
                  ),
                ),
                child: Text(
                  category['title']!,
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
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
