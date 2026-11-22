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
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.2.0/catsync_v0.2.0_darwin_arm64.tar.gz"
      sha256 "60df7aac191a8df451a14b7272d75ed00e199ab472eb08bf9c57a7e566a305fb"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.2.0/catsync_v0.2.0_darwin_amd64.tar.gz"
      sha256 "7f19ac3ab798c407e84f0c48575484bca98afd30b957c85373c5b043b585b148"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.2.0/catsync_v0.2.0_linux_arm64.tar.gz"
      sha256 "c17b83c3f16a06cba5e328676ccedd67dfb3176a645a19ecc9d02fca64b7af8b"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.2.0/catsync_v0.2.0_linux_amd64.tar.gz"
      sha256 "6ceed8f251e407e09443df6b41d0fa59adbaafbfca27ef98550cacb053f96ba8"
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
