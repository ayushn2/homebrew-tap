class Coalesce < Formula
  desc "Bitcoin-native distributed settlement network"
  homepage "https://github.com/ayushn2/coalesce-releases"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.20/coalesce-node-darwin-arm64"
      sha256 "536460e3186659d86b18fd6aff95210b8564d1eebc96517154ed0f70a1367a01"
    else
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.20/coalesce-node-darwin-amd64"
      sha256 "8be19ffc3821ef6a4a07982085ca6c9cd3766d7090e83992273d09a49cddff8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.20/coalesce-node-linux-arm64"
      sha256 "aee42357c59ba669e50ae613540840a8e490983507b5012d657d499e48d9406b"
    else
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.20/coalesce-node-linux-amd64"
      sha256 "4027af4bdf9f72001638cf94426b7c00ad3b34915451539f6ae3e77d8e21fee6"
    end
  end

  def install
    bin.install Dir["coalesce-node*"].first => "coalesce-node"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coalesce-node version")
  end
end
