# Use official Node.js LTS image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source and build files
COPY dist ./dist

# Expose port (change if your app uses a different port)
EXPOSE 3000

# Start the server
CMD ["node", "dist/index.js"]