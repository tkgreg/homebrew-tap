cask "dotclock" do
  version "1.0.0"
  sha256 "b809b8a205e2f20fe7eef3c8d500ed5c5a989371f4622b0a1ebfd8e20e83a27a"

  url "https://github.com/tkgreg/wclock/releases/download/v#{version}/Dotclock-#{version}.zip"
  name "Dotclock"
  desc "World clock with daylight, weather and a meeting planner"
  homepage "https://github.com/tkgreg/wclock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Dotclock.app"
  binary "#{appdir}/Dotclock.app/Contents/MacOS/dotclock-engine", target: "dotclock"

  uninstall quit: "app.dotclock"

  zap trash: [
    "~/.config/dotclock",
    "~/Library/Application Support/app.dotclock",
    "~/Library/Containers/app.dotclock.widget",
    "~/Library/Preferences/app.dotclock.plist",
    "~/Library/Saved Application State/app.dotclock.savedState",
  ]
end
