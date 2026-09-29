

Nodejs is JS runtime 
JS runs Outside of the Browser 
Nodejs used V8 , nodejs has some extra server side capabilities

==What is Nodejs ?==



It is simply a runtime environment (built on Google Chrome's V8 engine) that allows you to execute JavaScript on a server or a computer, rather than inside a web browser. Because of this, writing Node.js applications means you are writing JavaScript

npm -Node package manager which helps us mange different dependicies using package.json 


 npm init -y - creates package.json in the root 

npm install -D typescript tsx @types/node

Difference between dev dependencies  and Dependencies ?

Dependencies - needed when the app is running , this are called runtime package
are those packages which you use while doing an actual developement
Devdependencies - needed while developing or building and these are helpful to write compile and check your code  , not something which are used in actual production 


 Rules- Create a root file which should have the information of your entire source code 
 so when you run npm run dev( the dev script )
where in package.json you have written "dev": "tsx watch index.tsx"
so index.tsx must contain everything

ts config files helps typescript to compile to the code javascript



 
### ==process objects==

1. env variables 
2. command line arguments
3. exit code 
4. process lifecycle events
5. read backend port from env file 
6. read secrets - db urls,api keys ,password, google auth secret
7. read CLI arguements in scripts
8. process.env 

==Process.argc and process.argv[2]==


process.argv is built in propery in nodejs which returns an array containing the command line arguments passed when launching the nodejs process

process.argv[0] : the absolute file path of the nodejs executable running the script 
process.argv[1] : the absolute file path of the javascript file being executed 
process.argv[2] : any custom inouts you type after the filename in your terminal


==Exit Event of Process-object== 

do not start async there because node is already shutting down 
we use exit for final log and final cleanup

### `exit` vs. `beforeExit`

If you actually _need_ to run asynchronous cleanup tasks before the application shuts down, you shouldn't use `exit`. Instead, use `beforeExit`:

- **`exit`**: Strictly for synchronous, final cleanup (like clearing a cache or writing a synchronous log). The end is inevitable.
    
- **`beforeExit`**: Emitted when Node.js empties its event loop. You _can_ run asynchronous code here, which will force the event loop to continue running until those new tasks finish.

### When is it Triggered?

The event is triggered under two specific conditions:

- **Natural Completion:** ==The Node.js event loop has finished all its tasks== and has no additional work (like pending callbacks, timers, or network requests) left to perform.
    
- **Explicit Termination:** You manually call `process.exit()` somewhere in your code.
![[Screenshot 2026-08-24 at 7.25.22 AM.png]] after running this code and in package.json i created particular script for this process![[Screenshot 2026-08-24 at 7.25.46 AM.png]]![[Screenshot 2026-08-24 at 7.26.38 AM.png]]     
0 means success and 1 means failure 

Case: where i used process.exit(1)![[Screenshot 2026-08-24 at 7.35.02 AM.png]]  ![[Screenshot 2026-08-24 at 7.36.36 AM.png]] it immedietly stops everything because we explicietly placed a process.exit to stop further process to occur if we encountered this situation it helps in CI/CD pipelines


==Crypto Module==


Whenever you need to secure data, verify identities, or generate unguessable values, the `crypto` module is the appropriate tool.Its main applications include:

 1) Hashing data 
2) Encryption and Decryption
3) Generating Secure Random Data( creating random UUID,IDs)
4) Digital Signatures and HMACs
5) to verify  of the data if it was changed or not 
6) encryption 

A ==UUID== (Universally Unique Identifier) is a 36-character string used to identify data uniquely across systems without relying on a central database to prevent duplicates. In Node.js, they are your go-to solution for tagging database records, tracking user sessions, or securely naming uploaded files
![[Screenshot 2026-09-04 at 3.15.37 AM.png]]
![[Screenshot 2026-09-04 at 5.16.41 AM.png]]



==crypto.randomBytes==

1) password rest token
2) email verification
3) session secret ,api keys
![[Screenshot 2026-09-04 at 5.16.29 AM.png]]

==crypto.createHash==
![[Screenshot 2026-09-04 at 5.15.55 AM.png]]
1) fixed length string( like hello -> hash) but is one way you cant convert hash back to hello
 
![[Screenshot 2026-09-04 at 5.23.19 AM.png]] 
==crypto.createHmac==

1) normal hash : date->hash
2) HMAC: data + secret -> signed hash

![[Screenshot 2026-09-04 at 5.32.27 AM.png]]

# Os -module 

