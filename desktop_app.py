"""
无印豆包 桌面版启动器
双击运行，自动启动服务并打开浏览器。
"""

import os
import sys
import threading
import webbrowser
import time


def open_browser(port: int):
    time.sleep(1.5)
    webbrowser.open(f"http://127.0.0.1:{port}")


def main():
    port = int(os.environ.get("PORT", "8000"))

    if getattr(sys, 'frozen', False):
        os.chdir(os.path.dirname(sys.executable))

    print(f"  无印豆包桌面版 v1.0.4")
    print(f"  服务启动中...")
    print(f"  浏览器将自动打开，如未打开请访问 http://127.0.0.1:{port}")
    print(f"  关闭此窗口即可退出程序")
    print()

    threading.Thread(target=open_browser, args=(port,), daemon=True).start()

    import uvicorn
    uvicorn.run("app:app", host="127.0.0.1", port=port, log_level="warning")


if __name__ == "__main__":
    main()
