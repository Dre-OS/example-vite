    # Use a Node.js image as the base
    FROM node:20-alpine

    # Set the working directory inside the container
    WORKDIR /app

    # Copy package.json and package-lock.json to install dependencies
    COPY package.json ./
    RUN npm install

    # Copy the rest of the application code
    COPY . .

    # Expose the port where Vite will run
    EXPOSE 3000

    # Command to start the Vite development server
    CMD ["npm", "run", "dev"]