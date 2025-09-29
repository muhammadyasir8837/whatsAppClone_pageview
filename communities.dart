import 'package:flutter/material.dart';
import 'package:whatsapp_pagebuilder/chatsmodel.dart';

class Community extends StatefulWidget {
  const Community({super.key});

  @override
  State<Community> createState() => _communityState();
}

class _communityState extends State<Community> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(padding: EdgeInsets.symmetric(vertical: 8)),
          Container(
            height: 60,

            child: Row(
              children: [
                Padding(padding: EdgeInsets.all(10)),
                Text(
                  'Communities',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 25,
                    color: Colors.black,
                  ),
                ),
                Spacer(),
                Icon(Icons.more_vert),
              ],
            ),
          ),
          Container(
            height: 710,

            child: ListView.builder(
              itemCount: ChatUserClass.userList.length,
              itemBuilder: (context, Index) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Container(
                        height: 70,
                        width: 500,

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                            ),
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(
                                    ChatUserClass.userList[Index].imageUrl!,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              height: 60,
                              width: 220,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ChatUserClass.userList[Index].title!,
                                    style: TextStyle(fontSize: 18),
                                  ),
                                  Text(ChatUserClass.userList[Index].subTitle!),
                                ],
                              ),
                            ),
                            SizedBox(width: 90),
                            Text(
                              ChatUserClass.userList[Index].text!,
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
