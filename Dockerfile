# Optimized build
FROM node:20-alpine AS build

WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev

# Runtime stage
FROM node:20-alpine

WORKDIR /app
RUN addgroup -g 1001 nodejs && \
     adduser -S nodejs -u 1001

# Copy from build
# TODO: Omit package.json from runtime
# /src/routes/version.js uses package.json, for now it is copied.
# In the future I would like to extract the metadata during the build stage and copy those values into runtime environment variables to be read by the application
COPY --from=build --chown=nodejs:nodejs /app/package.json ./package.json
COPY --from=build --chown=nodejs:nodejs /app/node_modules ./node_modules
COPY --chown=nodejs:nodejs src ./src

USER nodejs

EXPOSE 3000

CMD ["node", "src/index.js"]