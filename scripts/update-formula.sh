#!/usr/bin/env bash
set -euo pipefail

repo="rmc8/gomp-t3"
tag="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
if [[ ! "$tag" =~ ^v[0-9] ]]; then
  echo "unexpected release tag: $tag" >&2
  exit 1
fi
version="${tag#v}"

formula="Formula/gomp-t3.rb"
if grep -q "^  version \"${version}\"$" "$formula"; then
  echo "formula already at $version"
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
gh release download "$tag" --repo "$repo" --pattern checksums.txt --dir "$tmp" --clobber
checksums="$tmp/checksums.txt"

sha_for() {
  local asset="$1"
  local value
  value="$(awk -v asset="$asset" '$2 == asset { print $1 }' "$checksums")"
  if [[ -z "$value" ]]; then
    echo "checksums.txt missing $asset" >&2
    exit 1
  fi
  printf '%s' "$value"
}

base="https://github.com/${repo}/releases/download/${tag}"
darwin_arm_sha="$(sha_for "gomp-t3_${version}_darwin_arm64.tar.gz")"
darwin_amd_sha="$(sha_for "gomp-t3_${version}_darwin_amd64.tar.gz")"
linux_arm_sha="$(sha_for "gomp-t3_${version}_linux_arm64.tar.gz")"
linux_amd_sha="$(sha_for "gomp-t3_${version}_linux_amd64.tar.gz")"

cat > "$formula" <<RUBY
class GompT3 < Formula
  desc "Connects T3 Code to Oh My Pi without code forks"
  homepage "https://github.com/rmc8/gomp-t3"
  version "${version}"
  license "MIT"

  on_macos do
    on_arm do
      url "${base}/gomp-t3_${version}_darwin_arm64.tar.gz"
      sha256 "${darwin_arm_sha}"
    end

    on_intel do
      url "${base}/gomp-t3_${version}_darwin_amd64.tar.gz"
      sha256 "${darwin_amd_sha}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/gomp-t3_${version}_linux_arm64.tar.gz"
      sha256 "${linux_arm_sha}"
    end

    on_intel do
      url "${base}/gomp-t3_${version}_linux_amd64.tar.gz"
      sha256 "${linux_amd_sha}"
    end
  end

  def install
    bin.install "gomp-t3"
  end

  test do
    assert_match "gomp-t3 ${version}", shell_output("#{bin}/gomp-t3 --version")
  end
end
RUBY

cd "$(dirname "$0")/.."
if git diff --quiet -- "$formula"; then
  echo "formula unchanged"
  exit 0
fi
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git add "$formula"
git commit -m "gomp-t3 ${version}"
git push
