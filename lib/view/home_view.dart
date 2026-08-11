import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar,
      body: _buildBody,
    );
  }

  AppBar get _buildAppBar{
    return AppBar(
      leading: IconButton(onPressed: (){}, icon: Icon(Icons.search),),
      title: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20,right: 20,top: 5,bottom: 5),
          child: Text("Man"),
        ),
      ),
      actions: [
        Icon(Icons.shopping_bag_outlined),
      ],
    );
  }


  Widget get _buildBody{
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hi Alex!",style: TextStyle(fontSize: 20 ,fontWeight: FontWeight.bold),),
            Text("Versac was successfully added to your shopping cart"),
            SizedBox(height: 20,),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(20),
              ),
              child:  Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      "https://imgs.search.brave.com/NpDj_PDF0bEaz46qVRrPIDPOphglRPYBR0IwDsOLlY4/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9jZG4u/c2hvcGlmeS5jb20v/cy9maWxlcy8xLzA1/NjIvODkwMy80Mjgz/L2ZpbGVzL3BscC13/b21lbnMtZXllZ2xh/c3Nlcy1zcF84MWE0/ZTk3Zi05Nzc0LTRh/ZDQtODU3YS1iZDlh/YTU0MzhlMDkuanBn/P3Y9MTczNDAyOTI0/OQ",
                      width: 270, height: 240,fit: BoxFit.cover,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_forward_rounded),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text("Accesories",style: TextStyle(fontSize: 30,),),
                  SizedBox(width: 25,),
                  Text("Clothing",style: TextStyle(fontSize: 30,),),
                  SizedBox(width: 25,),
                  Text("Food",style: TextStyle(fontSize: 30,),),
                ],
              ),
            ),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    height: 200,
                    width: 180,
                    decoration: BoxDecoration(
                      color: Color(0xffefeeee),
                    ),
                    child: Column(
                      children: [
                        Image.network("https://imgs.search.brave.com/Y2X7i1lsSzg3ano__wCx2zu6d-8bdzk4ctbHyEt0KgE/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tZWRp/YS5pc3RvY2twaG90/by5jb20vaWQvMjIy/NjAyNTY5Mi9waG90/by9pc29sYXRlZC13/aGl0ZS1oZWFkcGhv/bmVzLWF1ZGlvLmpw/Zz9zPTYxMng2MTIm/dz0wJms9MjAmYz1m/aXBWU0FmVVZEUHVZ/dUxQVEtUazdWeEdr/U0hDR1pJTnFBQ1V2/VVBFRjNnPQ",fit: BoxFit.cover,width: 180,height: 130,),
                        Text("Leather"),
                        Text(" White Headphones Audio"),
                        Text("\$354.99"),
                      ],
                    ),
                  ),
                  SizedBox(width: 30,),
                  Container(
                    height: 200,
                    width: 180,
                    decoration: BoxDecoration(
                      color: Color(0xffefeeee),
                    ),
                    child: Column(
                      children: [
                        Image.network("https://imgs.search.brave.com/9QIvt5VcGY1vF4lS-HvuS-h-H98nM9U54S3drM04XbE/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tLm1l/ZGlhLWFtYXpvbi5j/b20vaW1hZ2VzL0kv/NTFwY2h2QUZjWUwu/anBn",fit: BoxFit.cover,width: 180,height: 130,),
                        Text("Charger"),
                        Text(" USB-C Charger"),
                        Text("\$34.99"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30,),
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("See all Accessories",style: TextStyle(color: Colors.white,fontSize: 20),),
                  IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios,color: Colors.white,)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

}


