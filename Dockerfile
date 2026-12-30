# Stage 1: Build the Angular app
FROM node:24-alpine AS build

WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm ci

# Copy the rest of the source code and build for production
COPY . .
RUN npm run build -- --configuration=production

# Stage 2: Serve the built app with Nginx
FROM nginx:alpine

COPY --from=build /app/dist/ridelink/browser /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]