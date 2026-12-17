class Ldcron < Formula
  desc "cron形式でlaunchdジョブを管理するmacOS CLIツール"
  homepage "https://github.com/s4na/ldcron"
  version "0.1.30"
  license "MIT"

  on_arm do
    url "https://github.com/s4na/ldcron/releases/download/v#{version}/ldcron-darwin-arm64.tar.gz"
    sha256 "abc481ae2b2fc6ab6c1a92c256a705876f676ef281579aa86d7c5696f45c344e"
  end

  on_intel do
    url "https://github.com/s4na/ldcron/releases/download/v#{version}/ldcron-darwin-amd64.tar.gz"
    sha256 "58d9099cd22b3c4ea655d0430d16f1e2dbe231b83c9f791e266d3c0ce9bb3bf6"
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
