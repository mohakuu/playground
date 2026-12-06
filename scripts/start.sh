#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
setup=$root/.setup
node10=$setup/node-v10.20.1-linux-x64/bin
node12=$setup/node-v12.6.0-linux-x64/bin
mongo_container=playground-mongo

usage() {
  printf 'Usage: %s {mongo|express|express-seed|farm-api|farm-front|rails|go-todo|django-rest|django-front|django-graphql}\n' "${0##*/}"
}

case "${1:-}" in
  --help|-h)
    usage
    exit 0
    ;;
  express|express-seed|farm-api|farm-front|rails|go-todo|django-rest|django-front|django-graphql)
    if [[ ! -d $setup ]]; then
      printf 'Run %s/scripts/setup.sh first.\n' "$root" >&2
      exit 1
    fi
    ;;
esac

case "${1:-}" in
  mongo)
    if docker container inspect "$mongo_container" >/dev/null 2>&1; then
      docker start "$mongo_container" >/dev/null
    else
      docker run -d --name "$mongo_container" \
        -p 127.0.0.1:27017:27017 -e MONGO_INITDB_ROOT_USERNAME=user \
        -e MONGO_INITDB_ROOT_PASSWORD=user mongo:4.4.5 >/dev/null
    fi
    for attempt in {1..30}; do
      if docker exec "$mongo_container" mongo --quiet -u user -p user \
        --authenticationDatabase admin --eval 'quit(db.adminCommand({ping:1}).ok === 1 ? 0 : 1)' >/dev/null 2>&1; then
        printf '%s\n' 'MongoDB is ready.'
        exit 0
      fi
      sleep 1
    done
    docker logs --tail 30 "$mongo_container" >&2
    exit 1
    ;;
  express)
    cd "$root/practic_express"
    export NODE_ENV=development
    exec "$node10/node" app.js
    ;;
  express-seed)
    cd "$root/practic_express"
    count=$(docker exec "$mongo_container" mongo --quiet -u user -p user \
      --authenticationDatabase admin weblog --eval 'db.posts.countDocuments({})')
    if [[ $count == 0 ]]; then
      exec "$node10/node" --unhandled-rejections=strict lib/database/insert-sample.js
    fi
    printf '%s\n' 'Express sample database already has posts.'
    ;;
  farm-api)
    cd "$root/farm-practice/api"
    export JWT_KEY="$(openssl rand -hex 32)" CSRF_KEY="$(openssl rand -hex 32)"
    export MONGO_API_KEY='mongodb://user:user@127.0.0.1:27017/?authSource=admin'
    exec "$setup/farm/bin/python" -m uvicorn main:app --host 127.0.0.1 --port 3010
    ;;
  farm-front)
    cd "$root/farm-practice/front"
    export PATH="$node12:$PATH" HOST=127.0.0.1 PORT=3000 BROWSER=none
    export REACT_APP_API_URL=http://localhost:3010/api NODE_OPTIONS=--unhandled-rejections=strict
    exec npm start
    ;;
  rails)
    cd "$root/practice_ruby/rails_ex"
    export PATH="$setup/ruby-3.0.2/bin:$PATH"
    export BUNDLE_GEMFILE=$setup/bundles/rails/Gemfile BUNDLE_PATH=$setup/gems BUNDLE_FROZEN=true
    export BUNDLE_USER_HOME=$setup/bundler-home DISABLE_SPRING=1
    export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
    export SCHEMA=$setup/rails-schema.rb
    bundle _2.2.30_ exec rails db:migrate
    exec bundle _2.2.30_ exec rails server --binding 127.0.0.1 --port 3015
    ;;
  go-todo)
    cd "$setup/go-todo-run"
    exec "$setup/go-todo"
    ;;
  django-rest)
    cd "$root/practice_django/next_todo/restapi"
    export SECRET_KEY="$(openssl rand -hex 32)" DEBUG=True
    cat > "$setup/onboarding_django_settings.py" <<'PYTHON'
from rest_api.settings import *
CORS_ORIGIN_WHITELIST = [*CORS_ORIGIN_WHITELIST, "http://127.0.0.1:3013", "http://localhost:3013"]
PYTHON
    export PYTHONPATH="$setup${PYTHONPATH:+:$PYTHONPATH}"
    export DJANGO_SETTINGS_MODULE=onboarding_django_settings
    "$setup/django-next/bin/python" manage.py migrate --noinput
    exec "$setup/django-next/bin/python" manage.py runserver 127.0.0.1:3011 --noreload
    ;;
  django-front)
    cd "$root/practice_django/next_todo/frontend"
    export PATH="$node12:$PATH" NEXT_TELEMETRY_DISABLED=1 NEXT_PUBLIC_RESTAPI_URL=http://127.0.0.1:3011/
    exec npm run dev -- --hostname 127.0.0.1 --port 3013
    ;;
  django-graphql)
    cd "$root/practice_django/graphql/django_graphql"
    "$setup/django-graphql39/bin/python" manage.py migrate --noinput
    exec "$setup/django-graphql39/bin/python" manage.py runserver 127.0.0.1:3012 --noreload
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac
