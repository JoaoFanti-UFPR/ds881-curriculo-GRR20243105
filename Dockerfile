FROM node:20-alpine

WORKDIR /app

RUN npm install -g browser-sync

COPY . .

EXPOSE 3000 3001

CMD ["npx", "browser-sync", "start", "--server", "--files", "*.html, *.css", "--no-open", "--host", "0.0.0.0"]