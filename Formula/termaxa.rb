class Termaxa < Formula
  desc "Cooperative gate for the shell commands AI coding agents run"
  homepage "https://termaxa.com"
  version "0.26.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.1/termaxa-macos-arm64"
      sha256 "13d152bc565ecfcfe3d7f4bf795f8ff7851e62d84bf3bbdf900fd0cfa4765019"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.1/termaxa-macos-x86_64"
      sha256 "81a460cf1a641c62f444845363bc85138c904ee827fd0862cb44f2a5902fd41d"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.26.1/termaxa-linux-x86_64"
    sha256 "c456d50b46f409c2380f0709e5ce27cfc4f551ac83d92fdb6cbaee2f5739ac17"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
