class Termaxa < Formula
  desc "Stops destructive commands from AI coding agents, with backups you can undo"
  homepage "https://termaxa.com"
  version "0.29.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.29.0/termaxa-macos-arm64"
      sha256 "356f631dfb15fcbbdb3f2623b9d378fc79a0170881e42806650e1e74cddfc70d"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.29.0/termaxa-macos-x86_64"
      sha256 "c4220c044128c26c2fca5f9becd0952036b43b9de7049f687f08066d7f75b5d6"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.29.0/termaxa-linux-x86_64"
    sha256 "6908b502099d6ba738aee2969e6776788f9d81dbb7edd980c00cbd07680f14f1"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
