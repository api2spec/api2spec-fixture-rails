FROM ruby:3.3-slim

WORKDIR /app

RUN apt-get update && apt-get install -y build-essential libyaml-dev && rm -rf /var/lib/apt/lists/*

COPY Gemfile ./
RUN bundle install

COPY . .

EXPOSE 8080
ENV RAILS_ENV=development
CMD ["rails", "server", "-b", "0.0.0.0", "-p", "8080"]
