import { log } from "console";


const textBuffer= Buffer.from("Node");
console.log(textBuffer);
console.log(textBuffer.length);


console.log(textBuffer.toString("utf-8"));

const fixedBuffer = Buffer.alloc(5) // created buffer of 5 bits which are 



fixedBuffer.write("API") // takes 3 bits 2 remaining 

console.log("fixed buffer after write",fixedBuffer);
console.log("fixed buffer as text",fixedBuffer.toString("utf-8"));




const chunks = [

    Buffer.from("hello "),
    Buffer.from("Node"),
    Buffer.from("JS ")
]

const combineBuffer= Buffer.concat(chunks)
console.log(combineBuffer,combineBuffer.toString("utf-8"));









// const chunks =[Buffer.from("Hello "),Buffer.from("Node")]











