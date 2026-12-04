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

    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildAvatar(
                  size: ScreenUtil().setSp(32),
                  iconSize: ScreenUtil().setSp(18),
                  imagePath: 'assets/images/virgo.png',
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            if (imageSource != null) PostImage(imageSource: imageSource),
            SizedBox(height: ScreenUtil().setHeight(6)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ActionButton(
                  Icons.thumb_up,
                  fbAccent,
                  (numOfLikes ?? 0).toString(),
                ),
                _ActionButton(Icons.comment, fbDarkPrimary, 'Comment'),
                _ActionButton(Icons.redo, fbDarkPrimary, 'Share'),
              ],
            ),
            Row(
              children: [
                _buildAvatar(
                  size: ScreenUtil().setSp(26),
                  iconSize: ScreenUtil().setSp(15),
                  imagePath: 'assets/images/virgo.png',
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    padding: EdgeInsets.only(left: ScreenUtil().setWidth(10)),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(10),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View all comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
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
