class Vigil < Formula
  desc "macOS security monitor TUI — network monitoring, IOC scanning, and system security checks"
  homepage "https://github.com/smkly/vigil"
  url "https://github.com/smkly/vigil.git", tag: "v0.1.0"
  license "MIT"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "-o", bin/"vigil", "."
  end

  test do
    assert_match "vigil", shell_output("#{bin}/vigil --help 2>&1", 1)
  end
end
