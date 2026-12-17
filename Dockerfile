FROM node:alpine3.22

WORKDIR /app

COPY index.js index.html package.json ./

EXPOSE 3000/tcp

RUN apk update && apk upgrade &&\
    apk add --no-cache openssl curl gcompat iproute2 coreutils &&\
    apk add --no-cache bash &&\
    mkdir -p /app/.cache && chmod 777 /app/.cache &&\
    chmod +x index.js &&\
    npm install

CMD ["node", "--max-old-space-size=64", "index.js"]
