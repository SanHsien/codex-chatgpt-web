<h1 align="center">ChatGPT Web for Codex</h1>

<p align="center">
  <strong>將 ChatGPT Web（包括 Pro）作為 Codex 原生模型使用。</strong><br>
  切換模型檔位，保留原有工作流。
</p>

<p align="center">
  <a href="README.md">繁體中文</a> · <a href="README.en.md">English</a>
</p>

<p align="center">
  <a href="TROUBLESHOOTING.md">故障排除</a> · <a href="SECURITY.md">安全</a> · <a href="CONTRIBUTING.md">貢獻</a>
</p>

<p align="center">
  <a href="https://github.com/SanHsien/codex-chatgpt-web/actions/workflows/ci.yml"><img src="https://github.com/SanHsien/codex-chatgpt-web/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/Windows-x64-0078d4?logo=windows11" alt="Windows x64">
  <img src="https://img.shields.io/badge/unofficial-ChatGPT_Web_automation-555555" alt="非官方 ChatGPT Web 自動化">
</p>

> **⚠️ 已停止維護（2026-12-16）。** 此 fork 不再更新、不再發版，倉庫已封存為唯讀。原因：ChatGPT
> 與 Codex 現在共用同一份用量額度，透過 ChatGPT Web 使用模型不再提供額外額度，維護者也不需要只在
> ChatGPT Web 才有的模型。既有的 release 保留可下載，但不會再收到修正。需要此功能請改用上游
> `miuuyy/codex-chatgpt-web`。移除方式見
> [故障排除：安全移除整合](TROUBLESHOOTING.md)（先在 **Settings → Remove Codex integration**
> 還原 Codex 設定，再解除安裝）。

