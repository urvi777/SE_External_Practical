# backend/Dockerfile
FROM node:18-alpine AS deps
WORKDIR /usr/src/app
# Install glibc if needed; usually not required on alpine
COPY backend/package*.json ./
# install only production deps
RUN npm ci --only=production

FROM node:18-alpine AS build
WORKDIR /usr/src/app
COPY --from=deps /usr/src/app/node_modules ./node_modules
COPY backend/ ./
ENV NODE_ENV=production
# In case you need to build assets, run build step (if any)
# RUN npm run build

# final lightweight image
FROM node:18-alpine AS runner
WORKDIR /usr/src/app
ENV NODE_ENV=production
COPY --from=build /usr/src/app ./
EXPOSE 5000
# If your start script is "node server.js"
CMD ["node", "server.js"]