//web scrappping 

const API_URl="https://jsonplaceholder.typicode.com/users/1";


//Data Transformation 




type PlaceholderUser={
    id:number;
    name: string;
    email: string;
    company:{
        name:string;
    }

}

type PublicUser = {
    id:number;
    name: string;
    email: string;
    company: string;
}

function TransformUser(rawData:PlaceholderUser): PublicUser{
    return {
        id: rawData.id,
        name:rawData.name,
        email:rawData.email,
        company: rawData.company.name 
    }
}

async function fetchExternalUser(): Promise<void>{

    //AbortController lets us cancel an inprogress fetch request 
    const controller =new AbortController()
    // when our external api become slow this AbortController helps 
    const timeOut= setTimeout(()=>{

        controller.abort()

    },5000)

    try{
        const response =await fetch(API_URl,{
            method : 'GET',
            signal : controller.signal
        })

        if(!response.ok){
            console.error(`upstream api failed with https ${response.status}`);
            return
        }

        const rawUser =(await response.json()) as PlaceholderUser;

        const user = TransformUser(rawUser)

        console.log(user);
        

    }catch(error){
        if(error instanceof Error && error.name === "AbortError"){
            console.error("request failed becaude updatream api took so long ");
            return
        }

        const message = error instanceof Error ? error.message : "unknown error"
        console.error((message));
        
    }finally{
        clearTimeout(timeOut)
    }
}

fetchExternalUser();