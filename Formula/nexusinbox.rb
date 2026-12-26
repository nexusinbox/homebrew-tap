class Nexusinbox < Formula
  desc "Connect this computer to a NexusInbox agent"
  homepage "https://github.com/nexusinbox/nexusinbox"
  version "0.9.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.13/nexusinbox-0.9.13-aarch64-apple-darwin.tar.gz"
      sha256 "98a7ca8cdeca6e89709973eff5a177e0a789a108d9d13ac54f87708d78a461e0"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.13/nexusinbox-0.9.13-x86_64-apple-darwin.tar.gz"
      sha256 "2e92a6c1c3bf33dd49d263762811a11f2d597611617b48dfd21ee2a53fc34749"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.13/nexusinbox-0.9.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20a7c5f6c105bca4c8421afbd62dc69e3045864d8f02a249beb9f9d65eff48c6"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.13/nexusinbox-0.9.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cdb1d3db8cd7b36b44fabff3971178dd2872c349a2e8badc0b9e817e7afdc8a7"
    end
  end

  def install
    # nexusinbox finds the signer and the gateway beside itself.
    bin.install "nexusinbox", "nexusinbox-signer", "nexusinbox-gateway"
  end

  test do
    assert_match "nexusinbox connect", shell_output("#{bin}/nexusinbox 2>&1", 1)
    assert_match "Signer Daemon", shell_output("#{bin}/nexusinbox-signer --help")
  end
end
