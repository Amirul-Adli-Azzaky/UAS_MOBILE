import 'package:flutter/material.dart';

class DetailMobil extends StatelessWidget {

  final Map data;

  const DetailMobil({
    super.key,
    required this.data
  });

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Detail Mobil"
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              "Nama : ${data["namaMobil"]}",
              style: const TextStyle(
                fontSize:20
              ),
            ),

            const SizedBox(height:15),

            Text(
              "Merk : ${data["merk"]}"
            ),

            const SizedBox(height:15),

            Text(
              "Tahun : ${data["tahun"]}"
            ),

            const SizedBox(height:15),

            Text(
              "Harga : ${data["harga"]}"
            )

          ],

        ),

      ),

    );

  }

}