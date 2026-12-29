# Homebrew formula for Footprints 0.5.1, for Formula/footprints.rb in the zaccesss/homebrew-tap
# repository. Each SHA256_ placeholder is the sum from the matching .sha256 file attached to the
# v0.5.1 release; packaging/fill-checksums.sh fills them in. The release workflow moves a copy to
# each new tag's version before filling it, so the version here can lag behind the latest release.
class Footprints < Formula
  desc "See and undo what AI agents do on your machine"
  homepage "https://github.com/zaccesss/footprints"
  version "0.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.1/footprints-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "4da4aed256f4dcb1ef90be814c9869c1954554eee291910b0efc7e325c197897"
    end
    on_intel do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.1/footprints-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "daa6556275b2a1fc71a0d417960fb935414a40a6343d6c1fe986d8a5d042d14c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.1/footprints-v0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf83efe99d97104d248e41af680fc599be37f7f6d457ae87d32b944b4d66f982"
    end
    on_intel do
      url "https://github.com/zaccesss/footprints/releases/download/v0.5.1/footprints-v0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6bc94e54a77ee91c988bd1f3842c8f04e47e6ba19d64381a7d5e33ae9d6ecac"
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
