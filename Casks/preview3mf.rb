cask "preview3mf" do
  version "1.2.1"
  sha256 "b4dfa521c768cdd730d240bd88c7866df52a70a6ce394afe75babd23570da8bf"

  url "https://github.com/cavoco/Preview3MF/releases/download/v#{version}/Preview3MF-v#{version}-universal.zip"
  name "Preview3MF"
  desc "Quick Look previews and Finder thumbnails for 3MF and G-code files"
  homepage "https://cavoco.github.io/Preview3MF/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself through Sparkle.
  auto_updates true
  depends_on macos: :ventura

  app "Preview3MF.app"

  zap trash: [
    "~/Library/Caches/com.preview3mf.Preview3MF",
    "~/Library/Containers/com.preview3mf.Preview3MF.PreviewExtension",
    "~/Library/Containers/com.preview3mf.Preview3MF.ThumbnailExtension",
    "~/Library/Group Containers/XPBX8CKBGU.com.preview3mf",
    "~/Library/HTTPStorages/com.preview3mf.Preview3MF",
    "~/Library/Preferences/com.preview3mf.Preview3MF.plist",
    "~/Library/Saved Application State/com.preview3mf.Preview3MF.savedState",
  ]
end
