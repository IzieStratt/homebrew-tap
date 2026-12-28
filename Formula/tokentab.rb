class Tokentab < Formula
  desc "Sync local AI coding agent usage to your tokenmaxxing.sh profile"
  homepage "https://github.com/IzieStratt/tokentab"
  url "https://github.com/IzieStratt/tokentab/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "98db2892045fe0de6ced7d4dcb58c5267d8c066d8dc9f98916da5fe5acb3579c"
  license "MIT"

  depends_on "ccusage"
  depends_on "python@3.14"

  def install
    inreplace "tokentab", "/usr/bin/env python3", Formula["python@3.14"].opt_bin/"python3.14"
    bin.install "tokentab"
    fish_completion.install "tokentab.fish"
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
