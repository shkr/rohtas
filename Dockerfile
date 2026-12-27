# Build: Jekyll 3.7 needs an old Ruby. The remote theme is fetched from GitHub here.
FROM ruby:2.7-bullseye AS build
ENV LANG=C.UTF-8 LC_ALL=C.UTF-8 JEKYLL_ENV=production
WORKDIR /site
RUN gem install bundler -v 1.17.2
COPY Gemfile Gemfile.lock ./
RUN bundle _1.17.2_ install --jobs 4
COPY . .
RUN rm -f Caddyfile
RUN bundle _1.17.2_ exec jekyll build

# Serve: static files on Railway's $PORT.
FROM caddy:2-alpine
COPY Caddyfile /etc/caddy/Caddyfile
COPY --from=build /site/_site /srv
