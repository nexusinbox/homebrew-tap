class Nexusinbox < Formula
  desc "Connect this computer to a NexusInbox agent"
  homepage "https://github.com/nexusinbox/nexusinbox"
  version "0.9.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.14/nexusinbox-0.9.14-aarch64-apple-darwin.tar.gz"
      sha256 "8adb09faf0efa6f6a40174a7fc68c205f20593f6affeb70e4d467cd169036581"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.14/nexusinbox-0.9.14-x86_64-apple-darwin.tar.gz"
      sha256 "741f8f888ba6a2ca1976f99d60fc4e042cf20195b8d2f325c75e19ee6cd93658"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.14/nexusinbox-0.9.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98ca54ad8e84269726bfdbd73a36f2cfcadcc96f6e65a819c3de7828f1876b95"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.14/nexusinbox-0.9.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62b69c9ee694abdd4a4355b7d2040521d1767f5c78a2199d7fde78e67ba7c574"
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
