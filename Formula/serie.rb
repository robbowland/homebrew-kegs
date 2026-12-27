class Serie < Formula
  desc "Rich git commit graph in your terminal"
  homepage "https://github.com/robbowland/serie"
  url "https://github.com/robbowland/serie.git",
      branch: "master",
      revision: "6ce808a807c8e5d928138ac39d3cfc0b38397239"
  version "0.11.3-rb1"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "serie 0.11.3", shell_output("#{bin}/serie --version")
  end
end
