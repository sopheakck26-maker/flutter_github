import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class LayoutView extends StatelessWidget {
  const LayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Layout",style: TextStyle(fontSize: 30),),),
      body: _buildBody,
    );
  }

  Widget get _buildBody{
    return Container(
      child: Column(
        children: [
          Image.network(
            "https://imgs.search.brave.com/DEz9h0TqW1lDRpjBOycRqDXV7C_-YbGU3n8wv3ACVTw/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMucGV4ZWxzLmNv/bS9waG90b3MvMjkx/NzMyL3BleGVscy1w/aG90by0yOTE3MzIu/anBlZz9jcz10aW55/c3JnYiZkcHI9MSZ3/PTUwMA",
            fit: BoxFit.cover,
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Oeschinen Lake Campground",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Kandersteg, Switzerland",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.star,
                  color: Colors.red,
                  size: 30,
                ),

                SizedBox(width: 5),
                Text(
                  "41",
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),

          ),

          Container(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Icon(Icons.phone,color: Colors.deepPurpleAccent,),
                        SizedBox(height: 10,),
                        Text("CALL",style: TextStyle(color: Colors.deepPurpleAccent),),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Column(
                      children: [
                        Icon(CupertinoIcons.paperplane_fill,color: Colors.deepPurpleAccent,),
                        SizedBox(height: 10,),
                        Text("ROUTE",style: TextStyle(color: Colors.deepPurpleAccent),),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Column(
                      children: [
                        Icon(Icons.share,color: Colors.deepPurpleAccent,),
                        SizedBox(height: 10,),
                        Text("SHARE",style: TextStyle(color: Colors.deepPurpleAccent),),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20,),
          Container(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("For those wishing to camp, the Rendez-Vous Campsite is the designated legal option, located in Kandersteg near the valley station of the cable car.  This terraced site offers views of the surrounding mountains, sanitary facilities, and access to the hiking trails leading to the lake"),
            ),
          ),
        ],
      )
    );
  }
}
