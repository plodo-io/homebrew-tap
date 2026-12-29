cask "plodo" do
  version "2.0.17"
  sha256 "fb099498a671f014e2e60b55fcbc93c3f73f8c236bf3b78b4e7a7680f266df82"

  url "https://github.com/plodo-io/plodo/releases/download/v#{version}/plodo-macos-aarch64.dmg",
      verified: "github.com/plodo-io/plodo/"
  name "plodo"
  desc "Audience emoji reactions floating over your slides"
  homepage "https://www.plodo.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "plodo.app"

  uninstall quit: "io.plodo.presenter"

  zap trash: [
    "~/.local/share/plodo-presenter",
    "~/Library/Application Support/io.plodo.presenter",
    "~/Library/Caches/io.plodo.presenter",
    "~/Library/WebKit/plodo-presenter",
  ]
end
