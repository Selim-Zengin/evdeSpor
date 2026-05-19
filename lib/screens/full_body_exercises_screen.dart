import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/app_colors.dart';
import '../core/localization/app_localizations.dart';
import '../widgets/ad_banner.dart';

class FullBodyExercisesScreen extends StatelessWidget {
  const FullBodyExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    
    // Names kept in English as requested
    // Updated first item to Bear Crawl with asset image
    final List<Map<String, String>> exercises = [
      {'title': 'Bear Crawl', 'image': 'assets/images/exercises/bearcrawl.png'},
      {'title': 'Sprawl', 'image': 'https://picsum.photos/seed/sprawl/800/400'},
      {'title': 'Thruster', 'image': 'https://picsum.photos/seed/thruster/800/400'},
      {'title': 'Walkout', 'image': 'https://picsum.photos/seed/walkout/800/400'},
      {'title': 'Star Jump', 'image': 'https://picsum.photos/seed/star/800/400'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          loc.translate('all_body'), 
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
              itemCount: exercises.length,
              separatorBuilder: (context, index) => SizedBox(height: 20.h),
              itemBuilder: (context, index) {
                return _buildExerciseItemCard(context, exercises[index]);
              },
            ),
          ),
          const AdBanner(),
        ],
      ),
    );
  }

  Widget _buildExerciseItemCard(BuildContext context, Map<String, String> exercise) {
    final String imagePath = exercise['image']!;
    final bool isAsset = imagePath.startsWith('assets/');

    return Container(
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
                exercise['title']!,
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
    );
  }
}
