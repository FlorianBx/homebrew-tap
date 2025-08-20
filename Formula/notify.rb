class Notify < Formula
  desc "Send macOS User Notifications from the command line"
  homepage "https://github.com/florianbx/notify"
  version "0.2.0"
  
  url "https://github.com/florianbx/notify/releases/download/v0.2.0/notify-v0.2.0-darwin.tar.gz"
  sha256 "8d9fe54f995012cce8120360866ca934284dc3059973be7f642a255c09043a51"

  depends_on macos: :ventura
  conflicts_with "terminal-notifier", because: "both provide notification functionality"

  def install
    bin.install "notify"
  end

  def caveats
    <<~EOS
      notify requires macOS 13.0 (Ventura) or later.
        
      Note: This formula conflicts with the legacy terminal-notifier formula.
      If you have the old version installed, run:
        brew uninstall terminal-notifier
    EOS
  end

  test do
    system "#{bin}/notify", "--help"
    assert_match version.to_s, shell_output("#{bin}/notify --version")
  end
end
