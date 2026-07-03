class Macdrag < Formula
  desc "Tiny native macOS drag source for the terminal (yazi, lf, nnn)"
  homepage "https://github.com/KarlRombauts/macdrag"
  url "https://github.com/KarlRombauts/macdrag/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "07bfb4e2585e00914f6130579ad3011d6d500a2f9a1b06198d1e4cfe3aa65866"
  license "MIT"

  depends_on :macos
  depends_on xcode: :build

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/macdrag"
  end

  test do
    assert_match "no existing files", shell_output("#{bin}/macdrag 2>&1", 1)
  end
end