> **維護 fork 說明。** 此倉庫是原作者 miuuyy 的上游專案 `miuuyy/codex-chatgpt-web`
> 的維護 fork（出處與授權見 [NOTICE.md](NOTICE.md)），由
> [SanHsien/codex-chatgpt-web](https://github.com/SanHsien/codex-chatgpt-web) 維護。在保留上游
> MIT 專案及產品行為的同時，提供 Windows-only 維護。**僅支援 Windows。** 原始碼、PowerShell 安裝器與
> 自動更新原本釘在 v5.0.6（封存時已失效，最後發布版本是 v6.1.16，見下方「封存時的最終狀態」）。請參閱 [FORK.md](FORK.md)
> 和[開發文件](docs/DEVELOPMENT.md)、維護 fork 的[更新記錄](CHANGELOG.md)。這是非官方 ChatGPT Web 自動化：可用額度仍取決於賬戶和
> 方案，UI 變化可能導致其失效，使用者必須遵守 OpenAI 條款及其工作區政策。

Free 和 Go 賬戶會在 Codex 原生模型選擇器中看到 **ChatGPT Web — Luna**。具有推理選擇器的
賬戶仍會按訂閱許可權看到 **Instant**、**Medium**、**High**、**Extra High** 和 **Pro**。
橋接程式會把當前編譯後的 Codex 任務上下文傳送到一個全新的 ChatGPT 聊天（依 Temporary Chat 設定），附加圖片，
並將可見的推理過程、工具活動和 Markdown 流式傳回同一個 Codex 任務。

<p align="center">
  <img src="assets/demo.gif" alt="ChatGPT Web 實時輪次正在使用原生 Codex harness" width="960">
</p>

```text
Codex task ──Responses + SSE──▶ codex-chatgpt-web ──embedded browser──▶ ChatGPT
     ▲                                │                                      │
     └──────── native UI, context, images, tracing, and tool lifecycle ──────┘
```

Codex 會保留原生任務、上下文生命週期、介面和工具 harness。本地 Responses 橋接程式只會將
所選模型的任務轉發到與該任務繫結的 ChatGPT 聊天；在完整模式下，MCP 會把 ChatGPT 連線回
同一個 Codex 任務的工具，直到下一次上下文壓縮邊界。

## 亮點

- **Codex 原生模型。** ChatGPT Web 直接出現在 Codex 模型選擇器中，同時保留原有任務介面、
  上下文生命週期、流式輸出、追蹤和工具展示。
- **透過 MCP 使用完整 Codex harness。** 完整模式支援登入賬戶公開的全部 effort（包括 Pro），
  並可訪問當前任務的檔案系統、shell、圖片、審批以及已配置的工具和應用。
- **連續任務會話與原生上下文壓縮。** 連續訊息會複用同一個與任務繫結的聊天。到達上下文
  邊界時，保留的 agent 會先寫出檢查點，再由 Codex 從乾淨聊天繼續；若該私有聊天已被關閉，
  則使用 Codex 的規範任務歷史作為回退來源。
- **Windows 啟動器。** Windows 應用統一管理登入、模型設定、MCP 指南、
  健康檢查、安全診斷以及最多五個可見的任務繫結瀏覽器標籤頁。
- **可選的對話設定。** 啟動器可改用已儲存的 ChatGPT 對話，或讓每個回合使用全新的瀏覽器聊天；
  兩者預設關閉，細節見[架構](docs/architecture.md)。
- **故障時明確失敗。** 模型、工具缺失或 ChatGPT UI 發生變化時會返回明確錯誤，而不會靜默切換
  路由或能力。端到端覆蓋範圍記錄在[釋出驗證](docs/release-validation.md)中。

臨時聊天是 ChatGPT 的隱私模式，並不代表匿名或僅在本地推理：提示仍會由 OpenAI 處理，並受賬戶
設定及 OpenAI [臨時聊天政策](https://help.openai.com/en/articles/8914046-temporary-chat-faq)
約束。本專案為非官方專案；使用者仍需自行遵守適用的 OpenAI 條款和工作區政策。

## 快速開始

> **封存時的最終狀態（2026-12-16）。** 此 fork 最後發布的版本是
> [v6.1.16](https://github.com/SanHsien/codex-chatgpt-web/releases/tag/v6.1.16)（2026-12-04），
> 資產為 `codex-web-gpt-6.1.16-win-x64.exe`。原本的一行 PowerShell 安裝器與自動更新釘在
> 此 fork 的 Windows release **v5.0.6**，但這個 release 已不存在，所以下列命令與應用內更新在封存時
> 都已失效（回應 404），之後也不會修正。不建議新安裝；仍要使用請自行下載上述 v6.1.16 安裝程式。
> 未完成驗收的 6.1.17 候選版保留在 pre-release
> [v6.1.17-candidate](https://github.com/SanHsien/codex-chatgpt-web/releases/tag/v6.1.17-candidate)，
> 頁面列有 11 項驗收的實際結果（含已知問題），不是正式版。

以下為停止維護前的原始安裝說明，僅供參考：

```powershell
irm https://github.com/SanHsien/codex-chatgpt-web/releases/download/v5.0.6/install-launcher.ps1 | iex
```

然後在應用中完成三項檢查：

1. 直接在啟動器內建的 ChatGPT 瀏覽器中登入。登入頁和身份提供商視窗都保留在同一個由啟動器
   管理的私有瀏覽器配置中；會話不會在不同瀏覽器之間複製。
2. 執行瀏覽器冒煙測試。
3. 點選 **安裝模型**，重啟一次 Codex，然後選擇一個 **ChatGPT Web — …** 模型。

啟動器會在設定期間檢測當前賬戶的 ChatGPT 控制元件：Free/Go 賬戶只會顯示 Luna；只有已登入賬戶
支援 Pro 時，Pro 才會顯示。獨立的 **MCP** 頁面是可選項，它會在不需要終端命令的情況下引導你
完成完整 harness 設定。

打包後的啟動器在其內建瀏覽器中完成登入並執行 ChatGPT 模型輪次，不需要模型 API 金鑰、已安裝的
Chrome/Chromium、系統級 Node/Bun，也不會由本專案另行下載瀏覽器。

**從原始碼執行**

```powershell
git clone https://github.com/SanHsien/codex-chatgpt-web.git
Set-Location codex-chatgpt-web
bun run app
```

原始碼方式需要 Bun 1.4.5。該命令會安裝鎖定版本的依賴並開啟應用。

## 模式

| 模式 | 模型 | 本地 Codex 工具 | 額外設定 |
| --- | --- | --- | --- |
| **僅瀏覽器** | Free/Go：Luna；Plus：Instant–High；Pro：增加 Extra High 和 Pro | 不可用；Codex 會顯示警告 | 無 |
| **完整 harness** | Free/Go：Luna；Plus：Instant–High；Pro：增加 Extra High 和 Pro | 每個列出的 effort 均支援，包括 Pro | OpenAI 隧道 + ChatGPT 聯結器 |
| **Zero Risk** | 手動選擇 ChatGPT 模型與 effort；可選 Pro 規模上下文 | 可用；完整的回合繫結 Codex harness 仍可使用 | 獨立 OpenAI 隧道 + `Codex Zero Risk` 聯結器；手動貼上並送出 |

模型選擇器中的每一項都對應一個固定的 ChatGPT 模式。Codex 仍會顯示內建的 Effort 和 Speed
選項，但更改它們不會在後臺靜默切換所選的瀏覽器模型。在完整模式下，每一個可用 effort 都會
獲得同一個與當前回合繫結的 MCP 能力；Pro 沒有單獨限制，也沒有縮減後的工具契約。

Zero Risk 會保留本機 Responses 橋接程式和完整 Codex harness，但絕不讀取或變更 ChatGPT 頁面，
也不會代替你送出提示。啟動器會準備並複製提示；你自行選擇模型、effort 與 `Codex Zero Risk`
聯結器，再手動貼上並送出。這會移除特別與 ChatGPT 網頁自動化相關的帳戶風險。

## 完整 harness

完整模式透過官方
[OpenAI tunnel-client](https://github.com/openai/tunnel-client)
將 ChatGPT 的工具呼叫連線回當前 Codex 任務。該隧道為出站連線：不會暴露公網 IP、開放入站埠，
也不需要配置路由器埠轉發。

> **限制**
>
> **GPT-5.6 Sol Pro** 和 **GPT-6 Astra** 的 ChatGPT 訊息額度會隨賬戶和產品調整。Token 上下文上限取決於
> 賬戶型別和所選 effort。Plus 的 Medium/High 使用實測的 90,000-token 視窗；啟用實驗性的
> **3× context** 後最高為 270,000 tokens，並且全程支援原生 Codex compaction。
>
> GPT-6 Sol 在 Medium、High 與可用的 Extra High 支援 Bigger Context：Plus 為 **120,000 tokens**
> （compaction 於 **110,000**），Pro 為 **240,000**（compaction 於 **220,000**）。GPT-6 Instant
> 使用標準上下文。GPT-5.6 與 GPT-6 Pro 維持既有的 Bigger Context 上限。

1. 完成啟動器中的必需設定。
2. 在啟動器中開啟 **MCP**。請在將使用 ChatGPT 聯結器的同一個 OpenAI 賬戶中建立 Tunnel
   和普通 API 金鑰；建立金鑰本身免費，也不會消耗模型 API 額度。
3. 貼上 Tunnel ID 和 API 金鑰，然後點選 **連線 Harness**。
4. 在 ChatGPT 設定中啟用 **開發者模式**。新建聯結器時選擇 **Tunnel**，選擇剛建立的
   Tunnel，將 **身份驗證** 設為 **無**，並將名稱準確設定為 **Codex Native2**。
5. 在 **Codex Native2** 的 **許可權** 中選擇 **允許所有操作**；**允許低風險操作** 會在命令和
   補丁到達本地執行時前將其攔截。外層 Codex harness 仍會執行沙箱和審批規則。
6. 執行 **驗證執行時**，確認 **Codex Native2** 已連線並可用。

寫入/修改操作還需要 ChatGPT 工作區及其管理員政策允許。請參閱
[開發者模式和 MCP 應用](https://help.openai.com/en/articles/12584461-developer-mode-and-mcp-apps-in-chatgpt)。
除非顯式啟用 `--auto-approve-tool-calls`，否則意外的審批提示會直接失敗；該選項只會點選
**Allow once**，絕不會授予永久許可權。

## 日常操作

使用 **活動** 頁面檢視安全的本地診斷，並透過 **設定 → 執行診斷** 執行端到端健康檢查。設定頁還可
取消保留的瀏覽器任務，或在解除安裝前移除 Codex 整合。僅在需要為每個瀏覽器檢查點儲存截圖時設定
`CODEX_CHATGPT_WEB_BROWSER_DIAGNOSTICS=1`。

**Temporary Chat** 為明確選用的設定，Automatic 與 Zero Risk 都適用；新安裝預設關閉，
任務對話仍保留在 ChatGPT 歷史中。更新會把舊 `useSavedChats` 反向遷移至 `useTemporaryChats`，
保留既有明確選擇；從 v5.0.6 升級、設定檔中沒有任何聊天模式鍵的既有安裝（v5.0.6 一律開啟 Temporary Chat）
維持 Temporary Chat，並與 **New browser chat for each turn** 互相獨立。若臨時聊天中沒有聯結器，
關閉 **設定 → Temporary Chat** 再重試。CLI 使用 `--temporary-chats`／`--ordinary-chats`；
舊 `--saved-chats` 保留為後者的別名。啟動器的通道（tunnel）使用系統代理；明確設定的代理環境變數
優先，本機連線不經代理。

Codex 整合安裝完成即可設定 MCP，不必等待模型 catalog 驗證；Doctor 會獨立顯示最新 catalog
請求的成功、失敗或尚無結果，健康的本機 proxy 不會隱藏 catalog 錯誤。

新安裝預設使用 **Compatibility V1** 以支援跨後端 subagent。**Native** 會保留 Codex 自身的
功能設定，並啟用明文 Web-to-Web V2 委派。切換協議後，請重啟 Codex 並建立新任務：

```powershell
codex-chatgpt-web subagents status
codex-chatgpt-web subagents compatibility-v1
codex-chatgpt-web subagents native
```

## 限制和安全性

- 這是非官方瀏覽器自動化，並非 OpenAI API。ChatGPT UI 變更可能破壞選擇器；發生變化時會明確
  失敗，而不是靜默切換模型或傳輸方式。
- 瀏覽器狀態是敏感的登入憑據，loopback 監聽器也可被同一本地使用者執行的程序訪問。切勿共享
  啟動器 profile，並僅在可信工作站上使用。
- **僅支援 Windows x64。** 執行時、測試和打包只在 Windows CI 中檢查；依賴賬戶的瀏覽器與 MCP 流程使用單獨的
  [釋出驗證](docs/release-validation.md)。
- 構建目前尚未進行平臺簽名，因此 SmartScreen 可能會顯示警告。安裝程式會在安裝前
  驗證已釋出的 SHA-256 清單。

啟用完整模式前，請閱讀完整的[架構說明](docs/architecture.md)和
[安全模型](docs/security-model.md)。安全漏洞請透過 [SECURITY.md](SECURITY.md) 報告。

## 開發

```powershell
bun run app
bun run dev:launcher
bun run src/cli.ts dev status
bun run dev:chat compaction-lab "Reply with exactly: DEV READY"
bun run verify
bun run smoke:subagents
bun run app:package
```

`dev:launcher` 會在 `~/.codex-chatgpt-web-dev` 下啟動第二個獨立的啟動器配置：Electron 狀態、
瀏覽器 Cookie/登入、ChatGPT 賬戶、配置、沙箱化 `CODEX_HOME`、聊天、診斷、broker 和 tunnel
配置均與正式啟動器隔離。它可以與正式啟動器同時執行，絕不會啟動 Responses daemon 或修改
Codex。可選的完整模式只會啟動並監管隔離的 DEV MCP tunnel，並使用獨立聯結器名稱
`Codex Native2 DEV`。

`dev:chat` 是一個具名、持久的合成外層 Codex harness。它透過隔離的啟動器瀏覽器、所選聊天模式、
prompt compiler、Responses parser 和壓縮處理器執行當前工作樹。可選的完整模式也會測試 MCP
聯結器和 broker；工具效果會顯示為明確的模擬回執。僅瀏覽器聊天不會暴露外層工具。該命令不會
開啟 Responses listener、修改 `openai_base_url`、停止正式 daemon，也不會佔用 17841 埠。
不帶訊息執行時，可使用 `/status`、`/fill 30000`、`/compact`、`/model` 和 `/reset`。首次使用時，
請在標有 **DEV** 的視窗中登入並初始化一次配置。完整模式僅用於模擬工具輪次；DEV 啟動器會保持
DEV tunnel 就緒，具名聊天按需連線 broker。正式憑據和 `Codex Native2` 聯結器絕不會被隱式複用。
詳見 [DEV chat harness](docs/dev-chat.md)。

- [架構說明](docs/architecture.md)
- [DEV chat harness](docs/dev-chat.md)
- [安全模型](docs/security-model.md)
- [故障排除](TROUBLESHOOTING.md)
- [貢獻指南](CONTRIBUTING.md)

## 免責宣告

本專案是獨立軟體，與 OpenAI 無關聯，也未獲得 OpenAI 背書。請僅使用自己的賬戶，並遵守適用的
[使用條款](https://openai.com/policies/terms-of-use/)和工作區政策；本專案不會繞過身份驗證或
訪問控制。

---

[![Support me on Ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/SanHsien) [![台灣贊助（綠界 ECPay）](https://img.shields.io/badge/%E5%8F%B0%E7%81%A3%E8%B4%8A%E5%8A%A9-%E7%B6%A0%E7%95%8C%20ECPay-2EA44F?style=for-the-badge)](https://p.ecpay.com.tw/C93537C)
