# Formula source for the dotfrankruan/homebrew-catsync tap.
#
# Render it from the published SHA256SUMS file:
#   packaging/homebrew/render.sh VERSION dist/release/SHA256SUMS > catsync.rb
# then copy the result into the tap's Formula/catsync.rb. CatSync never
# publishes to the tap itself.
#
# Releases beginning with v0.2.0 ship both binaries in every archive.
class Catsync < Formula
  desc "Parallel, resumable file tree copier over SSH"
  homepage "https://github.com/dotfrankruan/CatSync"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.0/catsync_v0.3.0_darwin_arm64.tar.gz"
      sha256 "7076b96f0bafd41c6a2726c90deb7b670f9db79ea62cef4f146932b9036577af"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.0/catsync_v0.3.0_darwin_amd64.tar.gz"
      sha256 "cfac55f8d8d7a8ac9d16a005595eed7e5e3c0c8b70348783f1b92f6acb11bad3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.0/catsync_v0.3.0_linux_arm64.tar.gz"
      sha256 "c3319c95dd2a8887fa48dfce59c860e72f546233a1bdfede5d4c164f6184504c"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.0/catsync_v0.3.0_linux_amd64.tar.gz"
      sha256 "11e54bc9a4755d8a1e893676e702b12882a364b27b926f28063788125da72c57"
    end
  end

  def install
    # Both binaries ship in every archive from the daemon milestone on. catsyncd is the
    # opt-in one-shot daemon agent; installing it locally never installs or
    # copies anything on remote hosts.
    bin.install "catsync", "catsyncd"
  end

  test do
    assert_match "catsync v#{version}", shell_output("#{bin}/catsync version")
    assert_match "Usage: catsync", shell_output("#{bin}/catsync help")
    assert_match "catsyncd v#{version}", shell_output("#{bin}/catsyncd version")
    assert_match "\"transports\"", shell_output("#{bin}/catsyncd probe --json")
  end
end
