cask "plodo" do
  version "2.0.18"
  sha256 "2a4e53be163955c8a2d51ec3537ff17f8dfadafd0a6973cf420ed029a880032b"

  url "https://github.com/plodo-io/plodo/releases/download/v#{version}/plodo-macos-aarch64.dmg"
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
