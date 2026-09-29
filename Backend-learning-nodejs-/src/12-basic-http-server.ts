import http  , {IncomingMessage ,  ServerResponse}from 'node:http'

const PORT = 3000;



const server= http.createServer((req: IncomingMessage ,res : ServerResponse)=>{

    const method = req.method;

    const url = req.url;
    //in which path the client is actually requesting 



    const userAgent = req.headers["user-agent"]

    res.statusCode = 200
    // set http status code 
    //200 -> req is succesfully
    // 200, 400, 429, 401

    res.setHeader('Content-type','text/plain') // browser still shows the content type  without doing this 

    res.end(`Basic http node server : ${method}: ${url}`) // finsihes the response if not specified browser / client waits 
})


server.listen(PORT,()=>{
    console.log(`server is now running on port ${PORT}`);
})  // its starts the actual server and it listens for incoming connections on this por






 


 




