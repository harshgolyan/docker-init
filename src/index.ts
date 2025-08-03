import express, {Request, Response} from "express";

const app = express();

app.get("/", (req: Request, res: Response) => {
    res.send("this is your serving get request");
})


app.listen(3000, () => {
    console.log("server is running at port 3000");
    
})