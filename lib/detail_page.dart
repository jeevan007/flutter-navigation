import 'package:flutter/material.dart';
import 'package:flutter_pro/app_constants.dart';

class DetailPage extends StatelessWidget {
  //int index = 0;

  //DetailPage({required this.index});

  @override
  Widget build(BuildContext context) {
    Map<String,dynamic> data = ModalRoute.of(context)!.settings.arguments! as Map<String, dynamic>;
    int index = data["index"];

    return Scaffold(
      appBar: AppBar(title: Text(AppConstants.whatAppData[index]["name"])),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Hero(
          tag: index,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(21),
                  image: DecorationImage(
                    image: NetworkImage(
                      AppConstants.whatAppData[index]["profilePicUrl"],
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(21),
                  color: Colors.black.withOpacity(0.7),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(21.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: AppConstants.whatAppData[index]["isStory"] 
                                ? Border.all(width: 2, color: Colors.green):
                                Border.all(width:0, color:Colors.transparent)
                          ,
                          image: DecorationImage(
                            image: NetworkImage(
                              AppConstants.whatAppData[index]["profilePicUrl"],
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
