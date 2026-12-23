class Whereami < Formula
  desc "Get your current location from the command-line using native OS APIs"
  homepage "https://github.com/georgemandis/whereami"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/georgemandis/whereami/releases/download/v0.5.0/whereami-v0.5.0-macos-aarch64.tar.gz"
      sha256 "442a7477e9b7441d1abc35e51853a7ae09418dc88ab3ad2769a5a42eed4becc5"
    else
      url "https://github.com/georgemandis/whereami/releases/download/v0.5.0/whereami-v0.5.0-macos-x86_64.tar.gz"
      sha256 "210fbd09ada0a0a3fad56d80d944c963e4e425301e7c30a822f042f47d134830"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/georgemandis/whereami/releases/download/v0.5.0/whereami-v0.5.0-linux-aarch64.tar.gz"
      sha256 "fb5143c35e08c39a794eb3322268dfcadd7026e8d3d9b0f2245781506a29dce2"
    else
      url "https://github.com/georgemandis/whereami/releases/download/v0.5.0/whereami-v0.5.0-linux-x86_64.tar.gz"
      sha256 "accd9508e5e650b4c93f5d036ec1cdd669bd51cb03e45f028027493192221bc6"
    end
  end

  def install
    if OS.mac?
      prefix.install "whereami.app"
      bin.install_symlink prefix/"whereami.app/Contents/MacOS/whereami" => "whereami"
    else
      bin.install "whereami"
    end

    generate_completions_from_executable(bin/"whereami", "completions")
  end

  test do
    assert_match "Usage: whereami", shell_output("#{bin}/whereami --help")
  end
end
