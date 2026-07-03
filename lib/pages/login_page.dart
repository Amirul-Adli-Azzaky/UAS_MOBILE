import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'register_page.dart';
import 'home_page.dart';

class LoginPage extends StatelessWidget {

  LoginPage({super.key});

  final emailController=
  TextEditingController();

  final passwordController=
  TextEditingController();

  final auth=AuthService();

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Login"
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children:[

            TextField(

              controller:
              emailController,

              decoration:
              const InputDecoration(

                labelText:"Email",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(height:20),

            TextField(

              controller:
              passwordController,

              obscureText:true,

              decoration:
              const InputDecoration(

                labelText:"Password",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(height:20),

            ElevatedButton(

              onPressed:() async{

                try{

                  await auth.login(

                    emailController.text,
                    passwordController.text

                  );

                  Navigator.pushReplacement(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>
                      const HomePage(),

                    ),

                  );

                }

                catch(e){

                  ScaffoldMessenger.of(
                    context
                  ).showSnackBar(

                    SnackBar(

                      content: Text(
                        e.toString()
                      ),

                    ),

                  );

                }

              },

              child: const Text(
                "Login"
              ),

            ),

            TextButton(

              onPressed:(){

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(context)=>
                    RegisterPage(),

                  ),

                );

              },

              child: const Text(
                "Belum punya akun? Register"
              ),

            )

          ],

        ),

      ),

    );

  }

}