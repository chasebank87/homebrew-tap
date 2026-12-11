class Pourover < Formula
  desc "Declarative Homebrew, dotfiles and configuration management for macOS"
  homepage "https://github.com/chasebank87/PourOver"
  url "https://github.com/chasebank87/PourOver/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "7069db7dadc7f37dc5201d15c1cc85d586410a3309ec81ecc03d5f11697d4bf5"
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
