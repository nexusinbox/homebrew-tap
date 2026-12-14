class Nexusinbox < Formula
  desc "Connect this computer to a NexusInbox agent"
  homepage "https://github.com/nexusinbox/nexusinbox"
  version "0.9.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.12/nexusinbox-0.9.12-aarch64-apple-darwin.tar.gz"
      sha256 "b96346ad1b6a36e00365d8b1e8d20c05960a765b96e933d105ce417939bb837c"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.12/nexusinbox-0.9.12-x86_64-apple-darwin.tar.gz"
      sha256 "9fc353fac630813ac7b959712832bfd2c3b92d5ffeb6d7104e5b1caf38f21b4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.12/nexusinbox-0.9.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6bb93f114114563e02d7d1719261762cffa07fd94e2c2e71324cd8f0c686d6e"
    end
    on_intel do
      url "https://github.com/nexusinbox/nexusinbox/releases/download/v0.9.12/nexusinbox-0.9.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfc34a5fc8c7bdf0999dcf082c2a36fe8f5015eb4871398fc66f984be0105f9c"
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
