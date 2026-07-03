import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../services/api_service.dart';

class TambahMobil extends StatefulWidget {

  const TambahMobil({super.key});

  @override
  State<TambahMobil> createState() =>
      _TambahMobilState();

}

class _TambahMobilState
extends State<TambahMobil>{

  final nama =
      TextEditingController();

  final merk =
      TextEditingController();

  final tahun =
      TextEditingController();

  final harga =
      TextEditingController();

  Future simpan() async {

    if(
      nama.text.isEmpty ||
      merk.text.isEmpty ||
      tahun.text.isEmpty ||
      harga.text.isEmpty
    ){

      ScaffoldMessenger.of(context)
      .showSnackBar(

        const SnackBar(

          content: Text(
            "Semua data harus diisi"
          ),

        ),

      );

      return;

    }

    try{

      print("Tombol diklik");

      final response =
      await http.post(

        Uri.parse(
          "${ApiService.baseUrl}/mobil"
        ),

        headers: {

          "Content-Type":
          "application/json"

        },

        body: jsonEncode({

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

      print(
        response.statusCode
      );

      print(
        response.body
      );

      if(
      response.statusCode==200 ||
      response.statusCode==201
      ){

        ScaffoldMessenger.of(context)
        .showSnackBar(

          const SnackBar(

            content: Text(
              "Data berhasil disimpan"
            ),

          ),

        );

        Navigator.pop(
          context
        );

      }

      else{

        ScaffoldMessenger.of(context)
        .showSnackBar(

          SnackBar(

            content: Text(
              "Gagal: ${response.body}"
            ),

          ),

        );

      }

    }

    catch(e){

      print(e);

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
          "Tambah Mobil"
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

              width: double.infinity,

              child: ElevatedButton(

                onPressed:simpan,

                child: const Text(
                  "Simpan"
                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}