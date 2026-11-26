<#
.SYNOPSIS
    Automated Generation 2 Windows 11 Hyper-V VM Provisioning Script.
.DESCRIPTION
    Creates and configures a Windows 11 Generation 2 virtual machine with TPM 2.0,
    Secure Boot, dynamic/static memory, and VHDX storage from an ISO image.
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$VMName,

    [Parameter(Mandatory=$true)]
    [string]$ISOPath,

    [string]$SwitchName = "Default Switch",
    [int64]$MemoryStartupBytes = 8GB,
    [int64]$VHDSizeBytes = 150GB,
    [int]$ProcessorCount = 4,
    [string]$VMStoragePath = "C:\Hyper-V\VMs"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $ISOPath)) {
    throw "ISO file not found at path: $ISOPath"
}

$VMPath = Join-Path $VMStoragePath $VMName
$VHDPath = Join-Path $VMPath "$VMName.vhdx"

Write-Host "Creating Generation 2 VM: $VMName..." -ForegroundColor Cyan

New-VM -Name $VMName `
       -MemoryStartupBytes $MemoryStartupBytes `
       -Generation 2 `
       -NewVHDPath $VHDPath `
       -NewVHDSizeBytes $VHDSizeBytes `
       -Path $VMStoragePath `
       -SwitchName $SwitchName | Out-Null

Set-VMProcessor -VMName $VMName -Count $ProcessorCount
Set-VMMemory -VMName $VMName -DynamicMemoryEnabled $false

# Enable Secure Boot and TPM 2.0 for Windows 11 compliance
Set-VMFirmware -VMName $VMName -EnableSecureBoot On
$KeyProtector = New-HgsKeyProtector -Owner $env:COMPUTERNAME -AllowUntrustedRoot
Set-VMKeyProtector -VMName $VMName -KeyProtector $KeyProtector.RawData
Enable-VMTPM -VMName $VMName

# Attach ISO and set as primary boot device
Add-VMDvdDrive -VMName $VMName -Path $ISOPath
$DvdDrive = Get-VMDvdDrive -VMName $VMName
Set-VMFirmware -VMName $VMName -FirstBootDevice $DvdDrive

Write-Host "VM '$VMName' successfully provisioned and ready to start." -ForegroundColor Green
