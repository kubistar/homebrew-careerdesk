cask "careerdesk" do
  arch arm: "arm64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "84d45178cddf6dcf39bc6d11df7b737b20efd6235f4969c52fb6cab004dded85",
         intel: "5042a4b1f96a1546036135e02e818954ec95508d1d697f82c5719b01667159c9"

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
