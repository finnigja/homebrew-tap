cask "pad" do
  version "1.0.0"
  sha256 "11b9f096eeab54d9a52b3a13e42311eb590bc6b511170940c11fbc90012d0c39"

  url "https://github.com/finnigja/pad/releases/download/v#{version}/Pad-#{version}.app.zip"
  name "Pad"
  desc "Basic text scratchpad that persists across restarts"
  homepage "https://github.com/finnigja/pad"

  depends_on macos: :ventura

  app "Pad.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/Pad.app"],
        writable_paths: ["Pad.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/Pad",
    "~/Library/Preferences/com.pad.app.plist",
  ]
end
