#!/bin/sh
# Licensed to the Apache Software Foundation (ASF) under one or more
# contributor license agreements. See the NOTICE file distributed with
# this work for additional information regarding copyright ownership.
# The ASF licenses this file to You under the Apache License, Version 2.0
# (the "License"). You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Exercise the Unix wrapper against an isolated distribution cache.
set -eu
shell=$(command -v "${1:-sh}")
dir=$(mktemp -d "${TMPDIR:-/tmp}/wrapper.XXXXXXXX")
trap 'rm -rf "$dir"' EXIT
mkdir -p "$dir/.mvn/wrapper" "$dir/tools"
cp "$(dirname "$0")/../../mvnw" "$dir/mvnw"
for tool in uname dirname basename tr; do
  ln -s "$(command -v "$tool")" "$dir/tools/$tool"
done

# The cache directory is the hexadecimal Java String hash of this file URL.
url=file:///offline/apache-maven-3.9.9-bin.zip
bin="$dir/.m2/wrapper/dists/apache-maven-3.9.9/a1579a72/bin"
mkdir -p "$bin"
cat > "$bin/mvn" <<'EOF'
#!/bin/sh
[ "$#" = 2 ] && [ "$1" = "-o" ] && [ "$2" = "two words" ] || exit 2
echo cached
EOF
chmod +x "$bin/mvn"
props="$dir/.mvn/wrapper/maven-wrapper.properties"

wrapper() {
  env -i HOME="$dir" PATH="$dir/tools" "$shell" "$dir/mvnw" -o "two words"
}

for ending in '\n' '\r\n' ''; do
  printf 'wrapperVersion=3.3.4\ndistributionUrl=%s%b' "$url" "$ending" > "$props"
  [ "$(wrapper)" = cached ] || exit 1
done

# A final value overrides an earlier value, including when it is empty.
printf 'distributionUrl=unused\ndistributionUrl=%s' "$url" > "$props"
[ "$(wrapper)" = cached ] || exit 1
for invalid in 'wrapperVersion=3.3.4' "distributionUrl=$url\ndistributionUrl=" ''; do
  printf '%b' "$invalid" > "$props"
  if wrapper > "$dir/out" 2> "$dir/err"; then
    echo 'Expected missing or empty distributionUrl to fail' >&2
    exit 1
  fi
  grep -q 'cannot read distributionUrl property' "$dir/err"
done
# Editors may pad keys or insert blanks around the equals sign.
for ending in '\n' '\r\n' ''; do
  printf '\tdistributionUrl \t=\t %s%b' "$url" "$ending" > "$props"
  [ "$(wrapper)" = cached ] || exit 1
done
# A blank inside the name must not turn an unrelated property into an override.
printf 'distributionUrl=%s\ndistribution Url=other\n' "$url" > "$props"
[ "$(wrapper)" = cached ] || exit 1
# Properties.store quotes punctuation in URL values, including the scheme colon.
for ending in '\n' '\r\n' ''; do
  printf '%s%b' 'distributionUrl=file\:///offline/apache-maven-3.9.9-bin.zip' "$ending" > "$props"
  if [ "$(wrapper)" != cached ]; then
    echo 'FAIL stored distribution URL' >&2
    exit 1
  fi
done
echo 'PASS 14 wrapper property cases'
