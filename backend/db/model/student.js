const mongoose = require('mongoose');

const studentSchema = mongoose.Schema({
    name:String,
    rollNo:String,
    age:String,
    claas:{
        type:mongoose.Schema.Types.ObjectId,
        ref:"class"
    }
})

const student = mongoose.model("Student",studentSchema);
module.exports = student;