class Sublet < Formula
  desc "Disposable storage for AI agents that cleans itself up when idle"
  homepage "https://github.com/chasebank87/sublet"
  url "https://github.com/chasebank87/sublet/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "3811c26d27aed7939d0aff38ebcdd5aa0cabf7b55ec8e0302bf0361afbbf3b7a"
  license "MIT"
  head "https://github.com/chasebank87/sublet.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Nothing is deleted until you turn on scheduled cleanup:
        sublet service install

      To add the rule to your agent files, which asks before each change:
        sublet setup

      Before you uninstall, run:
        sublet service uninstall
    EOS
  end

  test do
    ENV["SUBLET_HOME"] = testpath/"home"
    path = Pathname(shell_output("#{bin}/sublet lease --idle 2d 2>/dev/null").chomp)
    assert_path_exists path
    assert_match path.basename.to_s, shell_output("#{bin}/sublet list")
  end
end
