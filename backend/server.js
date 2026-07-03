const express=require('express');
const bodyParser=require('body-parser');
const cors=require('cors');

const app=express();

app.use(cors());

app.use(bodyParser.json());
app.use(bodyParser.urlencoded({
extended:true
}));

let mobil=[];


// GET

app.get('/mobil',(req,res)=>{

res.json(mobil);

});


// POST

app.post('/mobil',(req,res)=>{

const dataMobil={

id:mobil.length+1,

namaMobil:req.body.namaMobil,

merk:req.body.merk,

tahun:req.body.tahun,

harga:req.body.harga

};

mobil.push(dataMobil);

res.status(201).json({

message:"Mobil berhasil ditambahkan",

data:dataMobil

});

});


// PUT

app.put('/mobil/:id',(req,res)=>{

const id=parseInt(
req.params.id
);

const index=
mobil.findIndex(

item=>item.id===id

);

if(index!=-1){

mobil[index]={

id:id,

namaMobil:req.body.namaMobil,

merk:req.body.merk,

tahun:req.body.tahun,

harga:req.body.harga

};

res.json({

message:
"Data berhasil diupdate"

});

}

else{

res.status(404).json({

message:
"Data tidak ditemukan"

});

}

});


// DELETE

app.delete('/mobil/:id',(req,res)=>{

const id=parseInt(
req.params.id
);

mobil=mobil.filter(

item=>item.id!==id

);

res.json({

message:
"Data berhasil dihapus"

});

});


app.listen(3000,()=>{

console.log(
"Server jalan di port 3000"
);

});