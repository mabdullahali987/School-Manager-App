const express = require("express");
const mongoose = require("mongoose");
const claass = require("./db/model/class");
const student = require("./db/model/student");
const UserModel = require("./db/model/user");
const bcrypt = require("bcrypt");
const cors = require("cors");

const app = express();

app.use(express.urlencoded({extended: true }));
app.use(express.json());
app.use(cors());



app.post("/register", async(req,res)=>{
    try{
        const {Email, Password}= req.body;

        const existingUser = await UserModel.findOne({Email});

        if (existingUser){
            return res.json({message:"User with this Email already exits"});
        }
        const hashedPassword = await bcrypt.hash(Password,10);

        const newUser = new UserModel({
            Email,
            Password:hashedPassword
        });

        await newUser.save();
        res.json({
            message:"User Created",
            Success: true
        });
    } catch(error){
        res.json({
            success:false,
            message:error.message,
        });
    }
});

app.post("/login", async(req,res)=>{

    try{
        const {Email, Password} = req.body;


    const user = await UserModel.findOne({Email});
    if (!user){
        res.json({
            success:false,
            message:"User doesnot exist"
        });
    }

    const isMatch = await bcrypt.compare(Password, user.Password);

    if (!isMatch){
        return res.json({ message: "Incorrect email or Password"});
    };

    res.json({success:true,message: "Login successFul"});
    } catch(error){
        res.status(500).json({message:error.message});

    };

});






app.get("/home",(req, res) =>{
    console.log("api is working");
    res.json({message: "BABAR IS KING 👑"})
});

app.post("/create/student",async function(req,res){
    const newStudent = await student.create({
        name:req.body.name,
        rollNo:req.body.name,
        age:req.body.age,
    }).then(function(){
        console.log("student created scussefully");
    });
});

app.get("/create/student",async function (req,res){
    const stu = await student.find({});
    res.json({stu});    
});

app.get("/create/class",async function(req,res) {
    const claa = await claass.find({});
    res.json({claa});
});

app.post("/create/class",async (req,res)=>{
    const newClass =  await claass.create({
        name:req.body.name,
        roomNo:req.body.roomNo,
        grade:req.body.grade
    }).then(function(){
        console.log("Class created scussefully");
    });
});


app.listen(1000,function(){
    console.log("server is running");
});