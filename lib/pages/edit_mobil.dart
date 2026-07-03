import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../services/api_service.dart';

class EditMobil extends StatefulWidget {

  final Map data;

  const EditMobil({
    super.key,
    required this.data
  });

  @override
  State<EditMobil> createState()
  => _EditMobilState();

}

class _EditMobilState
extends State<EditMobil>{

  late TextEditingController nama;
  late TextEditingController merk;
  late TextEditingController tahun;
  late TextEditingController harga;

  @override
  void initState(){

    super.initState();

    nama=TextEditingController(
      text:widget.data["namaMobil"]
    );

    merk=TextEditingController(
      text:widget.data["merk"]
    );

    tahun=TextEditingController(
      text:widget.data["tahun"]
          .toString()
    );

    harga=TextEditingController(
      text:widget.data["harga"]
          .toString()
    );

  }

  Future update() async{

    try{

      final response=
      await http.put(

        Uri.parse(
          "${ApiService.baseUrl}/mobil/${widget.data["id"]}"
        ),

        headers:{

          "Content-Type":
          "application/json"

        },

        body:jsonEncode({

          "namaMobil":
          nama.text,

          "merk":
          merk.text,

          "tahun":
          tahun.text,

          "harga":
          harga.text

        }),

      );

      if(
      response.statusCode==200
      ){

        ScaffoldMessenger.of(context)
        .showSnackBar(

          const SnackBar(

            content: Text(
              "Data berhasil diupdate"
            ),

          ),

        );

        Navigator.pop(context);

      }

      else{

        ScaffoldMessenger.of(context)
        .showSnackBar(

          SnackBar(

            content: Text(
              "Gagal update"
            ),

          ),

        );

      }

    }

    catch(e){

      ScaffoldMessenger.of(context)
      .showSnackBar(

        SnackBar(

          content: Text(
            e.toString()
          ),

        ),

      );

    }

  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Edit Mobil"
        ),

      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          children:[

            TextField(

              controller:nama,

              decoration:
              const InputDecoration(

                labelText:
                "Nama Mobil",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:10
            ),

            TextField(

              controller:merk,

              decoration:
              const InputDecoration(

                labelText:
                "Merk",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:10
            ),

            TextField(

              controller:tahun,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Tahun",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:10
            ),

            TextField(

              controller:harga,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Harga",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:20
            ),

            SizedBox(

              width:double.infinity,

              child: ElevatedButton(

                onPressed:update,

                child: const Text(
                  "Update"
                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}