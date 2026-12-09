cask "pad" do
  version "1.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/finnigja/pad/releases/download/v#{version}/Pad-#{version}.app.zip"
  name "Pad"
  desc "Basic text scratchpad that persists across restarts"
  homepage "https://github.com/finnigja/pad"

  depends_on macos: ">= :ventura"

  app "Pad.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Pad.app"]
  end

  zap trash: [
    "~/Library/Application Support/Pad",
    "~/Library/Preferences/com.pad.app.plist",
  ]
end
