import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/app_colors.dart';
import '../core/localization/app_localizations.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final List<Map<String, dynamic>> _todos = [
    {'title': 'Sabah aç karnına 1 bardak su iç', 'isDone': false},
    {'title': '15 dakika kardiyo yap', 'isDone': false},
    {'title': 'Şekerli içeceklerden uzak dur', 'isDone': false},
    {'title': 'Öğle yemeğinde sebze tüket', 'isDone': false},
    {'title': 'Günlük 2 litre su hedefine ulaş', 'isDone': false},
  ];

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          loc.translate('yapilacaklar').toUpperCase(), 
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, fontSize: 18.sp)
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(20.w),
        itemCount: _todos.length,
        separatorBuilder: (context, index) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: CheckboxListTile(
              title: Text(
                _todos[index]['title'],
                style: GoogleFonts.montserrat(
                  fontSize: 14.sp,
                  decoration: _todos[index]['isDone'] ? TextDecoration.lineThrough : null,
                  color: _todos[index]['isDone'] ? Colors.grey : AppColors.textPrimary,
                ),
              ),
              value: _todos[index]['isDone'],
              activeColor: Colors.black,
              checkColor: Colors.white,
              onChanged: (val) {
                setState(() {
                  _todos[index]['isDone'] = val;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
            ),
          );
        },
      ),
    );
  }
}
