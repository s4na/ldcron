class Ldcron < Formula
  desc "cron形式でlaunchdジョブを管理するmacOS CLIツール"
  homepage "https://github.com/s4na/ldcron"
  version "0.1.31"
  license "MIT"

  on_arm do
    url "https://github.com/s4na/ldcron/releases/download/v#{version}/ldcron-darwin-arm64.tar.gz"
    sha256 "0865538924ee7ed144e06b9118d32cc55e1c12150dd845b257520bc662905200"
  end

  on_intel do
    url "https://github.com/s4na/ldcron/releases/download/v#{version}/ldcron-darwin-amd64.tar.gz"
    sha256 "9d83b6a63b5a9df79c6b8a7970d314d49f9b13f052a9e1e5affc100817e0c22d"
  end

  def install
    on_arm do
      bin.install "ldcron-darwin-arm64" => "ldcron"
    end
    on_intel do
      bin.install "ldcron-darwin-amd64" => "ldcron"
    end
  end

  def post_install
    return unless quiet_system "#{bin}/ldcron", "migrate", "--help"

    system "#{bin}/ldcron", "migrate", "--quiet"
  rescue RuntimeError => e
    opoo "ldcron plist migration did not complete: #{e.message}"
    opoo "Run `ldcron migrate` to retry."
  end

  test do
    # Test that the binary runs and shows help
    assert_match "ldcron", shell_output("#{bin}/ldcron --help")
  end
end
