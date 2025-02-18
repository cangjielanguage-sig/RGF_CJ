@echo off
setlocal enabledelayedexpansion
echo ... initDependency.bat ...
REM 获取当前目录
set "current_dir=%~dp0"

cd /d "%current_dir%..\..\.."

REM 获取项目主目录
set "main_dir=%cd%"

:: 初始化目录
if not exist "%current_dir%target\release\unittest_bin\res" (
    mkdir "%current_dir%target\release\unittest_bin\res"
)

:: 复制文件到指定目录
copy "%main_dir%\test\res\test.png" "%current_dir%target\release\unittest_bin\res\test.png" /Y
:: 拷贝DLL
echo Copy "%main_dir%\libs\libRgf.dll" to "%current_dir%target\release\unittest_bin"
copy "%main_dir%\libs\libRgf.dll" "%current_dir%target\release\unittest_bin" /Y

echo ... initDependency.bat ...
endlocal