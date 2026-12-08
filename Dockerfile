
FROM node:18-alpine

WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install all dependencies, including devDependencies
RUN npm ci

# Copy application source code
COPY . .

# Build NestJS application
RUN npm run build

# Set production environment
ENV NODE_ENV=production

# Application port
EXPOSE 3000

# Run application
CMD ["node", "dist/main.js"]
