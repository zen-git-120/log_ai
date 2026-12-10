ai_names = [
  "ChatGPT",
  "Claude",
  "GitHub Copilot",
  "Gemini",
  "NotebookLM",
  "その他"
]

purpose_names = [
  "文書作成・推敲",
  "調査・情報整理",
  "学習・理解",
  "アイデア出し",
  "コード生成",
  "エラー解決",
  "画像・音声・動画",
  "その他"
]

ai_names.each do |name|
  Ai.find_or_create_by!(name: name)
end

purpose_names.each do |name|
  Purpose.find_or_create_by!(name: name)
end
