class Termaxa < Formula
  desc "Cooperative gate for the shell commands AI coding agents run"
  homepage "https://termaxa.com"
  version "0.26.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.0/termaxa-macos-arm64"
      sha256 "f28d717c245bc3c25d326d6bd5825e27c82bf9e0362d5ca859e4c871966bd0b2"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.0/termaxa-macos-x86_64"
      sha256 "eba1dc5102b720fe8cad454aec480263f4df60f31a0d4db4e90bdd99be2b47c5"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.26.0/termaxa-linux-x86_64"
    sha256 "0269890b5baa5c15727041985e43bfb0f9e917f8e75d0f97438ca52918089a4e"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
