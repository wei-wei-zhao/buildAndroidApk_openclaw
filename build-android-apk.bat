@echo off
chcp 65001 >nul
echo ========================================
echo   OpenClaw Android APK 构建脚本
echo ========================================
echo.

:: 设置环境变量（根据你的实际路径修改）
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk
set ANDROID_SDK_ROOT=%ANDROID_HOME%
set PATH=%JAVA_HOME%\bin;%ANDROID_HOME%\platform-tools;%ANDROID_HOME%\cmdline-tools\latest\bin;%PATH%

:: 检查 Java
echo [1/5] 检查 Java 环境...
java -version
if errorlevel 1 (
    echo ❌ Java 未找到，请检查 JAVA_HOME 设置
    pause
    exit /b 1
)
echo ✓ Java 已就绪
echo.

:: 检查 Android SDK
echo [2/5] 检查 Android SDK...
if not exist "%ANDROID_HOME%\platform-tools\adb.exe" (
    echo ❌ Android SDK 未找到，请检查 ANDROID_HOME 设置
    pause
    exit /b 1
)
echo ✓ Android SDK 已就绪
echo.

:: 克隆仓库
echo [3/5] 克隆 OpenClaw 仓库...
if not exist "openclaw" (
    git clone https://github.com/openclaw/openclaw.git
    if errorlevel 1 (
        echo ❌ 克隆失败，请检查网络连接
        pause
        exit /b 1
    )
) else (
    echo ✓ 仓库已存在，跳过克隆
)
cd openclaw
echo.

:: 构建 APK
echo [4/5] 构建 Android APK...
echo 这可能需要几分钟，请耐心等待...
cd apps\android
call gradlew.bat :app:assemblePlayDebug
if errorlevel 1 (
    echo ❌ 构建失败
    pause
    exit /b 1
)
echo ✓ 构建成功
echo.

:: 输出 APK 位置
echo [5/5] 构建完成！
echo.
echo ========================================
echo   APK 文件位置：
echo   %CD%\app\build\outputs\apk\play\debug\app-play-debug.apk
echo ========================================
echo.

:: 询问是否安装到设备
set /p INSTALL="是否安装到已连接的 Android 设备？(y/n): "
if /i "%INSTALL%"=="y" (
    echo.
    echo 安装 APK 到设备...
    %ANDROID_HOME%\platform-tools\adb.exe install -r app\build\outputs\apk\play\debug\app-play-debug.apk
    echo ✓ 安装完成
)

echo.
echo 按任意键退出...
pause >nul