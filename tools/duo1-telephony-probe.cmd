@echo off
setlocal
where adb >nul 2>&1 || (echo ADB not found. Run from platform-tools or add adb to PATH. & exit /b 1)
adb get-state | findstr /x device >nul || (echo Connect and authorize exactly one device. & exit /b 1)
echo === Model and OS ===
adb shell getprop ro.product.model
adb shell getprop ro.build.version.release
adb shell getprop ro.build.version.sdk
echo === Telephony features ===
adb shell pm list features | findstr /i "telephony euicc"
echo === LPA packages ===
adb shell pm list packages | findstr /i "euicc lpa esim ims"
echo === Services ===
adb shell service list | findstr /i "euicc ims"
echo === Overlays ===
adb shell cmd overlay list | findstr /i "euicc lpa esim ims"
echo === Slot configuration ===
adb shell getprop ro.telephony.sim_slots.count
adb shell getprop persist.radio.multisim.config
echo === Done. Review output before sharing. ===
endlocal
