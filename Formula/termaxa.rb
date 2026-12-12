class Termaxa < Formula
  desc "Cooperative gate for the shell commands AI coding agents run"
  homepage "https://termaxa.com"
  version "0.27.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.27.0/termaxa-macos-arm64"
      sha256 "66d7cc501bf09cf8d7d09e63c577566cfc448e1a58894a123e8c19bdc635d3af"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.27.0/termaxa-macos-x86_64"
      sha256 "16d72652cf7ea86cb6aecb0059b1c72f45e6aa9f7ec4c531b125da1afcb4c170"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.27.0/termaxa-linux-x86_64"
    sha256 "aaa512368431ba75398b36f344784287fa5f04944fbbef067e8b2e2a17edffbc"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
