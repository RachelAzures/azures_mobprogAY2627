import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:azures_mobprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          if (avatarImage == null)
            CircleAvatar(
              radius: ScreenUtil().setSp(18),
              backgroundColor: Colors.grey.shade300,
              child: Icon(
                Icons.person,
                size: ScreenUtil().setSp(18),
                color: Colors.grey.shade700,
              ),
            )
          else
            CircleAvatar(
              radius: ScreenUtil().setSp(18),
              backgroundImage: AssetImage(avatarImage!),
            ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ), // CustomText
              CustomText(
                text: 'Post: $post',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ), // CustomText
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ), // CustomText
            ],
          ), // Column
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ), // Row
    ); // Container
  }
}
