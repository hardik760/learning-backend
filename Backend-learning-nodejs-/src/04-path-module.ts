import path from "node:path";

const projectRoot = process.cwd();

console.log(projectRoot);

const userId= "42";
const originalname= "profile.photo.png";

const uploadfilepath =path.join(
    projectRoot,"uploads","users",userId,originalname
)
// console.log(uploadfilepath);

//final part of a path 

const fileName=path.basename(uploadfilepath) 
console.log(fileName);
// /Users/hardik/Backend-nodejs/Backend-learning-nodejs-/uploads/users/42/profile.photo.png

const filextension=path.extname(uploadfilepath);
console.log(filextension);
//.png

const parentFolder= path.dirname(uploadfilepath)
console.log(parentFolder); 
//   /Users/hardik/Backend-nodejs/Backend-learning-nodejs-/uploads/users/42





