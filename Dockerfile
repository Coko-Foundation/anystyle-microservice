FROM node:20-alpine

ENV CONNECTION_TIMEOUT=60000

RUN apk update && apk add --no-cache gcompat ruby ruby-dev bash coreutils unzip dumb-init git make gcc g++ \
	harfbuzz \
	ca-certificates

RUN corepack enable

# this is to install Anystyle

RUN gem install thin
RUN gem install anystyle
RUN gem install anystyle-cli

RUN mkdir -p /home/node/Downloads

WORKDIR /home/node/anystyle

RUN chown -R node:node /home/node/anystyle

USER node

COPY --chown=node:node .yarnrc.yml .
COPY --chown=node:node package.json ./package.json
COPY --chown=node:node yarn.lock ./yarn.lock

RUN yarn install --immutable

COPY --chown=node:node . .

CMD ["yarn", "coko-server", "start"]
