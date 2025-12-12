# Step 1 — Build React App
FROM node:18-alpine AS build

WORKDIR /app

# Copy only package.json (lock file may not exist)
COPY package.json ./

# Install dependencies
RUN npm install --silent

# Copy application code
COPY public ./public
COPY src ./src

# Build React app
RUN npm run build

# Step 2 — Serve using NGINX
FROM nginx:alpine

# Copy built files
COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

