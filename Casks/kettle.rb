cask "kettle" do
  version "1.0.1"
  sha256 "919f43371cbe884255ca0b86d9ee2c1b82ff3be77c49a72769375cb2e95614ae"

  url "https://github.com/yildizserhat/kettle-macos/releases/download/v#{version}/Kettle-#{version}.zip"
  name "Kettle"
  desc "Menu bar app that runs scheduled AI CLI prompts and keeps the Mac awake"
  homepage "https://github.com/yildizserhat/kettle-macos"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Kettle.app"

  uninstall quit: "com.serhat.kettle"

  zap trash: "~/Library/Application Support/Kettle"
end
