class Netmon < Formula
  desc "Network monitoring CLI tool"
  homepage "https://github.com/zzzzseong/netmon"
  version "1.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.1/netmon-darwin-amd64.tar.gz"
      sha256 "564a447f6bebcfd48e8a14fd4f5f4bf8ed66cf73e560fba267679b6db509742f"
    elsif Hardware::CPU.arm?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.1/netmon-darwin-arm64.tar.gz"
      sha256 "6c8dd11c96a8e06e3be4c78ca212403355943867e9cf1320cfa8b715ec87eefb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.1/netmon-linux-amd64.tar.gz"
      sha256 "10304199e4ce12f1315ef8c41015c83d6628daeadaf283541179d31f05ac9806"
    elsif Hardware::CPU.arm?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.1/netmon-linux-arm64.tar.gz"
      sha256 "b0d9ce3a9585114b2a8a0ac0d189a55b78b483e3a239fe63b0434b8689da7299"
    end
  end

  def install
    bin.install "netmon"
    
    # Generate and install shell completions
    generate_completions_from_executable(bin/"netmon", "completion")
  end

  def caveats
    <<~EOS
      zsh completions have been installed to:
        #{HOMEBREW_PREFIX}/share/zsh/site-functions

      To enable shell completion, add the following to your ~/.zshrc:

        if type brew &>/dev/null; then
          FPATH=$(brew --prefix)/share/zsh/site-functions:$FPATH
          autoload -Uz compinit
          compinit
        fi

      Then restart your terminal or run: source ~/.zshrc
    EOS
  end

  test do
    system "#{bin}/netmon", "help"
  end
end
