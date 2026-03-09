import 'package:app/Dashboard.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Login> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();



  void login(){
    String username = usernameController.text;
    String password =  passwordController.text;
    print("Username: $username , Password:$password");
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard(name:username)));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      
      
      body: Stack(
       
           clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -20,
            left: 20,
            
            child: CircleAvatar(
            
            radius: 50,
            backgroundColor: const Color.fromARGB(255, 160, 229, 213)
          ),),
          
          Positioned(
            
            left: -50,
            top: 30, child: CircleAvatar(
            radius: 50,
            
            backgroundColor: const Color.fromARGB(255, 137, 192, 179)

          ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Welcome Back",
                style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                SizedBox(height: 30,),
                Container(
                  height: 200,
                  width: 200,
                  color: const Color.fromARGB(255, 137, 208, 191),
                ),
                SizedBox(height: 30,),
                TextField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    labelText: 'Enter your Email',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 30,),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: ' Enter password',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                SizedBox(height: 30,),
                TextButton(onPressed:(){
                  print("Forgot password here");}, child: Text("Forget password",
                  style: TextStyle(color: Colors.purple),),
                ),
                ElevatedButton(
                  onPressed: login,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15,horizontal: 100),
                    textStyle: TextStyle(fontSize: 20),
                    backgroundColor: Colors.tealAccent
                  ), 
                  child:Text("Login"),),
          
                  Center(
                    
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account ?"),
                        TextButton(onPressed:(){
                          print("Sign Up Pressed");
                        }, child: Text("Sign Up", style: TextStyle(color: Colors.blue),),)
                      ],
                    ),
                  )
              ],
            ),
          ),
        ],
      ),
    );
  }
}