The `os` module is a built-in Node.js library that allows your application to interact directly with the underlying operating system it is running on. Just like the `crypto` module you looked into earlier, it is included by default, meaning you do not need to install any external packages to use it.![[Screenshot 2026-09-04 at 5.53.31 AM.png]]   


# path module

path.join -> uses the correct separator for the current os 
like in windows and mac they are diff 


process.cwd -> the folder from where nodejs process was started 

path.join -> it creates a path string , it will not create a folder and it does not check whether the file exists or not 
![[Screenshot 2026-09-04 at 8.15.05 AM.png]]   


# TImers Module

![[Screenshot 2026-09-04 at 9.52.50 AM.png]]  In setImmediate() timers module run , all the synchronous code is run after setImmediate ![[Screenshot 2026-09-06 at 11.42.51 AM.png]]  
setimmediate vs setTimeout 
# promise based timer
![[Screenshot 2026-09-06 at 11.55.56 AM.png]]


# callback 

Callback: this is a function you are passing it to a different function 
callback(error,result)  -> this is class nodejs callback function 

So the callback is basically your **"what to do after you're finished" function**.


but we use promises instead to avoid callback hell

① Handling events - button.addEventListener("click", callback);
② Array operations - numbers.map(callback);
numbers.filter(callback);
numbers.forEach(callback);

③ Passing behavior into a function - sortData(data, comparisonFunction);


④ APIs that expect a callback -setTimeout(callback, 1000);
⑤ Older Node.js APIs
⑥ When you want to execute something after an operation -downloadFile(() => {
    console.log("Finished!");
});

![[Screenshot 2026-09-13 at 6.06.44 AM.png|584]]

![[Screenshot 2026-09-13 at 5.52.15 AM.png|379]]
![[Screenshot 2026-09-13 at 6.13.40 AM.png|413]]

 with promise+ async/await 
![[Pasted image 20260913064054.png|416]]



# file system

this module helps us to create file and folder 
and also to check wheather the file exist or not

1. fs- file system
2. create folders
3. write files
4. read files
5. check files info 
6. delete files
7. sync apis: fs.readfilesync 
8. callback apis
9. promise apis 

- Use sync apis: 
 small startup scripts
 build scripts
 local demos
 
- dont use sync apis
   not good or even bad practise 
   http req handlers
   high traffic apis
   
   background jobs 

// if file doesn't exist the node creates it otherwise it replaces the content

- ==**`fs.writeFileSync()==` → creates/writes a file and replaces existing content**
- ==**`fs.appendFileSync()==` → adds content to the end of the existing file**
- ==`fs.statSync()` doesn't read the file's content. It reads the metadata (information/properties) of the file.==


Think of it like checking a file's properties in Windows or macOS (Size, Created Date, Modified Date, etc.).

==fs.existsSync(DEMO_PATH_MODULE) // this check wheather the folder exist or not== 





# Buffers 


When we work with raw binary data , data stored in bits 
- reading files
- receiving http req bodies
- working with streams
- handling images, pdf files, videos 
- encrypt and hashing

string  -human readable test 
buffer - raw bytes 
  ![[Screenshot 2026-09-15 at 10.48.36 AM.png|424]]


Buffer.alloc creates buffer with fixed no of bits


# Url Module 

![[Screenshot 2026-09-16 at 12.26.58 PM.png|692]]


# Event Emitter 

user register 
send a welcome mail
write a log 
notify some other service 
emit one event -> listeners listen to this event , do something 

.on() -> register one listener and listens repeatedly  and "Whenever a request happens, execute this function." 
.once() -> Sometimes you want a listener to run only the **first time** an event happens.
.emit() -> trigger one event and sends to the listeners 

One event can have **many listeners**.![[Screenshot 2026-09-16 at 12.55.49 PM.png]] 

==EventEmitter is synchronous by default==
`emit()` calls the listeners **synchronously**


Listners Count(): You can check how many listeners are attached:



# Streams module 


- piece by piece
- not loading the data everything at once
 - read large files
- upload files
- downloading files
- video/ audio processing
- compressiong

This is memory effiecient because we are breaking big data into chunks 


==Streams Types:==


Streams are designed to process data **piece by piece (chunk by chunk)**


1. Uploading large files ( not uploading data all at once)
2. read large files
3. downloading files
4. video/audio processing 
5. encryption / decryption / compression


- readable stream - source data 
- writable stream - destination where the data is written 
- transform stream - read the data , change the data and pass that forward 

