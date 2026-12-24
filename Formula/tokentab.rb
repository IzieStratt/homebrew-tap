class Tokentab < Formula
  desc "Sync local AI coding agent usage to your tokenmaxxing.sh profile"
  homepage "https://github.com/IzieStratt/tokentab"
  url "https://github.com/IzieStratt/tokentab/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "268cb5684ca9ba82acb2f7976082c222aa96c811b49c729aa22c1500ea5a38af"
  license "MIT"

  depends_on "ccusage"
  depends_on "python@3.14"

  def install
    inreplace "tokentab", "/usr/bin/env python3", Formula["python@3.14"].opt_bin/"python3.14"
    bin.install "tokentab"
  end

  service do
    run [opt_bin/"tokentab", "sync"]
    run_type :interval
    interval 300
    environment_variables PATH: std_service_path_env
    log_path var/"log/tokentab.log"
    error_log_path var/"log/tokentab.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokentab --version")
  end
end
