FROM ruby:3.4.12-trixie

WORKDIR /app

COPY Gemfile Gemfile.lock .ruby-version ./
RUN gem install bundler -v 4.0.6 --no-document \
    && bundle _4.0.6_ config set --local frozen true \
    && bundle _4.0.6_ install --jobs 4 --retry 2

COPY . .
