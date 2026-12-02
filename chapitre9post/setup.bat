@echo off
REM Genere les dossiers android/ ios/ web/ ... sans ecraser lib/ ni pubspec.yaml
cd /d "%~dp0"
call flutter create --project-name posts_mvc .
call flutter pub get

REM Ajoute la permission INTERNET (necessaire en release)
powershell -Command "$f='android\app\src\main\AndroidManifest.xml'; $c=Get-Content $f -Raw; if ($c -notmatch 'android.permission.INTERNET') { $c=$c -replace '(<manifest[^>]*>)', \"`$1`r`n    <uses-permission android:name=`\"android.permission.INTERNET`\"/>\"; Set-Content $f $c }"

echo.
echo Projet pret. Lancez : flutter run
pause
