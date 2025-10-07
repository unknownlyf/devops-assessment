# STAGE 1: Build the application
# -------------------------------
# Use a Node.js image to install dependencies and build the app.
FROM node:20-alpine AS builder

# Set the working directory inside the container.
WORKDIR /app

# Copy package files and install dependencies.
# This is done first to leverage Docker's build cache.
COPY package*.json ./
RUN npm install

# Copy the rest of the application source code.
COPY . .

# Build the Next.js application for production.
RUN npm run build

# STAGE 2: Production image
# -------------------------------
# Use a smaller, non-root Node.js image for the final container.
FROM node:20-alpine AS runner

# Set the working directory.
WORKDIR /app

# Create a non-root user for better security.
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

# Copy the built application from the 'builder' stage.
# We also copy the package.json to install production dependencies if any.
COPY --from=builder /app/public ./public
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./package.json

# Change the owner of the files to the non-root user.
RUN chown -R nextjs:nodejs /app/.next

# Switch to the non-root user.
USER nextjs

# Expose the port the app will run on.
EXPOSE 3000

# The command to start the Next.js server.
CMD ["npm", "start"]