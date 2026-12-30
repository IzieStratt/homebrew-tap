class FnSwitch < Formula
  desc "Turns on the standard function keys toggle while chosen apps are open"
  homepage "https://github.com/IzieStratt/fn-switch"
  url "https://github.com/IzieStratt/fn-switch/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "f8ad33a5e86e0ccd5af2ff19db474d7845bc1b6632dd26ab175b5a2508bc59e4"
  license "AGPL-3.0-only"

  depends_on macos: :ventura

  def install
    system "./build.sh"
    prefix.install "build/FnSwitch.app"
    (bin/"fnswitch").write <<~SH
      #!/bin/sh
      exec "#{opt_prefix}/FnSwitch.app/Contents/MacOS/FnSwitch" "$@"
    SH
  end

  service do
    run [opt_prefix/"FnSwitch.app/Contents/MacOS/FnSwitch"]
    keep_alive successful_exit: false
    process_type :interactive
    log_path var/"log/fn-switch.log"
    error_log_path var/"log/fn-switch.log"
  end

  def caveats
    <<~EOS
      Start it now and at every login:
        brew services start fn-switch
      Rules are in ~/.config/fnswitch/config.json.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fnswitch --version")
  end
end