![[Screenshot 2026-09-18 at 1.07.10 AM.png|551]]



# Server 

==Host name== are basically domain name - google.com , campusira.com


Server- A **server is a computer (or a program running on a computer) that waits for requests and provides something in response**
The server hosts the website -> The server stores/runs the website's required software and makes it available over the network

Network - Ip address + port 


A **host** is basically a device/server reachable on a network 
The browser doesn't directly care where the physical server is. DNS helps translate a hostname into an IP address

http.createServer create low level http server
callback is going to run every incoming http req

req -> request object 
req.method 
method -> get , post , put , options , delete 

- Req

req.url  -> requested path eg - /users 

req.headers -> actual metadata sent by the client 
req.body -> data  sent by the client post/ put 


- Res 
res -> response object 
we use to send response back to the client 
eg . response body , response header , status code 


==req.methods== 

get-> read data 
post -> data create 
put-> data replace 
patch -> upload partial data 
delete -> data delete 


Headers -> It is a metadata ,this is the extradata attached with  a request 
what is our browser , content type 

HTTP headers carry metadata/instructions about the request or response, while the body carries the actual data.
![[Screenshot 2026-09-18 at 2.14.07 AM.png|408]]
There are two types of headers  -

## 1. Request headers

These are sent **from client → server**.

![[Screenshot 2026-09-18 at 2.16.06 AM.png|426]]


## 2. Response headers

These are sent **from server → client**.
![[Screenshot 2026-09-18 at 2.15.53 AM.png|414]]
Cache control is used to select particular duration for the data to be remembered  ![[Screenshot 2026-09-18 at 2.53.07 AM.png|420]]

==What is DNS?== ( Domain Name system)
DNS is basically the **internet's phonebook**

DNS is like a phone book for the internet. It maps domain names, such as `www.example.com`, to IP addresses, such as `192.0.2.1`, which are the actual locations of the servers that host the websites. This way, we don’t have to memorize long strings of numbers to visit our favorite sites. We can just type in the name and let DNS do the rest.

DNS helps website get Ip address from the domain name  , such that browser can easily connect to that domain name such as campusira.com


![[Screenshot 2026-09-18 at 3.19.08 AM.png|386]]![[Screenshot 2026-09-18 at 5.15.15 AM.png]]


==Status Code== 

`200 OK` — Request succeeded
`201 Created` — Something was created
`204 No Content` — Success, but nothing to return
`400 Bad Request` — Client sent invalid data
`401 Unauthorized` — Authentication is missing/invalid
`403 Forbidden` — You are authenticated, but not allowed
`404 Not Found` — Resource doesn't exist
`409 Conflict` — Request conflicts with existing state
`429 Too Many Requests` — Rate limit exceeded
`500 Internal Server Error` — Your server failed





# How do we send data and process it 

**`stringify` = JavaScript object → JSON string**

**`parse` = JSON string → JavaScript object**



# Calling external API

Data Transformation : Means we transfrom the data obtained from external api  in our format 

Based on our application requirement we are arranging data 
![[Screenshot 2026-09-28 at 10.51.28 PM.png]]![[Screenshot 2026-09-28 at 10.52.21 PM.png]]    


## Advanced Concepts 

## main js thread

  

normal app JS executes on one main JS thread

  
  

## v8 engine - It is used by nodejs ,

parsing js

executes js

manage call stack

heap memory and performing garbage collection

  

## nodejs core apis

fs

https

path streams

buffer

process

timers

  

core apis -> some of this written in js

  

## cpp bindings

connect js facing apis to native functionality

js code to communicate with

libuv

os apis

native libraries

  
  

## libuv

native library used by nodeks

event loop

woker thread pool

timers

async i/o handeling

  
  

## os

low level work

reading files

writing files

tracking time![[Screenshot 2026-09-28 at 10.52.21 PM.png]]![[Screenshot 2026-09-29 at 12.30.37 AM.png]]![[Screenshot 2026-09-29 at 12.56.15 AM.png]]




# Blocking vs Non blocking 

![[Screenshot 2026-09-29 at 11.34.24 PM.png]]![[Screenshot 2026-09-29 at 11.36.56 PM.png]]


## Non Blocking ![[Screenshot 2026-09-29 at 11.41.01 PM.png]]




## Cluster module

![[Screenshot 2026-09-29 at 11.44.34 PM.png]]
Primary process check the health of all the workers which are working and which are damaged 


Incoming Request distribution is done by this workers 