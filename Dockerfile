# Single image definition for JOSH.
#
# - target "base": Ruby, gems and source. Used by the local development
#   Compose file, which mounts the checkout over /app.
# - target "production" (default): precompiled assets and the validated
#   startup script. Used by the Portainer stacks and any hosted staging.

FROM ruby:3.4.12-trixie AS base

WORKDIR /app

COPY Gemfile Gemfile.lock .ruby-version ./
RUN gem install bundler -v 4.0.6 --no-document \
    && bundle _4.0.6_ config set --local frozen true \
    && bundle _4.0.6_ install --jobs 4 --retry 2

COPY . .

FROM base AS production

ENV RAILS_ENV=production \
    RAILS_SERVE_STATIC_FILES=true

RUN SECRET_KEY_BASE_DUMMY=1 bundle exec rails assets:precompile

# Run as an unprivileged user; only runtime-writable paths belong to it.
RUN groupadd --system --gid 1000 josh \
    && useradd --system --uid 1000 --gid josh --home /app --shell /usr/sbin/nologin josh \
    && mkdir -p tmp log storage \
    && chown -R josh:josh tmp log storage
USER josh

EXPOSE 3000

CMD ["bash", "bin/docker-start"]
