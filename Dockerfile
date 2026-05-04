FROM haskell:9.4

WORKDIR /app

COPY *.cabal ./
RUN cabal update && cabal build --only-dependencies

COPY . .

RUN cabal build

EXPOSE 3030

CMD ["cabal", "run"]