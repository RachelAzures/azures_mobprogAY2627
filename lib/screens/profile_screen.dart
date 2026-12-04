import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:azures_mobprog/constants.dart';
import 'package:azures_mobprog/widgets/custom_button.dart';
import 'package:azures_mobprog/widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: ScreenUtil().setHeight(200),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/aster.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: ScreenUtil().setWidth(50),
                  child: Container(
                    padding: EdgeInsets.all(ScreenUtil().setWidth(4)),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('assets/images/virgo.png'),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(60)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Rachel Azures',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  Row(
                    children: [
                      CustomText(
                        text: '3K',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: 'Followers',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      const Icon(Icons.circle, size: 5, color: Colors.grey),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: '500',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: 'Following',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  Row(
                    children: [
                      CustomButton(
                        buttonType: 'outlined',
                        buttonName: 'Follow',
                        fontColor: fbDarkPrimary,
                        outlineColor: fbDarkPrimary,
                        onPressed: () {},
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomButton(
                        buttonType: 'elevated',
                        buttonName: 'Message',
                        fontColor: fbDarkPrimary,
                        outlineColor: fbDarkPrimary,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            TabBar(
              indicatorColor: fbPrimary,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            SizedBox(
              height: ScreenUtil().setHeight(1200),
              child: TabBarView(
                children: [_widgetPosts(), _widgetAbout(), _widgetPhotos()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _widgetPosts() {
    return Column(
      children: const [
        _PostCard(
          username: 'Rachel Azures',
          postContent: 'Exploring the mysteries of the multiverse.',
          date: 'Today at 10:30 AM',
          likes: '1200',
        ),
        _PostCard(
          username: 'Rachel Azures',
          postContent: 'Unveiling the secrets of the travel.',
          date: 'Yesterday at 3:45 PM',
          likes: '850',
        ),
        _PostCard(
          username: 'Rachel Azures',
          postContent: 'Listening to the art of interdimensional travel.',
          date: '12 days ago at 1:15 PM',
          likes: '2300',
        ),
      ],
    );
  }

  Widget _widgetAbout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CustomInfo(
          name: 'Works',
          post: 'King of Latveria',
          description: 'Ruler of the nation of Latveria',
        ),
        _CustomInfo(
          name: 'Education',
          post: 'Doctorate in Science',
          description: 'Studied at Empire State University',
        ),
        _CustomInfo(
          name: 'Hobbies',
          post: 'Inventing and experimenting',
          description: 'Passionate about scientific research and innovation',
        ),
      ],
    );
  }

  Widget _widgetPhotos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: const Text("He'd have you all unravel at the"),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[200],
          child: const Text('Heed not the rabble'),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: const Text('Sound of screams but the'),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[400],
          child: const Text('Who scream'),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[500],
          child: const Text('Revolution is coming...'),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[600],
          child: const Text('Revolution, they...'),
        ),
      ],
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({
    required this.username,
    required this.postContent,
    required this.date,
    required this.likes,
  });

  final String username, postContent, date, likes;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
      margin: EdgeInsets.all(ScreenUtil().setWidth(10)),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: username,
            fontSize: ScreenUtil().setSp(14),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          CustomText(
            text: postContent,
            fontSize: ScreenUtil().setSp(13),
            color: Colors.black,
          ),
          CustomText(
            text: date,
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey,
          ),
          CustomText(
            text: '$likes likes',
            fontSize: ScreenUtil().setSp(12),
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}

class _CustomInfo extends StatelessWidget {
  const _CustomInfo({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name, post, description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setWidth(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: name,
            fontSize: ScreenUtil().setSp(14),
            color: Colors.black,
          ),
          CustomText(
            text: post,
            fontSize: ScreenUtil().setSp(14),
            color: Colors.black,
          ),
          CustomText(
            text: description,
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
