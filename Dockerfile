FROM node:18
WORKDIR /app
# Install dependencies first (from package-lock.json)
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
# Copy the app code
COPY . .
ENV NODE_ENV=production
EXPOSE 3000
CMD ["node", "index.js"]
