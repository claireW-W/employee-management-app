# Build stage
FROM node:20-alpine AS build
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy source code
COPY . .

# Build Angular application
RUN npm run build

# Runtime stage - Use nginx to serve static files
FROM nginx:alpine
WORKDIR /usr/share/nginx/html

# Copy build artifacts from build stage
COPY --from=build /app/dist/employee-management-app/browser .

# Copy nginx configuration from build context
COPY --from=build /app/docker/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

