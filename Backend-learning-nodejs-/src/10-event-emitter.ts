import { EventEmitter } from "node:stream";


const appEvents = new EventEmitter();
type UserRegisterPayload ={
    id: number;
    email: string 
}



function regiterUser(): void{
    const user ={
        id: 1,
        email: 'sangam@gmail.com'
    }

    appEvents.on("user:registered",(user:UserRegisterPayload)=>{
        console.log(`email listner : welcome email sent to this ${user.email}`);
        
    })
    
    
    appEvents.on("user:registered",(user: UserRegisterPayload)=>{
        console.log(`log listner : user ${user.id} and email is ${user.email}`);
        
    })
    // listner register the vent for once 
    appEvents.once("app.started",()=>{
        console.log("once listner : app started ");
        
    })

    console.log("user saved");

appEvents.emit("user:registered",user);


appEvents.emit("app.started");
appEvents.emit("app.started");

console.log("register user : evnt listner complted ");

}


regiterUser();




 


 

