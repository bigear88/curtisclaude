# curtisclaude

Claude Code CLI 個人設定檔，可在多台電腦間同步。

## 檔案說明

| 檔案 | 用途 |
|------|------|
| `settings.json` | Claude Code 主設定（權限、status line） |
| `statusline.sh` | Status line 腳本，顯示模型/費用/Context/配額剩餘 |

## 安裝方式

```bash
# Clone 到 ~/.claude/
git clone https://github.com/bigear88/curtisclaude.git ~/.claude

# 或只複製設定檔
cp curtisclaude/settings.json ~/.claude/
cp curtisclaude/statusline.sh ~/.claude/
chmod +x ~/.claude/statusline.sh
```

## Status Line 顯示範例

```
Opus 4.6 | Cost:$0.45 | Ctx:32% | 5h-remain:67% | 7d-remain:85%
```

- **Model**: 使用的模型名稱
- **Cost**: 本次對話累計花費（API 用戶）
- **Ctx**: Context window 使用百分比
- **5h-remain**: 5 小時配額剩餘（Pro/Max 訂閱者）
- **7d-remain**: 7 天配額剩餘（Pro/Max 訂閱者）

## 注意事項

- `statusline.sh` 需要 `python3`（不依賴 `jq`）
- `settings.json` 包含 bypass permissions 設定，視需求調整
- 重啟 Claude Code 後生效
