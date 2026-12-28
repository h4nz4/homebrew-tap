class Vanitor < Formula
  desc "Fast vanity address generator for Tor v3 onion services (CPU and GPU)"
  homepage "https://github.com/h4nz4/vanitor"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/h4nz4/vanitor/releases/download/v0.2.3/vanitor-v0.2.3-macos-arm64.tar.gz"
      sha256 "e2d82062334ff87457c8ba889172fa032a771136c60510763263b02c543bee78"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/h4nz4/vanitor/releases/download/v0.2.3/vanitor-v0.2.3-linux-x64.tar.gz"
      sha256 "c3c9b1785160b5a5fd06a338c413828d68d9ce582a86c0e531e5c9550e626354"
    end
  end

  def install
    bin.install "vanitor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vanitor -V")
    system bin/"vanitor", "-q", "-n", "1", "-d", testpath/"keys", "ab"
    assert_predicate Dir[testpath/"keys/ab*.onion/hs_ed25519_secret_key"].first, :present?
  end
end
