class VibeHauler < Formula
  desc "Local-first cleaner for AI agent clients"
  homepage "https://github.com/zerob13/VibeHauler"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/zerob13/VibeHauler/releases/download/v0.2.0/vhaul-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "81aa0c42465c0ddddd8302de6127e6baa87d1ec38a7b9a9ac8c4ad9c87e4cde6"
  else
    url "https://github.com/zerob13/VibeHauler/archive/refs/tags/v0.2.0.tar.gz"
    sha256 "3ab7512c74a77ff9a39ac8ac236cc71d6817b36013ffe9a00b0b45befaea337e"

    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "vhaul"
    else
      system "cargo", "install", *std_cargo_args(path: "crates/vibe-hauler")
    end
  end

  test do
    assert_match "vhaul 0.2.0", shell_output("#{bin}/vhaul --version")
    assert_match "Launch the VibeHauler TUI", shell_output("#{bin}/vhaul --help")
  end
end
