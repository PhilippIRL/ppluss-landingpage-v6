FROM ghcr.io/pnpm/pnpm:12-alpine

# workaround for broken base image
RUN apk add libatomic

WORKDIR /app

COPY ./package.json .
COPY ./pnpm-lock.yaml .
COPY ./pnpm-workspace.yaml .

RUN pnpm install

COPY . .

RUN pnpm run build

EXPOSE 80
CMD ["pnpm", "run", "start", "-p", "80"]
