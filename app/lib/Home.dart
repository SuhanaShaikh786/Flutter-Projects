import 'package:app/Login.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            
            radius: 70,
            backgroundColor: const Color.fromARGB(255, 160, 229, 213)
          ),
          Positioned(
            
            left: 50,
            top: 60, child: CircleAvatar(
            radius: 70,
            
            backgroundColor: const Color.fromARGB(255, 137, 192, 179)

          ),
          ),
          
           Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 200,
                width: 300,
                color: Colors.cyanAccent,
                margin: EdgeInsets.only(left: 50, top: 200),
              )
            ],
          ),
          
          Center(
            
            child: Column(
              
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(height: 30,),
                Center(
                  child: Text(
                    "Gets things with TODs",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Center(
                 
                  child: Text(
                      "Lorem ipsum dolor sit amet consectetur. Eget sit nec et euismod. Consequat urna quam felis interdum quisque. Malesuada adipiscing tristique ut eget sed.",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        
                        
                        
                              
                      ),
                      textAlign: TextAlign.center,),
                ),
                    SizedBox(height: 30,),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.all(8),
                      child: Center(
                        child: ElevatedButton(
                          onPressed: (){
                            debugPrint("Get Started");
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                          }, 
                          child: Text("Get Started"),
                          style: ElevatedButton.styleFrom(
                            // primary:Colors.blue,
                            backgroundColor: const Color.from(alpha: 1, red: 0, green: 0.737, blue: 0.831),
                            padding: EdgeInsets.all(10),
                            textStyle: TextStyle(fontSize: 40),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            )
                            
                          ),),
                      ),
                    )
                    
            
              ],
              
            ),
          )
        ],
        
      ),
        ],
      )
    
    );
  }
}
