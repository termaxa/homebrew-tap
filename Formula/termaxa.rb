class Termaxa < Formula
  desc "Cooperative gate for the shell commands AI coding agents run"
  homepage "https://termaxa.com"
  version "0.28.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.28.0/termaxa-macos-arm64"
      sha256 "6b82744308cb482e925abe31d1a562fd507bfc6b994674b348e541385fe77cc1"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.28.0/termaxa-macos-x86_64"
      sha256 "5dda12e2792de42c7917333d84520f719cd112617f42b963fe26791037d74118"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.28.0/termaxa-linux-x86_64"
    sha256 "6dab05e485810144e2c3fff16871b30147e04b24b729c8be3cc9661ac6a4b84a"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
