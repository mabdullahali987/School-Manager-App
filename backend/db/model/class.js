const mongoose = require("mongoose");
mongoose.connect("mongodb://localhost:27017/flutter");


const classSchema = mongoose.Schema({
    name:String,
    roomNo:String,
    selection:String,
});

const claas = mongoose.model("class",classSchema);
module.exports = claas;