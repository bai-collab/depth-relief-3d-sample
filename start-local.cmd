@echo off
chcp 65001 >nul
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo 找不到 python，無法啟動本機網頁伺服器。請先安裝 Python，或直接雙擊 index.html 使用內建範例。
  pause
  exit /b 1
)
echo 正在啟動本機伺服器（只綁定 127.0.0.1，只有這台電腦連得到）。
echo 瀏覽器會自動開啟 http://127.0.0.1:8774/ ，關掉這個視窗就會停止伺服器。
rem 先在背景等約 2 秒再開瀏覽器，讓伺服器有時間啟動
start "" /b cmd /c "ping -n 3 127.0.0.1 >nul & start http://127.0.0.1:8774/"
python -m http.server 8774 --bind 127.0.0.1
pause
