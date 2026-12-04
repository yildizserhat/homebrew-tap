cask "kettle" do
  version "1.0.0"
  sha256 "f0c1cb90a2c5e5dccdc7b39784d8b2375cb624b8e107850b692e4a59d3dba46b"

  url "https://github.com/yildizserhat/kettle-macos/releases/download/v#{version}/Kettle-#{version}.zip"
  name "Kettle"
  desc "Menu bar app that runs scheduled AI CLI prompts and keeps the Mac awake"
  homepage "https://github.com/yildizserhat/kettle-macos"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Kettle.app"

  uninstall quit: "com.serhat.kettle"

  zap trash: "~/Library/Application Support/Kettle"
end
