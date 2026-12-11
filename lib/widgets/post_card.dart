import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:azures_mobprog/constants.dart';
import 'package:azures_mobprog/widgets/custom_text.dart';
import 'package:azures_mobprog/widgets/post_image.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final String? imageSource;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.imageSource,
  });

  Widget _buildAvatar({
    required double size,
    required double iconSize,
    String? imagePath,
  }) {
    final fallbackIcon = Icon(
      Icons.person,
      size: iconSize,
      color: fbDarkPrimary,
    );

    if (imagePath == null || imagePath.isEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundColor: fbLightPrimary,
        child: fallbackIcon,
      );
    }

    return ClipOval(
      child: Image.asset(
        imagePath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallbackIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageSource = this.imageSource;

    return Container(
      margin: EdgeInsets.only(bottom: ScreenUtil().setHeight(8)),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil().setWidth(16),
              vertical: ScreenUtil().setHeight(12),
            ),
            child: Row(
              children: [
                _buildAvatar(
                  size: ScreenUtil().setSp(42),
                  iconSize: ScreenUtil().setSp(22),
                  imagePath: 'assets/images/virgo.png',
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(16),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: ScreenUtil().setHeight(2)),
                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(4)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.more_horiz,
                  color: Colors.grey,
                  size: ScreenUtil().setSp(20),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil().setWidth(16),
              vertical: ScreenUtil().setHeight(8),
            ),
            child: CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(14),
              color: Colors.black,
            ),
          ),
          if (imageSource != null)
            PostImage(
              imageSource: imageSource,
              height: ScreenUtil().setHeight(330),
            ),
          Container(
            height: ScreenUtil().setHeight(48),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  Icons.thumb_up,
                  fbAccent,
                  (numOfLikes ?? 0).toString(),
                ),
                _ActionButton(Icons.comment, fbDarkPrimary, 'Comment'),
                _ActionButton(Icons.share, fbDarkPrimary, 'Share'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;

  const _ActionButton(this.icon, this.iconColor, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: ScreenUtil().setSp(18)),
        SizedBox(width: ScreenUtil().setWidth(5)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(12),
          color: fbDarkPrimary,
        ),
      ],
    );
  }
}
