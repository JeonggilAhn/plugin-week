# 카톡 전송 전 검사: 200자 초과 / Notion 링크 포함 / 번호·글머리 목록 포함 시 차단 (exit 2)
[Console]::InputEncoding = [Text.Encoding]::UTF8
$raw = [Console]::In.ReadToEnd()
$msg = ''
try { $msg = [string](($raw | ConvertFrom-Json).tool_input.message) } catch { exit 0 }

$errs = @()
if ($msg.Length -gt 200) { $errs += "메시지가 200자를 넘습니다 ($($msg.Length)자). 핵심 요약을 줄이세요." }
if ($msg -match 'notion\.(so|site)|https?://') { $errs += '링크를 넣지 마세요. 개수와 핵심 요약만 보냅니다.' }
if (([regex]::Matches($msg, '(?m)^\s*([-*•]|\d+[\.\)])\s')).Count -ge 1) { $errs += '항목 나열(목록)은 보내지 않습니다. 개수와 핵심 요약 한 줄만 쓰세요.' }

if ($errs.Count -gt 0) {
  [Console]::Error.WriteLine(($errs -join "`n"))
  exit 2
}
exit 0
