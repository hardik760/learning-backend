import { log } from "node:console";

function runUrlDemo(): void {
    const apiUrl= new URL (
    "https://api.acedevhub.com/users?page=2&limit=10&sort=latest"
    );

    // console.log(apiUrl.href , apiUrl.protocol ,apiUrl.hostname,apiUrl.pathname);
const page = apiUrl.searchParams.get('page');
const limit =apiUrl.searchParams.get('limit');
const sort =apiUrl.searchParams.get('sort');

console.log(page,limit,sort);

console.log(apiUrl.href);


// we can chnage values  

apiUrl.searchParams.set("page","10");
apiUrl.searchParams.set("limit","20");

const queryParams = new URLSearchParams({
    search:"node js",
    page: "1",
    limit: "5"
});
console.log(queryParams.toString());




 

}

runUrlDemo();


