# Microsoft Intune & Autopilot Zero-Touch Endpoint Management

## Overview
End-to-end modern endpoint management lab using Microsoft Entra ID (Azure AD) and Microsoft Intune to provision, secure, and manage Windows 11 Hyper-V virtual machines without on-premises imaging servers.

## Key Implementations
- **Windows Autopilot Deployment:** Extracted device hardware hashes (`Get-WindowsAutopilotInfo`), configured user-driven Autopilot deployment profiles, and customized the Enrollment Status Page (ESP) to block device use until critical security policies apply.
- **Endpoint Security & Encryption:** Configured Intune Endpoint Security baselines enforcing silent **BitLocker Full Disk Encryption (FDE)** (XTS-AES 256-bit) with recovery key escrow to Entra ID.
- **Application Packaging & Deployment:** Packaged Win32 applications (`.intunewin`) with custom PowerShell detection rules alongside Microsoft 365 Apps for automated silent deployment.
- **Zero-Trust Compliance:** Created device compliance policies requiring TPM 2.0, Secure Boot, active BitLocker, and Microsoft Defender Antivirus real-time protection prior to granting M365 resource access.
