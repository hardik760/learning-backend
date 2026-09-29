import { log } from "node:console";

import {setTimeout as sleep} from 'node:timers/promises'


function settimeout(): void{
    console.log('1 . seTimeout example started');
    setTimeout(()=>{
        console.log('2.this runs after 1 second')
    },1000);
    console.log("3. this run immediately.node does'nt wait ");
}


function runClearTimeoutExample(): void{
    const timerID = setTimeout(()=>{
        console.log('this message will not run');
        
    },1000)

    clearTimeout(timerID)
    console.log("4. cleartimeout cancelled the 2 second timer"); 
}


function runsetImmdiate(): void{

    setImmediate(()=>{
        console.log("6. this is setImmediate callback");
    })
    console.log(" all the synchoronous code after setImmediate ");
}

 
function runTimerDemo(): void{
    settimeout();
    runClearTimeoutExample();
    runsetintervalexample();
    runsetImmdiate();
}

function runsetintervalexample(): void{
    let  count=0;

    const intervalid= setInterval(()=>{

        count++;
        console.log(" count ",`${count}`);

        if(count == 3){
            clearInterval(intervalid);
            console.log("5. setInterval stopped");
        }

    },100)
}
runTimerDemo();

async function runPromiseTimerExample(): Promise<void>{
console.log("9. waiting for promise based timer ");

await sleep(1500)

console.log("10 . Promise basef timer finishes after 1.5 seconds ");

}

runPromiseTimerExample().catch((error: unknown)=>{
    console.log("timer based demo failed ",error );

})

 