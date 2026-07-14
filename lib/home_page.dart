import 'package:flutter/material.dart';
import 'package:flutter_pro/app_constants.dart';
import 'package:flutter_pro/app_routes.dart';
import 'package:flutter_pro/detail_page.dart';
import 'package:flutter_pro/profile_page.dart';
import 'package:flutter_pro/settings_page.dart';

class HomePage extends StatelessWidget {
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            onPressed: () {
              /*Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SettingsPage();
                  },
                ),
              );*/
              Navigator.pushNamed(context, AppRoutes.route_setting);
            },
            icon: Icon(Icons.settings_outlined, size: 25),
          ),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfilePage()));
          }, icon: Icon(Icons.account_circle_outlined, size: 25))
        ],
      ),
      body: Padding(padding: EdgeInsets.all(11.0),
        child: GridView.builder(
          itemCount: AppConstants.whatAppData.length,
          gridDelegate: 
            SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 150,
            childAspectRatio: 3/4, mainAxisSpacing: 11, crossAxisSpacing: 11),
            itemBuilder: (context, index){
                var element = AppConstants.whatAppData[index];
                return InkWell(
                  onTap: (){
                    /*Navigator.push(context, 
                      MaterialPageRoute(builder: (context)=>DetailPage(index: index)),
                      );
                      */
                        Navigator.pushNamed(context, AppRoutes.route_detail, arguments:{"index": index});
                    
                  },
                  child: Hero(tag: index,
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(21),
                          image:DecorationImage(
                            image: NetworkImage(element["profilePicUrl"]), fit: BoxFit.cover)),),
                        Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(21),
                        color: Colors.black.withOpacity(0.7)),),
                        Padding(
                            padding: EdgeInsets.all(21.0),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  element["isStory"]?
                                  SizedBox(width:60, height:60, 
                                    child: Stack(
                                      children: [
                                        Container(width: 60, height: 60, 
                                        decoration: BoxDecoration(shape: BoxShape.circle,
                                        border: Border.all(width:2, color: Colors.green),
                                        ),),
                                      Center(
                                        child: Container(width: 52,height:52,
                                            decoration:BoxDecoration(shape:BoxShape.circle, 
                                            /*border: element["isStory"]
                                            ? Border.all(width:2, color: Colors.green)
                                            : Border.all(color: Colors.transparent),*/
                                            image:DecorationImage(image: NetworkImage(element["profilePicUrl"]),
                                            fit:BoxFit.cover))
                                          ),
                                      ),
                                      ],
                                    ),)
                                   : Container(
                                    width:60,
                                    height:60,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: element["isStory"] ? Border.all(width:2, color: Colors.green)
                                                                : Border.all(width:0, color: Colors.transparent),
                                      image: DecorationImage(image: NetworkImage(element["profilePicUrl"]), fit: BoxFit.cover),
                                      
                                    ),

                                   ) 
                                ],
                              ),
                            ),
                        ),
                        
                      ],
                    )
                  ),
                );
              }
            ),
           
      ),
    );
  }
}
