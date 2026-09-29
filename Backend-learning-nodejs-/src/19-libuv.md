## libuv native used by node

help nodjs to handle async operations across diff os system 

event loop
worker thread pool
timers
async i/o operations


## v8 does not provide 

-fs operations
-network socket handeling
-timers
-general event loop for node js apis 


node js need something else ??



## event loop ->
complete i/o operations
timers -> if some timers are in ready state
pending callbacks 
socket activity  



## Thread pool
libuv provides a shared worker thread pool



this pool is used by only those operations that can not be handlded efficiently 

many file system operations 
crytographic operations 
compression related work 


## timers
 libuv helps nodejs track those timers and imp -> determin when the timer is become eligible to execute 
 timer -> 5 sec delay -> does not mean the js sleeps on the main thread
 runtimer record timer and continue processing other task 




