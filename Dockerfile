# Step 1: Use a Node.js base image (Node 16)
FROM node:16

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy package.json and package-lock.json (if it exists)
COPY package*.json ./

# Step 4: Install project dependencies using npm
RUN npm install

# Step 5: Copy the rest of the application files into the container
COPY . .

# Step 6: Expose port 3000 to make the app accessible
EXPOSE 3000

# Step 7: Define the command to start the Node.js app
CMD ["npm", "start"]
