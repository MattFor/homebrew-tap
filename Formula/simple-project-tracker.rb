class SimpleProjectTracker < Formula
  include Language::Python::Virtualenv

  desc "Command-line tracker for your projects, their status and notes"
  homepage "https://github.com/MattFor/simple-project-tracker"
  url "https://github.com/MattFor/simple-project-tracker/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "f28c8549f2d65ecb7e64cff0142ff663a4d7a0e12b2f63bcdd13617e4547cbbf"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources

    man1.install "man/tracker.1"
    man1.install_symlink "tracker.1" => "t.1"
    bash_completion.install "tracker/share/completion.bash" => "tracker"
    bash_completion.install_symlink "tracker" => "t"
    fish_completion.install "tracker/share/completion.fish" => "tracker.fish"
  end

  test do
    ENV["TRACKER_DATA"] = testpath/"data.json"
    ENV["TRACKER_TODOS"] = testpath/"todos.json"
    assert_match version.to_s, shell_output("#{bin}/tracker version")
  end
end
