cask "careerdesk" do
  arch arm: "arm64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "04e4968e40ccbf82256d27b1ae26ef1c04fa50f76e7819afd2f71014b55db838",
         intel: "52e9689562d3ad34d29d1890b211a38c2de9c6dc0119ae30cf3814bbadac1b97"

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
