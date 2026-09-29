type User ={
    id: number;
    name: string;
    role: "user" | "super-admin"
}

const users : User[]=[
    {
        id: 1,
        name:"sangham",
        role: 'super-admin'
    },
    {
        id:2,
        name: "john",
        role : 'user'
    },
    {
        id:3,
        name: "roman",
        role : 'user',
    },
];

function findUserWithCallback(
    userId:number,
    callback:(error : Error | null , user?: User) => void 
) : void {
    setTimeout(()=>{

        const user =users.find(currentUser => currentUser .id === userId)

        if(!user){
            callback(new Error (`user with id ${userId} was not found `))
            return;
        }

        callback(null,user);

    },500)
}
findUserWithCallback(3,(error,user)=>{
    if(error){
        console.log('callback error ', error.message)
        return
    }
    console.log('callback result ',user?.id , user?.name , user?.role);
})





/// with promise + async /await 


// function findUser(userId: number): Promise<User> {

//     return new Promise((resolve, reject) => {

//         setTimeout(() => {

//             const user = users.find(
//                 currentUser => currentUser.id === userId
//             );

//             if (!user) {
//                 reject(
//                     new Error(`User with id ${userId} was not found`)
//                 );
//                 return;
//             }

//             resolve(user);

//         }, 500);
//     });
// }


// async function main() {

//     try {

//         const user = await findUser(3);

//         console.log(
//             "User:",
//             user.id,
//             user.name,
//             user.role
//         );

//     } catch (error) {

//         if (error instanceof Error) {
//             console.log("Error:", error.message);
//         }

//     }
// }

// main();