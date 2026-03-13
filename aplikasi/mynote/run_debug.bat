@echo off
cd /d "e:\Semester 6\Mobile programing lanjut\aplikasi\mynote"
echo Starting Flutter app with debugging...
flutter run -v 2>&1 | tee flutter_debug.log
pause
