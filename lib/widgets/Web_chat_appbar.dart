import 'package:flutter/material.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';
import 'package:whatsapp_clone_responsive/widgets/info.dart';

class WebchatAppbar extends StatelessWidget {
  const WebchatAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: MediaQuery.of(context).size.height * 0.077,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: webAppBarColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundImage: NetworkImage(
                      'https://upload.wikimedia.org/wikipedia/commons/8/85/Elon_Musk_Royal_Society_%28crop1%29.jpg'),
                  radius: 15,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    info[0]['name'].toString(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            const Row(
              children: [
                Icon(
                  Icons.search,
                  color: Colors.grey,
                ),
                Icon(
                  Icons.more_vert,
                  color: Colors.grey,
                ),
              ],
            ),
          ],
        ));
  }
}
