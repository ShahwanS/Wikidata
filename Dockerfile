# Use official Node.js image as the base image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Install dependencies
COPY package.json package-lock.json ./
RUN npm install

# Copy the rest of the app's files
COPY . .

# Build the Next.js app
RUN npm run build

# Expose the port where Next.js will run
EXPOSE 3000

# Start the Next.js application in production mode
CMD ["npm", "start"]
