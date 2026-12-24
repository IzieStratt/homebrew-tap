class Tokentab < Formula
  desc "Sync local AI coding agent usage to your tokenmaxxing.sh profile"
  homepage "https://github.com/IzieStratt/tokentab"
  url "https://github.com/IzieStratt/tokentab/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "853be467b44b7c18977864717920a3c4801c6f8aa9c67b485ae6edd9d3f7077e"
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
