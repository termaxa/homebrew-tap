class Termaxa < Formula
  desc "Stops destructive commands from AI coding agents, with backups you can undo"
  homepage "https://termaxa.com"
  version "0.30.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.2/termaxa-macos-arm64"
      sha256 "09fcbd96902b8b9708dfbd079f6b026b14a3dd299e5a3545bc8d29d60725e63d"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.2/termaxa-macos-x86_64"
      sha256 "d7d233138141823dbe2e79b110c6ed7fb68f99fb19e40552b076229f74d2402a"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.30.2/termaxa-linux-x86_64"
    sha256 "ef0421199094ec35cd27264634a972c15dc53958855d27cc8a7adf618cab1b83"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
