class Steve < Formula
  desc "Press ? at an empty zsh prompt for an inline coding agent"
  homepage "https://github.com/chasebank87/steve"
  url "https://github.com/chasebank87/steve/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "bda028a3b1286a14ed29f92e972cf6937ca457897879e992e719325891a4f6af"
  license "MIT"
  head "https://github.com/chasebank87/steve.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
    pkgshare.install "steve.plugin.zsh"
  end

  def caveats
    <<~EOS
      To turn on the ? key, add this to ~/.zshrc and open a new shell:
        source #{opt_pkgshare}/steve.plugin.zsh

      steve drives an agent CLI you already use. Log in to at least one:
      claude, codex, cursor-agent, agy, pi, opencode or muse.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/steve --version")
    assert_path_exists pkgshare/"steve.plugin.zsh"
  end
end
