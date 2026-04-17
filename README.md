# buildAndroidApk_openclaw
## 快速构建Android 龙虾 安装包


直接双击 build-android-apk.bat 即可
脚本运行时会在当前目录下：
克隆 openclaw 仓库
构建 APK
输出 APK 到 openclaw\apps\android\app\build\outputs\apk\play\debug\

脚本执行流程
[1/5] 检查 Java 环境 ✓
[2/5] 检查 Android SDK ✓
[3/5] 克隆 OpenClaw 仓库 ← 自动从 GitHub 下载
[4/5] 构建 Android APK
[5/5] 完成
你只需要确保
✅ Android Studio 已安装（包含 Java 和 Android SDK）
✅ 网络能访问 GitHub
✅ Git 已安装（Android Studio 通常自带）

总结
直接运行脚本就行，它会自动：
从 GitHub 克隆 openclaw 仓库
构建 APK
询问是否安装到手机

如果 JAVA_HOME 路径不对
运行时如果提示 "Java 未找到"，需要修改脚本中的路径：
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr

常见路径：
C:\Program Files\Android\Android Studio\jbr
C:\Program Files\Android\Android Studio\jbr\Contents\Home
你可以在 Android Studio 里查看：File → Settings → Build → Gradle → Gradle JDK 看实际路径。
