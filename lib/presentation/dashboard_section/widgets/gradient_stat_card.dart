import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/core/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class GradientStatCard extends StatefulWidget {
  final String title;
  final int total;
  final int uaeCount;
  final int franceCount;
  final List<Color> gradient;

  const GradientStatCard({
    super.key,
    required this.title,
    required this.total,
    required this.uaeCount,
    required this.franceCount,
    required this.gradient,
  });

  @override
  State<GradientStatCard> createState() => _GradientStatCardState();
}

class _GradientStatCardState extends State<GradientStatCard>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late AnimationController _controller;
  late Animation<int> _totalAnim;
  late Animation<int> _uaeAnim;
  late Animation<int> _franceAnim;

  bool _hasAnimated = false;

  @override
  bool get wantKeepAlive => true; // 🔥 keeps widget alive during scroll

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _setupTweens();

    // Run animation only first time
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasAnimated) {
        _controller.forward();
        _hasAnimated = true;
      }
    });
  }

  void _setupTweens() {
    _totalAnim = IntTween(begin: 0, end: widget.total).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _uaeAnim = IntTween(begin: 0, end: widget.uaeCount).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _franceAnim = IntTween(begin: 0, end: widget.franceCount).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void didUpdateWidget(covariant GradientStatCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 🔥 Only animate when data actually changes (like refresh)
    if (oldWidget.total != widget.total ||
        oldWidget.uaeCount != widget.uaeCount ||
        oldWidget.franceCount != widget.franceCount) {
      _controller.reset();
      _setupTweens();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final _formatter = NumberFormat('#,##,###');
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: widget.gradient),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 25,
            spreadRadius: 1,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title.toUpperCase(),
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacing.heightB(5),
              Center(
                child: Text(
                  _totalAnim.value.withCommas,
                  style: TextStyle(
                    fontSize: 23.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Container(
                height: 1.5,
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    gradient: LinearGradient(colors: [
                      Colors.white.withOpacity(0.2),
                      Colors.white,
                      Colors.white.withOpacity(0.2),
                    ])),
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _countryCount('uae_flag', _uaeAnim.value),
                  Spacing.widthB(15.w),
                  _countryCount('france_flag', _franceAnim.value),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _countryCount(String image, int value) {
    return Row(
      children: [
        CircleAvatar(
          radius: 10.r,
          backgroundColor: Colors.white.withOpacity(0.9),
          backgroundImage: AssetImage('assets/images/$image.png'),
        ),
        SizedBox(width: 6.w),
        Text(
          value.withCommas,
          style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
