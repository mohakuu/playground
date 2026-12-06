#!/usr/bin/env bash
set -euo pipefail

if [[ ${1:-} == --help ]]; then
  printf 'Usage: %s
Installs project dependencies for Debian 13 on x86_64.
' "${0##*/}"
  exit 0
fi
. /etc/os-release
if [[ $ID != debian || $VERSION_ID != 13 || $(uname -m) != x86_64 ]]; then
  printf '%s
' 'This setup script targets Debian 13 on x86_64.' >&2
  exit 1
fi
for command in curl gcc g++ make node npm npx openssl python3 uv docker; do
  if ! command -v "$command" >/dev/null 2>&1; then
    printf 'Required command missing: %s
' "$command" >&2
    exit 1
  fi
done

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
setup=$root/.setup
mkdir -p "$setup"
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

install_node() {
  local version=$1 archive=node-v$1-linux-x64.tar.xz
  if [[ ! -x $setup/node-v$version-linux-x64/bin/node ]]; then
    (
      cd "$scratch"
      curl -fsSLo "$archive.sha" "https://nodejs.org/dist/v$version/SHASUMS256.txt"
      curl -fsSLO "https://nodejs.org/dist/v$version/$archive"
      awk -v name="$archive" '$2==name' "$archive.sha" | sha256sum -c -
      tar -xJf "$archive" -C "$setup"
    )
  fi
}

export npm_config_cache=$setup/npm-cache
export npm_config_cafile=/etc/ssl/certs/ca-certificates.crt
export npm_config_update_notifier=false
install_node 10.20.1
install_node 12.6.0
node10=$setup/node-v10.20.1-linux-x64/bin
node12=$setup/node-v12.6.0-linux-x64/bin

(
  cd "$root/practic_express"
  PATH="$node10:$PATH" npm ci --production --no-audit --no-fund
  dest=public/development/third_party
  for name in jquery popper.js bootstrap; do
    mkdir -p "$dest/$name"
    cp -a "node_modules/$name/dist/." "$dest/$name/"
  done
  mkdir -p "$dest/font-awesome"
  cp -a node_modules/font-awesome/. "$dest/font-awesome/"
)

export UV_PYTHON_INSTALL_DIR=$setup/python UV_CACHE_DIR=$setup/uv-cache
uv --system-certs python install 3.10.22 3.9.25 --no-bin
install_python_project() {
  local version=$1 name=$2 requirements=$3
  if [[ ! -x $setup/$name/bin/python ]]; then
    uv venv --python "$version" "$setup/$name"
  fi
  uv --system-certs pip install --python "$setup/$name/bin/python" -r "$requirements"
  uv pip check --python "$setup/$name/bin/python"
}
install_python_project 3.10.22 farm "$root/farm-practice/api/requirements.txt"
install_python_project 3.10.22 django-next "$root/practice_django/next_todo/restapi/requirements-dev.txt"
install_python_project 3.9.25 django-graphql39 "$root/practice_django/graphql/requirements.txt"

export YARN_CACHE_FOLDER=$setup/yarn-cache
(
  cd "$root/farm-practice/front"
  npx --yes --package=yarn@1.22.22 yarn install --frozen-lockfile --non-interactive
  PATH="$node12:$PATH" REACT_APP_API_URL=http://localhost:3010/api \
    BUILD_PATH="$setup/farm-build" NODE_OPTIONS=--unhandled-rejections=strict npm run build
  test -s "$setup/farm-build/index.html"
)
(cd "$root/practice_django/next_todo/frontend" && npm ci --no-audit --no-fund)
(
  cd "$root/practice_ruby/rails_ex"
  npx --yes --package=yarn@1.22.22 yarn install --frozen-lockfile --non-interactive
  NODE_OPTIONS=--openssl-legacy-provider ./node_modules/.bin/webpack --config config/webpack/development.js
)

