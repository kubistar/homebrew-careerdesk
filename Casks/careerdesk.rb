cask "careerdesk" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "9395493701ba0eaa3b80f0fd596c6a3069fd8f6f4a81449aa9ff106c1850695a",
         intel: "064513317f0c093d66fb5ef77b94278cb01331214c66fc41c6f5bd8e16a95e96"

  url "https://github.com/kubistar/careerdesk/releases/download/v#{version}/CareerDesk-#{version}-#{arch}.dmg"
  name "CareerDesk"
  desc "Job-hunting desktop app: postings, company analysis, experiences, interviews"
  homepage "https://github.com/kubistar/careerdesk"

  depends_on macos: :monterey

  app "CareerDesk.app"

  # 사용자 데이터(~/Library/Application Support/CareerDesk)는 zap 에 넣지 않는다. 취업 준비 기록이 사라지므로 삭제는 사용자가 직접 한다.
  zap trash: [
    "~/Library/Preferences/page.careerdesk.app.plist",
    "~/Library/Saved Application State/page.careerdesk.app.savedState",
  ]
end
