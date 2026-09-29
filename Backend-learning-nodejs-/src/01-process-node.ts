

import process from 'node:process'

const command =process.argv[2]  ?? "start";


const shouldfail=process.argv.includes("--fail")
const shouldcrash=process.argv.includes("--crash")


process.on("exit",(code)=>{
    console.log(`process finished  with exit code  ${code}`)
})

function runApp():void{
    console.log({
        command,
    })
    if(shouldfail){
        console.log("Manual failure triggered with --fail flag ")
        process.exit(1);
    }
    if(shouldcrash){
        console.log("Manual failure triggered with --crash flag ")
        process.exit(1);
    }
}

runApp();