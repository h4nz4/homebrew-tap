class Vanitor < Formula
  desc "Fast vanity address generator for Tor v3 onion services (CPU and GPU)"
  homepage "https://github.com/h4nz4/vanitor"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/h4nz4/vanitor/releases/download/v0.2.2/vanitor-v0.2.2-macos-arm64.tar.gz"
      sha256 "555cecabf7f3d99637c7d5d870c4a69467914848a6fed2452db56863807bdc16"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/h4nz4/vanitor/releases/download/v0.2.2/vanitor-v0.2.2-linux-x64.tar.gz"
      sha256 "a2c4999dd13be80c1aea0351c3fbf150e4747a071dba5a3c5d34f92789845003"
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
