# Start with official Node.js LTS image
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package.json and optionally package-lock.json if available
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application source code
COPY . .

# Expose application port (match the one in your app.js)
EXPOSE 3000

# Start the service
CMD ["node", "appointment-service.js"]
