class Coalesce < Formula
  desc "Bitcoin-native distributed settlement network"
  homepage "https://github.com/ayushn2/coalesce-releases"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.21/coalesce-node-darwin-arm64"
      sha256 "7b7b9b9cbac1126d6172bb5b197173972574efdab41995e0ab080bc940d40d5e"
    else
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.21/coalesce-node-darwin-amd64"
      sha256 "c67e2a265c37c107f6188b7a7ba119696b634b5d8fefbc07004145f2650a8542"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.21/coalesce-node-linux-arm64"
      sha256 "ee92e7e5871a7f7c8f8ad35eac762878679eb835eca62b3e2f6a295f337f9046"
    else
      url "https://github.com/ayushn2/coalesce-releases/releases/download/v0.1.21/coalesce-node-linux-amd64"
      sha256 "0e74cae78b1134e2fd211503d679f4faca5a2e9f9327a11630a672792c97bb04"
    end
  end

  def install
    bin.install Dir["coalesce-node*"].first => "coalesce-node"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coalesce-node version")
  end
end
