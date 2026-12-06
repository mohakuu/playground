#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
setup=$root/.setup
export PATH="$setup/ruby-3.0.2/bin:$PATH"
export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
export BUNDLE_PATH=$setup/gems BUNDLE_USER_HOME=$setup/bundler-home
export BUNDLE_BUILD__NIO4R=--with-cflags=-Wno-error=incompatible-pointer-types
export BUNDLE_BUILD__MSGPACK=$BUNDLE_BUILD__NIO4R BUNDLE_BUILD__DEBASE=$BUNDLE_BUILD__NIO4R
export GEM_PATH="$setup/gems/ruby/3.0.0:$setup/ruby-3.0.2/lib/ruby/gems/3.0.0"
export MAKEFLAGS=-j4
export BUNDLE_BUILD__SQLITE3="--with-cflags=-Wno-error=incompatible-pointer-types\ -Wno-error=int-conversion --with-sqlite3-include=$setup/sqlite/usr/include --with-sqlite3-lib=$setup/sqlite/usr/lib/x86_64-linux-gnu"
if ! gem list --installed bundler --version 2.2.30 >/dev/null; then
  gem_file=$setup/bundler-2.2.30.gem
  curl -fsSLo "$gem_file" https://rubygems.org/downloads/bundler-2.2.30.gem
  hash=$(curl -fsSL https://rubygems.org/api/v2/rubygems/bundler/versions/2.2.30.json | python3 -c 'import json,sys; print(json.load(sys.stdin)["sha"])')
  printf '%s  %s\n' "$hash" "$gem_file" | sha256sum -c -
  gem install --local "$gem_file" --no-document
fi
for project in ruby rails; do
  local_bundle=$setup/bundles/$project
  source_dir=$root/practice_ruby
  if [[ $project == rails ]]; then
    source_dir=$source_dir/rails_ex
  fi
  mkdir -p "$local_bundle"
  export BUNDLE_GEMFILE=$local_bundle/Gemfile
  if ! cmp -s "$local_bundle/source.lock" "$source_dir/Gemfile.lock" ||
      ! cmp -s "$BUNDLE_GEMFILE" <(sed 's|http://rubygems.org|https://rubygems.org|g' "$source_dir/Gemfile"); then
    sed 's|http://rubygems.org|https://rubygems.org|g' "$source_dir/Gemfile" > "$BUNDLE_GEMFILE"
    sed 's|http://rubygems.org|https://rubygems.org|g' "$source_dir/Gemfile.lock" > "$BUNDLE_GEMFILE.lock"
    bundle _2.2.30_ lock --add-platform x86_64-linux
    cp "$source_dir/Gemfile.lock" "$local_bundle/source.lock"
  fi
  BUNDLE_FROZEN=true bundle _2.2.30_ check ||
    BUNDLE_FROZEN=true bundle _2.2.30_ install --jobs 1 --retry 2
done
