FROM node:alpine

RUN apk add --no-cache openjdk25-jre

RUN npm install -g firebase-tools

WORKDIR /app

RUN firebase setup:emulators:firestore
RUN firebase setup:emulators:database

EXPOSE 4000 9099 8080 9000 5001
