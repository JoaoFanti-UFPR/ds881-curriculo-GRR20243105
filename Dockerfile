FROM node:20-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3000 3001

CMD ["browser-sync", "start", "--server", "--files", "*.html, *.css", "--no-open", "--host", "0.0.0.0"]