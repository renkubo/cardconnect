@echo off
chcp 65001 >nul
echo ==========================================
echo マイグレーション実行
echo ==========================================
echo.

gradlew.bat flywayMigrate

echo.
echo ==========================================
echo マイグレーション完了！
echo ==========================================
gradlew.bat flywayInfo
pause