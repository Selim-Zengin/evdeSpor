import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/app_colors.dart';
import '../core/localization/app_localizations.dart';

class ProgramInfoScreen extends StatelessWidget {
  const ProgramInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          loc.translate('program').toUpperCase(), 
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, fontSize: 18.sp)
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              'Bugünkü Hedefin',
              'Günde 500 kalori yak ve 2 litre su tüket. Akşam 8\'den sonra yemek yememeye çalış.',
              Icons.track_changes,
            ),
            SizedBox(height: 20.h),
            Text(
              'Haftalık Plan',
              style: GoogleFonts.montserrat(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10.h),
            _buildDayRow('Pazartesi', 'Tüm Vücut HIIT'),
            _buildDayRow('Salı', 'Yürüyüş (30 dk)'),
            _buildDayRow('Çarşamba', 'Karın Bölgesi'),
            _buildDayRow('Perşembe', 'Dinlenme'),
            _buildDayRow('Cuma', 'Kol ve Sırt'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String desc, IconData icon) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 40.sp),
          SizedBox(width: 20.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.montserrat(color: Colors.white, fontWeight: FontWeight.bold)),
                SizedBox(height: 5.h),
                Text(desc, style: GoogleFonts.montserrat(color: Colors.white70, fontSize: 12.sp)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayRow(String day, String plan) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day, style: GoogleFonts.montserrat(fontWeight: FontWeight.w500)),
          Text(plan, style: GoogleFonts.montserrat(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
