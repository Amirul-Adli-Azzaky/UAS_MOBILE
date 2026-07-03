import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterPage extends StatelessWidget {

  RegisterPage({super.key});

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
          "Register"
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

            const SizedBox(
              height:20
            ),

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

            const SizedBox(
              height:20
            ),

            ElevatedButton(

              onPressed:() async{

                try{

                  await auth.register(

                    emailController.text,
                    passwordController.text

                  );

                  Navigator.pop(
                    context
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
                "Register"
              ),

            )

          ],

        ),

      ),

    );

  }

}