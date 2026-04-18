FROM node:20-alpine AS base
WORKDIR /app
COPY package*.json ./

FROM base AS dev
RUN npm ci
COPY . .
EXPOSE 6006
CMD ["npm", "run", "storybook"]

FROM base AS build
RUN npm ci --omit=dev
COPY . .
RUN npm run build-storybook

FROM nginx:1.27-alpine AS runtime
COPY --from=build /app/storybook-static /usr/share/nginx/html
EXPOSE 6006
CMD ["nginx", "-g", "daemon off;"]
