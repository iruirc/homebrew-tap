class Devpin < Formula
  desc "One place per repository for the device every Apple build goes to"
  homepage "https://github.com/iruirc/devpin"
  url "https://github.com/iruirc/devpin/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "0202414079ca15fc6fdd2e26b3390c2e5c4495f8c63c6627ea9b6d333113849f"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bin/devpin"
  end

  test do
    assert_equal "1.0.0", shell_output("#{bin}/devpin --version").strip
  end
end
