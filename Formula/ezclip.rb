class Ezclip < Formula
  desc "Named clipboard history for coding agents on macOS"
  homepage "https://ezclip.dev"
  url "https://github.com/yuu8812/ezclip/releases/download/v0.1.1/ezclip-0.1.1.tar.gz"
  version "0.1.1"
  sha256 "ddfe9eaaa154687425bff8d0b40cfaec957b8661d5a2c6e1c0310c2f00ff8caf"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    system "make", "ezclip", "CC=#{ENV.cc}", "CFLAGS=-Oz -flto -mcpu=apple-m1", "VERSION=0.1.1"
    bin.install "ezclip"
    man1.install "man/ezclip.1"
    pkgshare.install "vendor/utf8_range/LICENSE" => "LICENSE.utf8_range"
  end

  test do
    ENV["HOME"] = testpath.to_s
    assert_equal "ezclip 0.1.1", shell_output("#{bin}/ezclip --version").strip
    assert_equal "2592000000", shell_output("#{bin}/ezclip ttl").strip
    system bin/"ezclip", "set", "--no-copy", "handoff", "Bug fixed."
    assert_equal "Bug fixed.", shell_output("#{bin}/ezclip get handoff")
    assert_equal "60000", shell_output("#{bin}/ezclip ttl 60000").strip
    system bin/"ezclip", "purge", "--yes"
    refute (testpath/".local/share/ezclip").exist?
  end
end
