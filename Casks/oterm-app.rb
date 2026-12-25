cask "oterm-app" do
  version "1.0.2"
  sha256 "d333e6be4cf89a21150c229b6ca1a1b567af67e200aa9eea54c9fd041fea37d6"

  url "https://dl.oterm.net/dl/oterm/#{version}/macos-universal?fmt=zip"
  name "oterm"
  desc "Terminal with notes, saved commands, git and SSH tools built in"
  homepage "https://oterm.net/"

  livecheck do
    url "https://dl.oterm.net/api/v1/oterm/releases"
    strategy :json do |json|
      json.dig("data", "versions")&.filter_map do |release_version, release|
        release_version if release["channel"] == "stable" && release["downloads"]&.key?("macos-universal")
      end
    end
  end

  depends_on macos: :monterey

  app "oterm.app"

  # ~/.oterm stays: it holds the user's own notes, todos and settings.
  zap trash: "~/Library/Preferences/com.orbisius.oterm.plist"
end
