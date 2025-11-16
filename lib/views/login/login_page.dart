import 'package:ecom_app/views/home/homepage.dart';
import 'package:ecom_app/views/signup/signup_page.dart';
import 'package:ecom_app/widget/bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 50),
              Image.asset(
                'assets/snap.png',
                width: 600,
                height: 200,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 30),
          
              Row(
                children: [
                  SizedBox(width: 25),
                  Text(
                    'Login ',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(width: 20),
                  Icon(
                    Icons.email,
                    color: const Color.fromARGB(255, 81, 79, 79),
                    weight: 100,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'Email ID',
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20,),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 20),
                  Icon(
                    Icons.lock,
                    color: const Color.fromARGB(255, 81, 79, 79),
                    weight: 100,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Icon(Icons.visibility)
                ],
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                
                children: [
                  Text('Forgot Password?',style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold,fontSize: 16),)
          
                ],
              ),
              SizedBox(height: 20,),
              
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                         padding: EdgeInsets.symmetric(horizontal: 120, vertical: 10),
                        shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                            
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (content) { return Bottom() ;}));
                            
                    }, child: Text('Login',style: TextStyle(color: Colors.white,fontSize: 20),)),
                  ),
                  SizedBox(height: 10,),
                  Text('OR',style: TextStyle(color: const Color.fromARGB(255, 83, 80, 80),fontSize: 18),),
                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade100,
                        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        
                        shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                            
                      ),
                      
                      onPressed: () {
                            
                    }, child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset('assets/ggoogle.png',height: 30,width: 30,),
                        Text('Login with google'),
                      ],
                    )),
                  ),
                  SizedBox(height: 20,),
                   RichText(
                textAlign: TextAlign.center,
          
                text: TextSpan(
                  text: 'New to Logistics ? ',
                  style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),
                  children:[
                    TextSpan(
                      text: 'Register',
                      style: TextStyle(color: Colors.blue),
                  recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.push(context, MaterialPageRoute(builder: (context){ 
                  return SignupPage();
                }));
              },
                    )
                  ]
                ),
                
              ),
            ],
                
                
              ),
        ),
      )
          

        
    );
  }
}