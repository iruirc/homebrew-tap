class Devpin < Formula
  desc "One place per repository for the device every Apple build goes to"
  homepage "https://github.com/iruirc/devpin"
  url "https://github.com/iruirc/devpin/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "8d430c4d337fa0c709d8580c4db16cf85275805c7973a15fe5f5c632c571aa60"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bin/devpin"
  end

  test do
    assert_equal "1.0.0", shell_output("#{bin}/devpin --version").strip
  end
end
