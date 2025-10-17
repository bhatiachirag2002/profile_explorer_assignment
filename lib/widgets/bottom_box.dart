import 'package:flutter/material.dart';
import 'package:profile_explorer_app_assignment/provider/provider.dart';
import 'package:profile_explorer_app_assignment/utils/app_text_style.dart';

class BottomBox extends StatefulWidget {
  const BottomBox({
    super.key,
    required this.vm,
    required this.like,
    required this.isLiked,
    required this.name,
    required this.age,
    required this.city,
    required this.country,
  });

  final AppProvider vm;
  final Function() like;
  final bool isLiked;
  final String name;
  final int age;
  final String city;
  final String country;

  @override
  State<BottomBox> createState() => _BottomBoxState();
}

class _BottomBoxState extends State<BottomBox> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;
    double status = MediaQuery.of(context).padding.top;
    double bottom = MediaQuery.of(context).padding.bottom;
    double h = status + bottom * height / 976;
    double w = width / 474;
    return SizedBox(
      height: 170 + h,
      child: Stack(
        children: [
          Image.asset(
            'assets/images/Subtract.png',
            width: width,
            fit: BoxFit.fitWidth,
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              height: 4 + h,
              width: 56.5 * w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: Colors.white24,
              width: width,
              height: 100 + h,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 16 * w,
                  bottom: 16 + h,
                  top: 25 + h,
                ),
                child: Text(
                  '${widget.name}, ${widget.age}',
                  style: AppTextStyle.bold(
                    fontSize: 22 * w,
                    color: Colors.black,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: 16 * w,
                  top: 16 + h,
                  right: 16 * w,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Location',
                          style: AppTextStyle.medium(fontSize: 16 * w),
                        ),
                        Text(
                          '${widget.city}, ${widget.country}',
                          style: AppTextStyle.book(
                            fontSize: 14 * w,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: widget.like,
                      child: Icon(
                        widget.isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: widget.isLiked ? Colors.red : Colors.black,
                        size: 24 * w,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
