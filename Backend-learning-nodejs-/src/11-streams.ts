import { Readable, Transform, Writable } from "node:stream";
import { pipeline } from "node:stream/promises";


const readableStream =  Readable.from([
    "hello",
    "from",
    "node.js",
    "streams"
])


// Receive data → modify it → send modified data forward 

const uppercaseTransform = new Transform({
    transform(chunk,encoding,callback){

        const text = chunk.toString();
        callback(null,text.toUpperCase());
        // null means no error 
    }
})

const writableStream = new Writable({
    write(chunk,endcoding ,callback){
        console.log('receieve chunk',chunk.toString());
        callback();
    }
})

// writable is going to write data to a particular and upload data to cloud 



// we use pipeline which connects all this uppercaseTransform and writableStream , it connects stream

async function main(): Promise<void>{
    try {
        await pipeline(readableStream,uppercaseTransform,writableStream) 
        // Wait until the entire stream pipeline finishes or fails.
        
    } catch (error) {
        const msg =error instanceof Error? error.message : "unknown error "
        console.log("stream failed ",msg);
        
        
    }


}

main();






