require('dotenv').config()
// const express= require('express') // choice 1
import express from 'express'// choice 2 it works asynchronous 
//by writing 
const app=express()
const port=3000
// const port=process.env.PORT ||3000;


app.get('/',(req,res)=>{

    res.send('hello world')
})

app.get('/jokes',(req,res)=>{
 const jokes=[

{
id:1,
title:'A joke',
content:'This is a joke'

},
{
    id:1,
    title:'A joke',
    content:'This is a joke'    

},
{
    id:2,
    title:'A joke',
    content:'This is another joke'

},
{
    id:3,
    title:'A joke',
    content:'This is third joke'    

},


 ]
 res.send(jokes)

})


app.get('/twitter',(req,res)=>{

    res.send('hardik hello')
})
app.listen(process.env.PORT, ()=>{

    console.log(`Example  app listening on port ${process.env.PORT}`)
})