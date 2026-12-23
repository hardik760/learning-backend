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
tracking time
