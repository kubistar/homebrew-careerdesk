cask "careerdesk" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "921a31ae0bdd53239fc6d6d454fafb2679ef83952454802cd7571f68ca2fa462",
         intel: "ccc14cdb51ab9737f68580f5d804dc1a5e60ab9bb25e6c36c2a461b86b95d626"

  url "https://github.com/kubistar/careerdesk/releases/download/v#{version}/CareerDesk-#{version}-#{arch}.dmg"
  name "CareerDesk"
  desc "Job-hunting desktop app: postings, company analysis, experiences, interviews"
  homepage "https://github.com/kubistar/careerdesk"

  depends_on macos: ">= :monterey"

  app "CareerDesk.app"

  # 사용자 데이터(~/Library/Application Support/CareerDesk)는 zap 에 넣지 않는다. 취업 준비 기록이 사라지므로 삭제는 사용자가 직접 한다.
  zap trash: [
    "~/Library/Preferences/page.careerdesk.app.plist",
    "~/Library/Saved Application State/page.careerdesk.app.savedState",
  ]
end
