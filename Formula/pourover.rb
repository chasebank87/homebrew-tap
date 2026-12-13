class Pourover < Formula
  desc "Declarative Homebrew, dotfiles and configuration management for macOS"
  homepage "https://github.com/chasebank87/PourOver"
  url "https://github.com/chasebank87/PourOver/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "50ed708a439e08f9a2a34dccd94cc9d3c8931497ffb9b1717926153286de5635"
  license "MIT"
  head "https://github.com/chasebank87/PourOver.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build
  depends_on :macos

  def install
    ldflags = %W[
      -s -w
      -X github.com/chasebank87/PourOver/internal/version.Version=#{version}
      -X github.com/chasebank87/PourOver/internal/version.Commit=brew
    ]
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags:), "./cmd/pourover"
    bin.install_symlink "pourover" => "pour"
  end

  def caveats
    <<~EOS
      To get started:
        pour init
        pour doctor
        pour plan

      Homebrew manages the pourover binary. Upgrade it with:
        brew upgrade pourover
    EOS
  end

  test do
    assert_match "pourover version #{version} (brew)", shell_output("#{bin}/pourover --version")
    assert_match "pourover version #{version} (brew)", shell_output("#{bin}/pour --version")
  end
end
