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
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.2/catsync_v0.3.2_darwin_arm64.tar.gz"
      sha256 "799c9c223172ec310d4645daad65590ee670710ec8d8d15dcbabfb222e7f7f73"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.2/catsync_v0.3.2_darwin_amd64.tar.gz"
      sha256 "c0f9555f645ad410a29eed0ff3e941f53a9f6950ecf27a4c2cba02414e060d6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.2/catsync_v0.3.2_linux_arm64.tar.gz"
      sha256 "9dc6e84f0ea5b73fd5f4c3ead9cdbbea238f20c3e63676009c444aa0e8b46c72"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.2/catsync_v0.3.2_linux_amd64.tar.gz"
      sha256 "81d8eaebff98b2c32be33cf3607b36cdd53dece3e284f4096c8e2989fc41456b"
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
