FROM ruby:3.3

# throw errors if Gemfile has been modified since Gemfile.lock
# RUN bundle config --global frozen 1

WORKDIR /usr/src/app

COPY Gemfile ./
RUN bundle install

COPY . .

RUN chmod +x main.rb
CMD ["ruby", "./main.rb"]
# CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]
