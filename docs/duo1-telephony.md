# Duo 1 telephony investigation

Stock Android 12L (SDK 32), observed via read-only ADB. No device identifiers or proprietary binaries are included.

- Google LPA: com.google.android.euicc, factory target SDK 31, updated target SDK 36. Resolves android.service.euicc.EuiccService. Updated APK has no declared required Qualcomm shared library; indirect dependencies remain unknown.
- Stock eUICC feature declared in product/etc/permissions/android.hardware.telephony.euicc.xml.
- IMS: org.codeaurora.ims/.ImsService, target SDK 31. Required libraries: qti-telephony-hidl-wrapper and qti-telephony-utils (system_ext/framework), ims-ext-common (product/framework).
- Qualcomm LPA library uimlpalibrary.jar is present in product/framework; its consumer is not established.
- Microsoft LPA and eSIM overlays were not extracted; permission denied.
- Stock migration removes product and system_ext; the GSI must provide compatible replacements, not assume those stock paths remain.

## Integration gates
1. Audit GApps, TrebleDroid and QcRilAm for existing implementations and conflicts.
2. Verify eUICC hardware feature is device-scoped, not globally advertised by a generic image.
3. Verify LPA service discovery, signing, privileged permission allowlists and radio HAL access. Do not bypass signature checks or SELinux.
4. Verify IMS library ABI and service binding against Android 16; keep proprietary inputs local unless redistribution is authorized.
5. Build experimental image with upstream OTA metadata isolated. No public release until validated.
6. Test on spare hardware where possible: boot, physical SIM, existing eSIM, IMS registration, incoming/outgoing calls, SMS, data and SIM switching. Do not delete existing eSIM profiles for testing.

Status: stock inventory complete for initial investigation; no functional telephony fix or hardware validation yet.
