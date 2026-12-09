cask "stamp" do
  version "1.0.1"
  sha256 "416da31a206b963d03808e5677f4b74c36af073ec7791638fa714ec8d37837cc"

  url "https://github.com/finnigja/stamp/releases/download/v#{version}/Stamp-#{version}.app.zip"
  name "Stamp"
  desc "Floating timestamp overlay for screenshots"
  homepage "https://github.com/finnigja/stamp"

  depends_on macos: :ventura

  app "Stamp.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/Stamp.app"],
        writable_paths: ["Stamp.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Preferences/com.stamp.app.plist"
end
