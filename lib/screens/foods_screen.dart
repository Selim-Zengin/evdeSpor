import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/app_colors.dart';
import '../models/food_model.dart';
import '../core/localization/app_localizations.dart';

class FoodsScreen extends StatelessWidget {
  const FoodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          loc.translate('yiyecekler').toUpperCase(), 
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, fontSize: 18.sp)
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(20.w),
        itemCount: mockFoods.length,
        separatorBuilder: (context, index) => SizedBox(height: 15.h),
        itemBuilder: (context, index) {
          final food = mockFoods[index];
          return Container(
            padding: EdgeInsets.all(15.w),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15.r),
                  child: Image.network(food.imageUrl, height: 150.h, width: double.infinity, fit: BoxFit.cover),
                ),
                SizedBox(height: 15.h),
                Text(food.title, style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, fontSize: 18.sp)),
                Text(food.subtitle, style: GoogleFonts.montserrat(color: AppColors.textSecondary, fontSize: 14.sp)),
                SizedBox(height: 10.h),
                Text(food.benefits, style: GoogleFonts.montserrat(fontSize: 13.sp)),
              ],
            ),
          );
        },
      ),
    );
  }
}
