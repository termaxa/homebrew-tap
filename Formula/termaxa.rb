class Termaxa < Formula
  desc "Stops destructive commands from AI coding agents, with backups you can undo"
  homepage "https://termaxa.com"
  version "0.29.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.29.1/termaxa-macos-arm64"
      sha256 "c45a5e7b8b202d630b313911872d294b8d4569219ebe3f486c43fd477c9379d0"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.29.1/termaxa-macos-x86_64"
      sha256 "58c0d60e6d4531e60a73d12d57db7bee0bd509c30be0e6b9a8eee20fbb3ebebb"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.29.1/termaxa-linux-x86_64"
    sha256 "a5011f1120279aeebd42bc2f0e545d7ddf57ffbd911ed6f9e957317a80c990da"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
