import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:azures_mobprog/constants.dart';
import 'package:azures_mobprog/screens/detail_screen.dart';

class CustomInfo extends StatefulWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String? imageUrl;

  @override
  State<CustomInfo> createState() => _CustomInfoState();
}

class _CustomInfoState extends State<CustomInfo> {
  late int _numOfLikes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _numOfLikes += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: widget.atProfiles
            ? null
            : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: widget.name,
                      postContent: widget.post,
                      date: widget.date,
                      numLikes: _numOfLikes,
                      imageUrl: widget.imageUrl,
                      profileImageUrl: widget.avatarImage,
                    ),
                  ),
                );
              },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(18),
                  backgroundColor: fbLightPrimary,
                  backgroundImage: widget.avatarImage == null
                      ? null
                      : AssetImage(widget.avatarImage!),
                  child: widget.avatarImage == null
                      ? Icon(
                          Icons.person,
                          size: ScreenUtil().setSp(18),
                          color: fbDarkPrimary,
                        )
                      : null,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name,
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(20),
                          color: Colors.black,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (widget.date.isNotEmpty)
                        Row(
                          children: [
                            Text(
                              widget.date,
                              style: TextStyle(
                                fontSize: ScreenUtil().setSp(13),
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(14),
                            ),
                          ],
                        ),
                      if (widget.post.isNotEmpty)
                        Text(
                          widget.post,
                          style: TextStyle(
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.black,
                          ),
                        ),
                      if (widget.description.isNotEmpty)
                        Text(
                          widget.description,
                          style: TextStyle(
                            fontSize: ScreenUtil().setSp(12),
                            color: fbDarkPrimary,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            if (widget.imageUrl != null) ...[
              SizedBox(height: ScreenUtil().setHeight(10)),
              ClipRRect(
                borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
                child: Image.asset(
                  widget.imageUrl!,
                  width: double.infinity,
                  height: ScreenUtil().setHeight(200),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: ScreenUtil().setHeight(200),
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image),
                  ),
                ),
              ),
            ],
            SizedBox(height: ScreenUtil().setHeight(10)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: _toggleLike,
                  style: _isLiked
                      ? ButtonStyle(
                          side: WidgetStatePropertyAll(
                            BorderSide(
                              color: Colors.green,
                              width: ScreenUtil().setWidth(3),
                            ),
                          ),
                        )
                      : null,
                  icon: Icon(
                    _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    color: fbAccent,
                    size: ScreenUtil().setSp(18),
                  ),
                  label: Text(
                    _numOfLikes.toString(),
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.comment,
                    color: fbDarkPrimary,
                    size: ScreenUtil().setSp(18),
                  ),
                  label: Text(
                    'Comment',
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.share,
                    color: fbDarkPrimary,
                    size: ScreenUtil().setSp(18),
                  ),
                  label: Text(
                    'Share',
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
