FROM node:26-alpine

WORKDIR /usr/src/wavebreaker

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
# where available (npm@5+)
COPY package*.json ./
COPY pnpm*.yaml ./
COPY prisma ./prisma/

RUN pnpm install

# Generate Prisma client for DB stuff
RUN pnpm prisma7 generate

# Bundle app source
COPY . .

# RUN npm run build

EXPOSE 5000
CMD [ "npm", "start" ]
