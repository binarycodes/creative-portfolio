# ---- build stage: compile the Astro site ----
FROM node:22-alpine AS build

WORKDIR /build

# install deps first so this layer is cached between content changes
COPY package.json package-lock.json ./
RUN npm ci

COPY astro.config.mjs tsconfig.json ./
COPY public/ public/
COPY src/ src/
RUN npm run build

# ---- serve stage: Caddy hands out the static files ----
FROM caddy:2-alpine

COPY Caddyfile /etc/caddy/Caddyfile
COPY --from=build /build/dist /srv

EXPOSE 80