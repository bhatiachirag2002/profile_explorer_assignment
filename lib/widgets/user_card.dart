import 'package:flutter/material.dart';
import 'package:profile_explorer_app_assignment/utils/app_text_style.dart';

class UserCard extends StatelessWidget {
  const UserCard({
    super.key,
    required this.width,
    required this.name,
    required this.picture,
    required this.city,
    required this.like,
    required this.isLiked,
    required this.height,
    required this.onTap,
    required this.index,
  });

  final String name;
  final String picture;
  final String city;
  final double width;
  final double height;
  final bool isLiked;
  final String index;
  final Function() like;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    double w = width / 474;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20 * w),
      child: Stack(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Hero(
              tag: index,
              child: FadeInImage.assetNetwork(
                height: height,
                placeholder: 'assets/images/img.png',
                image: picture,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16 * w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: AppTextStyle.bold(fontSize: 18 * w)),
                      GestureDetector(
                        onTap: like,
                        child: Icon(
                          isLiked
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: isLiked ? Colors.red : Colors.white,
                          size: 24 * w,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(city, style: AppTextStyle.book(fontSize: 16 * w)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
