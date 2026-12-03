class Termaxa < Formula
  desc "Cooperative gate for the shell commands AI coding agents run"
  homepage "https://termaxa.com"
  version "0.26.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.2/termaxa-macos-arm64"
      sha256 "e85b0ce3cb96d00de93041b238b731944f754b5b500024353e593683486fc135"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.2/termaxa-macos-x86_64"
      sha256 "42b5147df8ce40b3d37a9fe768f5b5698520aef61daa8e326649fde70a991d78"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.26.2/termaxa-linux-x86_64"
    sha256 "61987ab47ec790a527867742ec7073713418c65bb7c8e013ce2d000d6ed20161"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
