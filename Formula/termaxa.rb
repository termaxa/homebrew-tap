class Termaxa < Formula
  desc "Stops destructive commands from AI coding agents, with backups you can undo"
  homepage "https://termaxa.com"
  version "0.30.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.1/termaxa-macos-arm64"
      sha256 "a4cfdfbea7fb96f9c47dfd076e79aee49a45e8399cb61be1c21eaee7f096244a"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.1/termaxa-macos-x86_64"
      sha256 "d23eb6cbe4c73582a3dc7eb5d6917cd1bd34a4bc33807760850edcbf686558dc"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.30.1/termaxa-linux-x86_64"
    sha256 "ea8aced6da1938719e4fd22222483c9619cb04097e553e3916a6291be629a60a"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
