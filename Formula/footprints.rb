# Homebrew formula for Footprints 0.5.0, for Formula/footprints.rb in the zaccesss/homebrew-tap
# repository. Each SHA256_ placeholder is the sum from the matching .sha256 file attached to the
# v0.5.0 release; packaging/fill-checksums.sh fills them in. The release workflow moves a copy to
# each new tag's version before filling it, so the version here can lag behind the latest release.
class Footprints < Formula
  desc "See and undo what AI agents do on your machine"
  homepage "https://github.com/zaccesss/footprints"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.0/footprints-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "5b6b05c6b00ecabc736a96d172fd9653c1e07ad136089d2ef0ecc22193f32dc7"
    end
    on_intel do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.0/footprints-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "6c798f7b1cc1479d42783767b11eb1a643096e92e5223d6bfc75ae4346864f5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.0/footprints-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a72f1c6a31ee816d79e48c023413896b8d4155176ba70bd18dfa0dd6e49fdf8"
    end
    on_intel do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.0/footprints-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "471e73124d1f61862564d66655bfb5b33f9cb846884cf087ad09211485cbb3b4"
    end
  end

  def install
    bin.install "footprints"
    doc.install "README.md", "CHANGELOG.md", "ACCESSIBILITY.md", "NOTICE"
  end

  test do
    assert_match "footprints #{version}", shell_output("#{bin}/footprints --version")
    ENV["FOOTPRINTS_HOME"] = testpath/"ledger"
    (testpath/"work").mkpath
    system bin/"footprints", "run", "--dir", testpath/"work", "--", "sh", "-c", "echo hi > made.txt"
    assert_match "file_create", shell_output("#{bin}/footprints log")
  end
end
