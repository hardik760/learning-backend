import http, { IncomingMessage, ServerResponse } from "node:http";

const PORT = 5001;

type CreatedUserBody = {
    name?: string;
    email?: string;
};

const server = http.createServer(
    (req: IncomingMessage, res: ServerResponse) => {

        const method = req.method ?? "GET";

        const requestUrl = new URL(
            req.url ?? "/",
            `http://${req.headers.host}`
        );

        const pathname = requestUrl.pathname;

        res.setHeader("Content-Type", "text/plain");

        if (method === "POST" && pathname === "/users") {

            const chunks: Buffer[] = [];

            // Runs whenever a new piece of request body arrives
            req.on("data", (chunk: Buffer) => {
                chunks.push(chunk);
            });

            // Runs when the ENTIRE request body has arrived
            req.on("end", () => {

                try {

                    const rawBody = Buffer
                        .concat(chunks)
                        .toString("utf-8");

                    if (!rawBody) {
                        res.statusCode = 400;
                        res.end("req body is required");
                        return;
                    }

                    const body = JSON.parse(rawBody) as CreatedUserBody;

                    if (!body.name || !body.email) {
                        res.statusCode = 400;
                        res.end("both name and email is required");
                        return;
                    }

                    res.statusCode = 201;

                    res.end(
                        `User created ${body.name} and ${body.email}`
                    );

                } catch (error) {

                    res.statusCode = 400;
                    res.end("invalid json body");

                }
            });

            // IMPORTANT:
            // Don't continue to the 404 code below.
            return;
        }

        // Only reached if the route wasn't matched
        res.statusCode = 404;
        res.end("route not found");
    }
);

server.listen(PORT, () => {
    console.log(`server is now running on ${PORT}`);
});