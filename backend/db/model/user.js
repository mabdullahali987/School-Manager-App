const mongoose = require("mongoose");


const UserSchema= new mongoose.Schema({
    Email : String,
    Password: String,
});


const User = mongoose.model("User",UserSchema);
module.exports = User;