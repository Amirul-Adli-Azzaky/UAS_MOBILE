import 'package:flutter/material.dart';
import 'login_page.dart';
import 'mobil_page.dart';

class HomePage extends StatelessWidget {

  const HomePage({super.key});

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Penjualan Mobil"
        ),

        actions: [

          IconButton(

            icon: const Icon(
              Icons.logout
            ),

            onPressed: (){

              Navigator.pushReplacement(

                context,

                MaterialPageRoute(

                  builder:(context)=>
                  LoginPage()

                ),

              );

            },

          )

        ],

      ),

      body: Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            const Icon(

              Icons.directions_car,

              size:100,

            ),

            const SizedBox(
              height:20
            ),

            const Text(

              "Selamat Datang",

              style: TextStyle(
                fontSize:24,
                fontWeight: FontWeight.bold
              ),

            ),

            const SizedBox(
              height:30
            ),

            ElevatedButton(

              onPressed:(){

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(context)=>
                    const MobilPage()

                  ),

                );

              },

              child: const Text(
                "Data Mobil"
              ),

            )

          ],

        ),

      ),

    );

  }

}