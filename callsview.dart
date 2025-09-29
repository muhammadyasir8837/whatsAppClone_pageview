import 'package:flutter/material.dart';
import 'package:whatsapp_pagebuilder/chatsmodel.dart';

class MyCalls extends StatefulWidget {
  const MyCalls({super.key});

  @override
  State<MyCalls> createState() => _MyCallsState();
}

class _MyCallsState extends State<MyCalls> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(padding: EdgeInsets.symmetric(vertical: 10)),
          Column(
            children: [
              Container(
                height: 60,
                width: 500,

                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(padding: EdgeInsets.symmetric(horizontal: 10)),
                        Text(
                          'Calls',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(width: 280),
                        Icon(Icons.search, size: 28),
                        SizedBox(width: 20),
                        Icon(Icons.more_vert),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            height: 720,

            child: ListView.builder(
              itemCount: CallsUser.callsList.length,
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
                                    CallsUser.callsList[Index].imageUrl!,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              height: 60,
                              width: 230,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    CallsUser.callsList[Index].title!,
                                    style: TextStyle(fontSize: 18),
                                  ),
                                  Text(CallsUser.callsList[Index].subTitle!),
                                ],
                              ),
                            ),
                            SizedBox(width: 110),
                            Icon(CallsUser.callsList[Index].icons, size: 30),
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
