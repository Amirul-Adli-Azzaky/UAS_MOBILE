import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../services/api_service.dart';
import 'tambah_mobil.dart';
import 'edit_mobil.dart';
import 'detail_mobil.dart';

class MobilPage extends StatefulWidget {
  const MobilPage({super.key});

  @override
  State<MobilPage> createState() => _MobilPageState();
}

class _MobilPageState extends State<MobilPage> {

  List mobil = [];

  Future getMobil() async {

    try {

      final response = await http.get(
        Uri.parse(
          "${ApiService.baseUrl}/mobil",
        ),
      );

      if(response.statusCode==200){

        setState(() {

          mobil=jsonDecode(
            response.body
          );

        });

      }

    } catch(e){

      print(e);

    }

  }

  Future hapusMobil(int id) async {

    await http.delete(

      Uri.parse(
        "${ApiService.baseUrl}/mobil/$id"
      ),

    );

    getMobil();

  }

  @override
  void initState(){

    super.initState();

    getMobil();

  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Data Mobil"
        ),

      ),

      body: mobil.isEmpty

      ? const Center(
          child: Text(
            "Belum ada data mobil"
          ),
        )

      : ListView.builder(

          itemCount: mobil.length,

          itemBuilder:(context,index){

            return Card(

              margin: const EdgeInsets.all(10),

              child: ListTile(

                title: Text(

                  mobil[index]["namaMobil"],

                  style: const TextStyle(
                    fontWeight: FontWeight.bold
                  ),

                ),

                subtitle: Text(

                  "Rp ${mobil[index]["harga"]}"

                ),

                onTap:(){

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>DetailMobil(
                        data:mobil[index]
                      )

                    ),

                  );

                },

                leading: IconButton(

                  icon: const Icon(
                    Icons.edit
                  ),

                  onPressed:(){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(context)=>EditMobil(
                          data:mobil[index]
                        )

                      ),

                    ).then((value){

                      getMobil();

                    });

                  },

                ),

                trailing: IconButton(

                  icon: const Icon(
                    Icons.delete,
                  ),

                  onPressed:(){

                    showDialog(

                      context: context,

                      builder:(context){

                        return AlertDialog(

                          title: const Text(
                            "Konfirmasi"
                          ),

                          content: const Text(
                            "Hapus data mobil?"
                          ),

                          actions:[

                            TextButton(

                              onPressed:(){

                                Navigator.pop(
                                  context
                                );

                              },

                              child: const Text(
                                "Batal"
                              ),

                            ),

                            TextButton(

                              onPressed:(){

                                hapusMobil(
                                  mobil[index]["id"]
                                );

                                Navigator.pop(
                                  context
                                );

                              },

                              child: const Text(
                                "Hapus"
                              ),

                            )

                          ],

                        );

                      }

                    );

                  },

                ),

              ),

            );

          },

      ),

      floatingActionButton:

      FloatingActionButton(

        child: const Icon(
          Icons.add
        ),

        onPressed:(){

          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(context)=>
              const TambahMobil()

            ),

          ).then((value){

            getMobil();

          });

        },

      ),

    );

  }

}