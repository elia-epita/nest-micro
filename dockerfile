FROM node:22-alpine

# Define variables
ARG APP_NAME

# Create app directory
WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install

# Bundle app source
COPY . .

RUN npm run build -- ${APP_NAME}

CMD [ "node", "dist/apps/${APP_NAME}/main.js" ]
