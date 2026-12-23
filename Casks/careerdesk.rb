cask "careerdesk" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "aac68a6b9ca294818fce25a19518ce88c42f66857ced2093ea6bb9a8e95b2b1f",
         intel: "3b7fe19c98606a6edae83394ef54454962bd501a720ff318cd17989275d9a1d1"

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
