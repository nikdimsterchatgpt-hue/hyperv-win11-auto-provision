# Hyper-V Windows 11 Auto-Provisioning Tool

A lightweight, repeatable PowerShell utility for IT administrators and homelab enthusiasts to rapidly deploy compliant Windows 11 Generation 2 virtual machines on Hyper-V.

## What It Does
- Creates a Generation 2 Hyper-V virtual machine with dedicated vCPUs, static memory allocation, and a dynamically expanding VHDX disk.
- Automatically configures **Secure Boot** and initializes a **virtual TPM 2.0** module to meet Windows 11 hardware requirements without manual registry workarounds.
- Mounts the installation ISO and sets it as the primary boot device for immediate deployment.

## Why It Exists
Manually clicking through the Hyper-V Manager wizard to configure TPM key protectors, Secure Boot templates, and boot order for multiple test or workstation VMs is repetitive and error-prone. This script standardizes VM creation into a single reproducible command.

## How to Run
1. Open **PowerShell as Administrator** on a Windows host with the Hyper-V role enabled.
2. Clone this repository or download `Deploy-Win11VM.ps1`.
3. Run the script specifying your VM name and Windows 11 ISO path:

```powershell
.\Deploy-Win11VM.ps1 -VMName "Win11-Lab01" -ISOPath "D:\ISOs\Win11_x64.iso" -MemoryStartupBytes 8GB -ProcessorCount 4

## License
Distributed under the MIT License. See `LICENSE` for more information.
