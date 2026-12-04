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
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.1/catsync_v0.3.1_darwin_arm64.tar.gz"
      sha256 "5a1b096f5e443d90ada299686fe6f8798c337b16bb0234450eb599b3c9094655"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.1/catsync_v0.3.1_darwin_amd64.tar.gz"
      sha256 "de902083c827c0d7b2311c5ca6153d802931fc23438d53339201d5b507eb4056"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.1/catsync_v0.3.1_linux_arm64.tar.gz"
      sha256 "9266643eb43e27eaf4cf5fc4bfdf741f3fb382b21864ff9f609453f6d67eec7e"
    end
    on_intel do
      url "https://github.com/dotfrankruan/CatSync/releases/download/v0.3.1/catsync_v0.3.1_linux_amd64.tar.gz"
      sha256 "71862a956382d1eb4afc4214c39780b08ecce5bb93654e72ae17a7fa0ea7e89e"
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
