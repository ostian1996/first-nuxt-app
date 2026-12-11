FROM node:26

RUN npm install -g yarn@1.22.22

USER 1000

WORKDIR /app

COPY --chown=1000:1000 package.json yarn.lock ./

RUN yarn install --frozen-lockfile --ignore-scripts

COPY --chown=1000:1000 . .

CMD [ "yarn", "dev" ]