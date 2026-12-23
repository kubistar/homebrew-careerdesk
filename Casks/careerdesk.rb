cask "careerdesk" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "9d567fc76e8f0623a4e3d47dd9c5fc557ca68fc99fc54430f5efacfd9cf11daf",
         intel: "67079b3b6de3716ed2ac140044bc569b25c6a8c699d2da774f6ef27111515fd8"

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
