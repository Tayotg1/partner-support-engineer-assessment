# Use a stable lightweight Node.js image
FROM node:18-alpine

# Install bash (Alpine doesn’t include it)
RUN apk add --no-cache bash

# Set working directory
WORKDIR /app

# Copy dependency files first for better caching
COPY package*.json ./

# Install only production dependencies
RUN npm install --omit=dev

# Copy app source code
COPY . .

# Ensure entrypoint script is executable
RUN chmod +x /app/entrypoint.sh

# Expose application port
EXPOSE 3000

# Start app using entrypoint
CMD ["/app/entrypoint.sh"]
