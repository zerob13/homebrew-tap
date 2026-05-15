class VibeHauler < Formula
  desc "Local-first cleaner for AI agent clients"
  homepage "https://github.com/zerob13/VibeHauler"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/zerob13/VibeHauler/releases/download/v0.1.0/vhaul-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "523f2b2d8a014c03a8e27143e53264c2176340f9df7ed7c2c3d23e02969789dc"
  else
    url "https://github.com/zerob13/VibeHauler/archive/refs/tags/v0.1.0.tar.gz"
    sha256 "3c2a1c910e79d9f31b1e6b633410b89d2c30d16c4ffdfaff08fff3f9fa453994"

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
    assert_match "vhaul 0.1.0", shell_output("#{bin}/vhaul --version")
    assert_match "Launch the VibeHauler TUI", shell_output("#{bin}/vhaul --help")
  end
end
