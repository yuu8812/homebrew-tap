class Ezclip < Formula
  desc "Named clipboard history for coding agents on macOS"
  homepage "https://ezclip.dev"
  url "https://github.com/yuu8812/ezclip/releases/download/v0.1.0/ezclip-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "bd63a4179ab64c6b75d5dc7262df813e9f3e3887904e3e6852feac424da98006"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    system "make", "ezclip", "CC=#{ENV.cc}", "CFLAGS=-Oz -flto -mcpu=apple-m1", "VERSION=0.1.0"
    bin.install "ezclip"
    man1.install "man/ezclip.1"
    pkgshare.install "vendor/utf8_range/LICENSE" => "LICENSE.utf8_range"
  end

  test do
    ENV["HOME"] = testpath.to_s
    assert_equal "ezclip 0.1.0", shell_output("#{bin}/ezclip --version").strip
    assert_equal "2592000000", shell_output("#{bin}/ezclip ttl").strip
    system bin/"ezclip", "set", "--no-copy", "handoff", "Bug fixed."
    assert_equal "Bug fixed.", shell_output("#{bin}/ezclip get handoff")
    assert_equal "60000", shell_output("#{bin}/ezclip ttl 60000").strip
    system bin/"ezclip", "purge", "--yes"
    refute (testpath/".local/share/ezclip").exist?
  end
end
