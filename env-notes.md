# 작업 환경 요령 (작업자 공용)

총괄과 작업자가 함께 쓰는 Windows 업무 PC의 작업 요령입니다. 작업자는 총괄의 메모리를 읽지 못하므로, 여러 작업에 반복해서 필요한 요령은 지시문에 다시 적지 말고 여기에 모읍니다. 특정 과제의 사실·자료는 여기에 적지 않습니다.

PC마다 설치된 프로그램이 다를 수 있습니다. 아래 도구가 없으면(예: `node -v` 실패, 한글 COM 생성 실패) 그 사실을 보고하고 다른 방법을 지어내지 않습니다.

## 실행 환경
- Windows 11. 셸은 PowerShell 5.1(`&&`·`||` 없음, `;`와 `if ($?)` 사용)과 Git Bash.
- **실제 Python이 없을 수 있습니다.** `python3`이 Microsoft Store 연결용 껍데기인 경우가 많습니다. 스크립트는 Node.js나 PowerShell로 씁니다.
- PowerShell 5.1 스크립트 파일(.ps1)은 **ASCII만** 씁니다. 한글 내용은 UTF-8 JSON 파일로 따로 두고 `Get-Content -Raw -Encoding UTF8 | ConvertFrom-Json`으로 읽습니다.
- Git Bash의 `sed`로 한글 줄을 고치면 글자가 깨질 수 있습니다. 한글이 든 파일은 Edit 도구나 Node.js로 고칩니다.

## 한글(HWP) — Hancom COM
- 개체: `HWPFrame.HwpObject`. 처음에 `SetMessageBoxMode(0x00020021)`을 불러 대화상자 때문에 멈추지 않게 합니다.
- 텍스트 추출: `Open` → `SaveAs(경로, "TEXT")` → 결과는 **CP949**입니다(`Get-Content -Encoding Default`, Node.js는 `new TextDecoder('euc-kr')`).
- 저장이 프로젝트 폴더에서 멈춘 적이 있습니다. 임시 폴더에 저장한 뒤 `Copy-Item`으로 옮깁니다.
- HWPX로 저장하면 `Contents/section0.xml`에서 문단·표 서식 ID를 다시 쓸 수 있습니다. `linesegarray`를 빼면 한글이 줄 배치를 다시 계산합니다.
- 쪽 확인은 `CreatePageImage`(BMP로 저장됨)를 PNG로 바꿔서 봅니다.

## 엑셀(XLSX) — Excel COM
- `Excel.Application`으로 열고, 값을 쓸 때 PowerShell의 PSObject 숫자는 풀어서(`[double]$x`) `Value2`에 넣습니다.
- **사용자가 열어 둔 엑셀 창은 건드리지 않습니다.** 새 인스턴스를 만들고, 끝나면 그 인스턴스만 `Quit`한 뒤 COM 개체를 해제합니다.
- 읽기만 할 때는 CSV로 내보내 텍스트로 읽는 편이 빠릅니다.

## PDF
- 텍스트 추출이 필요하면 총괄이 변환본을 만들어 줍니다. 스캔본은 OCR이 필요하므로 "확인 못 함"으로 보고합니다.

## 텍스트 변환본 규칙
- 총괄이 원자료를 `<scratchpad>\_src_txt\<원본 이름>.txt`로 한 번 변환해 두고 경로를 넘깁니다.
- 작업자는 변환본이 있으면 원본을 다시 변환하지 않습니다. 쪽·표 위치처럼 변환본에 없는 정보가 필요할 때만 원본을 엽니다.
- 변환본에서 인용한 값은 `파일:줄`로 위치를 적습니다.