export CARGO_HOME=$setup/cargo RUSTUP_HOME=$setup/rustup CARGO_TARGET_DIR=$setup/rust-target
if [[ ! -x $CARGO_HOME/bin/rustup ]]; then
  curl -fsSL https://sh.rustup.rs -o "$scratch/rustup.sh"
  sh "$scratch/rustup.sh" -y --no-modify-path --profile minimal --default-toolchain 1.100.1
fi
(
  export PATH="$CARGO_HOME/bin:$PATH"
  cd "$root/rust-practic"
  cargo test --locked
  cd "$root/practice_rust"
  cargo test --locked --manifest-path basic/new_crate/Cargo.toml
  cargo test --locked --manifest-path culccli/Cargo.toml
  cargo run --locked --manifest-path basic/hello_cargo/Cargo.toml
)

if [[ ! -x $setup/go/bin/go ]]; then
  (
    cd "$scratch"
    archive=go1.27.4.linux-amd64.tar.gz
    curl -fsSL 'https://go.dev/dl/?mode=json&include=all' -o go-releases.json
    python3 -c 'import json; print(next(f["sha256"] for r in json.load(open("go-releases.json")) for f in r["files"] if f["filename"]=="go1.27.4.linux-amd64.tar.gz"))' > go.sha
    curl -fsSLO "https://go.dev/dl/$archive"
    printf '%s  %s\n' "$(cat go.sha)" "$archive" | sha256sum -c -
    tar -xzf "$archive" -C "$setup"
  )
fi
(
  export PATH="$setup/go/bin:$PATH" GOCACHE=$setup/go-cache GOPATH=$setup/gopath
  cd "$root/practice_golang/todo"
  go test -mod=readonly ./...
  go build -mod=readonly -o "$setup/go-todo" .
  mkdir -p "$setup/go-todo-run"
  ln -sfn "$PWD/app" "$setup/go-todo-run/app"
  sed 's/^port = 8080$/port = 3014/' config.ini > "$setup/go-todo-run/config.ini"
)

docker pull mongo:4.4.5

if [[ ! -x $setup/ruby-3.0.2/bin/ruby ]]; then
  mkdir -p "$setup/ruby-build" "$setup/ruby-cache"
  curl -fsSL https://codeload.github.com/rbenv/ruby-build/tar.gz/470bc8e88f3e2e17ec262ed0c4344f9097c10e76 \
    | tar -xz --strip-components=1 -C "$setup/ruby-build"
  curl -fsSLo "$setup/ruby-cache/openssl-1.1.1w.tar.gz" \
    https://github.com/openssl/openssl/releases/download/OpenSSL_1_1_1w/openssl-1.1.1w.tar.gz
  RUBY_BUILD_CACHE_PATH="$setup/ruby-cache" RUBY_BUILD_VENDOR_OPENSSL=1 MAKE_OPTS=-j4 \
    "$setup/ruby-build/bin/ruby-build" 3.0.2 "$setup/ruby-3.0.2"
fi

if [[ ! -f $setup/sqlite/usr/include/sqlite3.h ]]; then
  (
    apt_root=$setup/apt
    mkdir -p "$apt_root/lists/partial" "$apt_root/cache/archives/partial"
    printf '%s\n' 'deb [signed-by=/usr/share/keyrings/debian-archive-keyring.gpg] https://deb.debian.org/debian trixie main' > "$apt_root/sources.list"
    apt_options=(-o "Dir::Etc::sourcelist=$apt_root/sources.list" -o Dir::Etc::sourceparts=- -o "Dir::State::lists=$apt_root/lists" -o "Dir::Cache=$apt_root/cache")
    apt-get "${apt_options[@]}" update
    cd "$scratch"
    apt-get "${apt_options[@]}" download libsqlite3-dev libsqlite3-0
    mkdir -p "$setup/sqlite"
    for deb in ./*.deb; do
      dpkg-deb -x "$deb" "$setup/sqlite"
    done
  )
fi

bash "$root/scripts/install-gems.sh"
