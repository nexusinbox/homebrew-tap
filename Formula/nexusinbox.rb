class Nexusinbox < Formula
  desc "Connect this computer to a NexusInbox agent"
  homepage "https://github.com/nexusinbox/nexusinbox"
  version "0.9.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.15/nexusinbox-0.9.15-aarch64-apple-darwin.tar.gz"
      sha256 "e93a984ad34d887b9b0b3460bef3863e57a0bc3b5c1db1f52d4594fa051c9864"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.15/nexusinbox-0.9.15-x86_64-apple-darwin.tar.gz"
      sha256 "d2bc28aab4986df8f0fb5b4ba06587489664050bccb4d4bef512723e1453c885"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.15/nexusinbox-0.9.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75f07abc60e8f3ccba07c5f906c27830993c62b8d77e6c74d241ce30d3f0a53d"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.15/nexusinbox-0.9.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "494f48032ad862e73712370120b3ae04d9a4bf3ad2644b7a3a0776c939f7464c"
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
