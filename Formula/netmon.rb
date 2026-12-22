class Netmon < Formula
  desc "Network monitoring CLI tool"
  homepage "https://github.com/zzzzseong/netmon"
  version "1.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.0/netmon-darwin-amd64.tar.gz"
      sha256 "15f3b1ffaea23549f18f67bee956d0315d7006a3e7ff0eb8927eacca71089ac2"
    elsif Hardware::CPU.arm?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.0/netmon-darwin-arm64.tar.gz"
      sha256 "73d6f0c406c8b821f87c2b2043496fed1f42bac7ca4677a43f13b8d423ad0b13"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.0/netmon-linux-amd64.tar.gz"
      sha256 "3a2d11d1690ca274100de5dd13f38416e9113469872572799c4cbcc0727205ec"
    elsif Hardware::CPU.arm?
      url "https://github.com/zzzzseong/netmon/releases/download/v1.8.0/netmon-linux-arm64.tar.gz"
      sha256 "059afc9039634f4c9af5c38ffadb2a8b142b7539d92826c3d72d99df6cc73360"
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
