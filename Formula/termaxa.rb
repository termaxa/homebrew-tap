class Termaxa < Formula
  desc "Stops destructive commands from AI coding agents, with backups you can undo"
  homepage "https://termaxa.com"
  version "0.30.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.3/termaxa-macos-arm64"
      sha256 "ab2844cd0348542ae50e4647c114c822e8d8a9a88361800739d0f3aab8de0837"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.3/termaxa-macos-x86_64"
      sha256 "965019d418e1838eeff1665ec9e2c019c5e3bb95e2f1b9e1e10d69388deb8981"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.30.3/termaxa-linux-x86_64"
    sha256 "5d3a5a0f3664c60a7361df5c6cf69f80bf8a80aac812cc97bfd82a5ec1088620"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
