import { log } from 'node:console';
import http  , {IncomingMessage ,  ServerResponse}from 'node:http'

const PORT = 5002;

const server = http.createServer((req : IncomingMessage , res: ServerResponse)=>{

    const method = req.method ?? "GET";


    // http://localhost:5001/users -> req.url: /users
    // https://localhost:5001/users?id=1 -> req.url : /users?id=1



    const requestUrl = new URL(req.url ?? "/",`http:${req.headers.host}`)
    const pathname= requestUrl.pathname

    res.setHeader("Content-Type","text/plain")

    if(method === "GET" && pathname === "/health"){
        res.statusCode = 201; 
        res.end("server is healthy")
        return
    }
    if(method === "POST" && pathname === "/users"){
        res.statusCode = 201; 
        res.end("user created successfully")
        return
    }
    if(method ==="GET" && pathname === "/users"){
        res.statusCode=200;
        res.end("List of users")
        return 
    }


    res.statusCode = 404 
    res.end("route not found")

})

server.listen(PORT,()=>{
    console.log(`server is now runnnig on ${PORT}`);
    
})

