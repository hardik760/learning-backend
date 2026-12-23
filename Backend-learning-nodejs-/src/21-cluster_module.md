normal nodeks -> one main js thread  

cluster module -> by starting multiple nodejs wokrer process 

each and every worker process-> 
its own nodejs runtime
it own v8 engine 
its own event loop 
its own main js thread 
its own memory  


You can run multiple worker in one port 

