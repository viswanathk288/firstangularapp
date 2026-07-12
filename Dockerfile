# Stage 1: Build the Angular application
FROM node:20-alpine AS build
WORKDIR /app

# Copy package configuration files and install dependencies
COPY package*.json ./
RUN npm ci

# Copy the rest of the source code and compile the application
COPY . .
RUN npm run build --configuration=production

# Stage 2: Serve the application using NGINX
FROM nginx:alpine

# Remove the default NGINX static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy the custom NGINX configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy the build output from Stage 1 to NGINX HTML directory
# Note: For Angular 17+, you may need to append '/browser' to your project name path
COPY --from=build /app/dist/firstapp/browser /usr/share/nginx/html

# Expose port 80 to the outside world
EXPOSE 80

# Start NGINX in the foreground
CMD ["nginx", "-g", "daemon off;"]
