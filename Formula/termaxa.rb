class Termaxa < Formula
  desc "Cooperative gate for the shell commands AI coding agents run"
  homepage "https://termaxa.com"
  version "0.26.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.4/termaxa-macos-arm64"
      sha256 "23d985eadee2108eadf86ecdf4e61ddc26511e685a5b3de58fe1aee2df2445aa"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.4/termaxa-macos-x86_64"
      sha256 "c575053b396f15c479116db531bdae92d64fad01f421048226aa94639a1ef080"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.26.4/termaxa-linux-x86_64"
    sha256 "84ca196e283d9d6f3b7af784719b9e3184f55cc2909a7d0f6edc598869481986"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
