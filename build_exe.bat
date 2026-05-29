@echo off
chcp 65001 >nul
echo ========================================
echo   无印豆包 - 打包为 Windows EXE
echo ========================================
echo.

REM Check Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未找到 Python，请先安装 Python 3.10+
    pause
    exit /b 1
)

echo [1/3] 安装依赖...
pip install pyinstaller -r requirements.txt -q
if %errorlevel% neq 0 (
    echo [错误] 依赖安装失败
    pause
    exit /b 1
)

echo [2/3] 打包中（约需 1-2 分钟）...
pyinstaller --onefile --console --name 无印豆包 ^
    --add-data "index.html;." ^
    --add-data "icons;icons" ^
    --add-data "static;static" ^
    --hidden-import=uvicorn.logging ^
    --hidden-import=uvicorn.loops.auto ^
    --hidden-import=uvicorn.protocols.http.auto ^
    --hidden-import=uvicorn.protocols.http.h11_impl ^
    --hidden-import=uvicorn.lifespan.on ^
    --hidden-import=httpx ^
    --hidden-import=pydantic ^
    --hidden-import=fastapi ^
    --hidden-import=starlette ^
    desktop_app.py

if %errorlevel% neq 0 (
    echo [错误] 打包失败
    pause
    exit /b 1
)

echo [3/3] 完成!
echo.
echo 输出文件: dist\无印豆包.exe
echo 将该文件发送给同事，双击即可运行。
echo.

REM Clean up build artifacts
rmdir /s /q build 2>nul
del /q 无印豆包.spec 2>nul

pause
