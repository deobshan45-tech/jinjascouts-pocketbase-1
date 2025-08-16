FROM alpine:latest

WORKDIR /app

# Download specific PocketBase release (Linux amd64)
ADD https://github.com/pocketbase/pocketbase/releases/download/v0.21.3/pocketbase_0.21.3_linux_amd64.zip /app/pocketbase.zip

RUN apk add --no-cache unzip && \ 
    unzip pocketbase.zip && \ 
    rm pocketbase.zip

EXPOSE 10000

CMD ["./pocketbase", "serve", "--http=0.0.0.0:10000"]
