import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled1/Home_Screen.dart';
import 'package:untitled1/main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController =TextEditingController();
  TextEditingController passController =TextEditingController();
  TextEditingController ageController =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Login Screen",style: TextStyle(
          color: Colors.white
        ),),
        backgroundColor: Colors.blue,
        automaticallyImplyLeading: true,
      ),

      body: Column(mainAxisAlignment:MainAxisAlignment.center,
        children: [
          TextFormField(
            controller: emailController,
            decoration: InputDecoration(
              hintText: 'Email',
              prefixIcon: Icon(Icons.mail),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                ),
              )
            ),
          ),
          SizedBox(height: 14,),
          TextFormField(
            controller: passController,
            decoration: InputDecoration(

                hintText: 'password',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                  ),
                )
            ),
          ),
          SizedBox(height: 14,),
          TextFormField(
            controller: ageController,
            decoration: InputDecoration(

                hintText: 'age',
                prefixIcon: Icon(Icons.calculate),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                  ),
                )
            ),
          ),
          SizedBox(height: 30,),
          InkWell(onTap: ()async{
            SharedPreferences sp = await SharedPreferences.getInstance();
            sp .setString("Email", emailController.text.toString());
            sp .setString("pass", passController.text.toString());
            sp.setString("age", ageController.text.toString());
            sp.setBool("islogin", true);
            setState(() {
              Navigator.push(context, CupertinoPageRoute(builder: (context)=>HomeScreen()));
            });
          },
            child: Container(margin: EdgeInsets.symmetric(horizontal: 15),
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(10)
              ),
              child: Center(child: Text("Login",style: TextStyle(color: Colors.white,fontSize: 15,
              fontWeight: FontWeight.bold),)),
            ),
          )
        ],
      ),
    );
  }
}
