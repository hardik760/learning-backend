import path from "node:path"
import fs, { mkdirSync } from 'node:fs'
import fsPromises from 'node:fs/promises'



const DEMO_PATH_MODULE= path.join(process.cwd(),'file-system','fs-demo')
const SYNC_FILE_PATH=path.join(DEMO_PATH_MODULE,'sunc-note.txt')
const CALLBACK_FILE_PATH=path.join(DEMO_PATH_MODULE,'callback-note.txt')
const PROMISE_FILE_PATH=path.join(DEMO_PATH_MODULE,'promise-note.txt')


type FileResult = {
    style: string;
    sizeInBytes: number;
    content:string;
    fileName: string
}

// if file doesn't exist the node creates it otherwise it replaces the content  
function runSyncExample(): FileResult{


    fs.writeFileSync(SYNC_FILE_PATH,"created using sync fs ",'utf-8')
    fs.appendFileSync(SYNC_FILE_PATH,"Appended using sync fs",'utf-8')

    const content = fs.readFileSync(SYNC_FILE_PATH,'utf-8')
    const stats = fs.statSync(SYNC_FILE_PATH);


    return {
        style: 'sync',
        content,
        fileName: path.basename(SYNC_FILE_PATH),
        sizeInBytes: stats.size,
    };
}

//helper function 

function ensureDemoFolderExist():void{

    if(!fs.existsSync(DEMO_PATH_MODULE)){
      fs.mkdirSync(DEMO_PATH_MODULE,{recursive:true})
    }

}

function runCallBackExample(): Promise<FileResult>{
  return new Promise((resolve,reject)=>{
    fs.writeFile(
        CALLBACK_FILE_PATH,
        "created using callback fs",
        "utf-8",
        (writeError)=>{
            reject(writeError)
            return 
        }
    )
    fs.appendFile(
        CALLBACK_FILE_PATH,
        "append using callback fs",
        "utf-8",
        (appendError)=>{
            reject(appendError)
            return 
        }

        
    )

    fs.readFile(
        CALLBACK_FILE_PATH,
        'utf-8',
        (readError,content)=>{
        if(readError){
            reject(readError)
            return 
        }

        fs.stat(CALLBACK_FILE_PATH,(statError,stats)=>{
            if(statError){
                reject(statError)
                return
            }

            resolve({
                style:'callback',
                content,
                sizeInBytes: stats.size,
                fileName: path.basename(CALLBACK_FILE_PATH)
            });
        });
    });
  });


}


async function runPromiseExample(): Promise<FileResult> {

    await fsPromises.writeFile(
        PROMISE_FILE_PATH,
        "Created using promise apis",
        "utf-8"
    );

    await fsPromises.appendFile(
        PROMISE_FILE_PATH,
        "appended using promise apis",
        "utf-8"
    );

    const content = await fsPromises.readFile(
        PROMISE_FILE_PATH,
        "utf-8"
    );

    const stats = await fsPromises.stat(
        PROMISE_FILE_PATH
    );

    return {
        style: "promises",
        content,
        sizeInBytes: stats.size,
        fileName: path.basename(PROMISE_FILE_PATH)
    };
}

async function main(): Promise<void>{
    try {

        ensureDemoFolderExist()
        const syncResult =runSyncExample();
        const callbackResult= await runCallBackExample()
        const PromiseExample= await runPromiseExample()

        console.log([syncResult,callbackResult,PromiseExample]);
        
        
    } catch (error) {

        const message= error instanceof Error ? error.message:"unknown"
        console.error("file system error ",message);

        
    }
}

main();


// promise apis 

