class Mobil{

int? id;
String namaMobil;
String merk;
String tahun;
String harga;

Mobil({

this.id,
required this.namaMobil,
required this.merk,
required this.tahun,
required this.harga

});

factory Mobil.fromJson(
Map<String,dynamic> json){

return Mobil(

id:json['id'],
namaMobil:json['namaMobil'],
merk:json['merk'],
tahun:json['tahun'],
harga:json['harga']

);

}

}