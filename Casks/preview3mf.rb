cask "preview3mf" do
  version "1.2.3"
  sha256 "82718dc3f367b2df4c5cfb0b130c8a5e5af901653715ca4477852191cd20fe09"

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
