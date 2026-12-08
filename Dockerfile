# Étape de build
FROM node:26 AS build
WORKDIR /app
RUN npm install -g pnpm@10.34.9
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile
COPY . .
RUN pnpm run build

# Étape de déploiement (NGINX)
FROM nginx:alpine
RUN mkdir /app
COPY --from=build /app/dist/mon-site/browser /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 3000
