import 'package:flutter/material.dart';
import 'package:whatsapp_pagebuilder/callsview.dart';
import 'package:whatsapp_pagebuilder/chatsview.dart';
import 'package:whatsapp_pagebuilder/communities.dart';
import 'package:whatsapp_pagebuilder/update.dart';

class PageviewPage extends StatefulWidget {
  const PageviewPage({super.key});

  @override
  State<PageviewPage> createState() => _PageviewPageState();
}

class _PageviewPageState extends State<PageviewPage> {
  PageController controller = PageController();
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,

            child: PageView(
              physics: NeverScrollableScrollPhysics(),
              controller: controller,
              onPageChanged: (value) {
                setState(() {
                  index = value;
                });
              },
              children: [Chatsview(), Community(), MyCalls(), Update()],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 90,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 238, 230, 229),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () => controller.jumpToPage(0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 40,
                          width: 75,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 142, 199, 144),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Icon(
                                  Icons.message,
                                  color: index == 0
                                      ? Colors.black
                                      : const Color.fromARGB(255, 2, 63, 17),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 42,
                                  top: 2,
                                ),
                                child: Container(
                                  height: 16,
                                  width: 22,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      1,
                                      102,
                                      42,
                                    ),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '14',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Chats',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            color: index == 0
                                ? Colors.black
                                : const Color.fromARGB(255, 104, 78, 78),
                          ),
                        ),
                      ],
                    ),
                  ),

                  InkWell(
                    onTap: () => controller.jumpToPage(3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 35,
                          width: 70,

                          child: Stack(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Icon(
                                  Icons.update_outlined,
                                  size: 35,
                                  color: index == 3
                                      ? const Color.fromARGB(255, 8, 8, 8)
                                      : const Color.fromARGB(255, 104, 78, 78),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 35),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Updates',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: index == 3
                                ? const Color.fromARGB(255, 8, 8, 8)
                                : const Color.fromARGB(255, 104, 78, 78),
                          ),
                        ),
                      ],
                    ),
                  ),

                  InkWell(
                    onTap: () => controller.jumpToPage(1),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 35,
                          color: index == 1
                              ? const Color.fromARGB(255, 8, 8, 8)
                              : const Color.fromARGB(255, 104, 78, 78),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Communities',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: index == 1
                                ? const Color.fromARGB(255, 7, 7, 7)
                                : const Color.fromARGB(255, 104, 78, 78),
                          ),
                        ),
                      ],
                    ),
                  ),

                  InkWell(
                    onTap: () => controller.jumpToPage(2),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.call_outlined,
                          size: 35,
                          color: index == 2
                              ? const Color.fromARGB(255, 8, 8, 8)
                              : const Color.fromARGB(255, 104, 78, 78),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Calls',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: index == 2
                                ? const Color.fromARGB(255, 8, 8, 8)
                                : const Color.fromARGB(255, 104, 78, 78),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
