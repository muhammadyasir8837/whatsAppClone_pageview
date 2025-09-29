import 'package:flutter/material.dart';
import 'package:whatsapp_pagebuilder/chatsmodel.dart';

class Chatsview extends StatefulWidget {
  const Chatsview({super.key});

  @override
  State<Chatsview> createState() => _ChatsviewState();
}

class _ChatsviewState extends State<Chatsview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(padding: EdgeInsets.symmetric(vertical: 10)),
          Container(
            height: 70,
            width: double.infinity,

            child: Row(
              children: [
                Padding(padding: EdgeInsets.symmetric(horizontal: 10)),

                Text(
                  'WhatsApp',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
                SizedBox(width: 230),
                Icon(Icons.camera_alt_outlined, color: Colors.black, size: 25),
                SizedBox(width: 15),
                Icon(Icons.more_vert),
              ],
            ),
          ),
          Column(
            children: [
              Padding(padding: EdgeInsets.symmetric(vertical: 10)),
              Container(
                height: 50,
                width: 430,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: const Color.fromARGB(255, 236, 229, 229),
                ),
                child: Row(
                  children: [
                    Padding(padding: EdgeInsets.symmetric(horizontal: 10)),
                    Icon(Icons.search, size: 32, color: Colors.grey),
                    SizedBox(width: 10),
                    Text(
                      'Ask Meta AI or Search',
                      style: TextStyle(fontSize: 20, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            children: [
              Padding(padding: EdgeInsets.symmetric(vertical: 10)),
              Container(
                height: 60,
                width: 500,

                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Row(
                      children: [
                        Padding(padding: EdgeInsets.symmetric(horizontal: 15)),
                        Container(
                          height: 30,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.greenAccent,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: Center(
                            child: Text(
                              'All',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          height: 30,
                          width: 120,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Text(
                              'Unread 16',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          height: 30,
                          width: 120,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Text(
                              'Favorites',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          height: 30,
                          width: 120,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Text(
                              'Groups 16',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          height: 30,
                          width: 60,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Text(
                              '+',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            height: 560,

            child: ListView.builder(
              itemCount: ChatUserClass.userList.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Container(
                        height: 70,
                        width: 500,

                        child: Row(
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(
                                    ChatUserClass.userList[index].imageUrl!,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              height: 60,

                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 370,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          ChatUserClass.userList[index].title!,
                                          style: TextStyle(fontSize: 20),
                                        ),
                                        Text(
                                          ChatUserClass.userList[index].text!,
                                          style: TextStyle(fontSize: 19),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(ChatUserClass.userList[index].subTitle!),
                                ],
                              ),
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
