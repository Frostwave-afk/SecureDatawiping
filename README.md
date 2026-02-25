# Cryptographic Erase Tool
Secure Full-Disk Sanitization using LUKS2 (AES-256-XTS)

---

## 📌 Overview

This project implements a secure, cryptographic data destruction tool designed to irreversibly sanitize storage devices.  

The tool uses LUKS2 disk encryption (AES-256-XTS) combined with cryptographic key destruction to ensure that previously stored data becomes mathematically unrecoverable.

The system is designed to operate from a minimal Linux environment via bootable USB, enabling OS-independent execution with root-level device access.

---

## 🔐 Motivation

Traditional file deletion methods do not guarantee secure data removal. Residual data can often be recovered using forensic tools.

This tool ensures:

- Full-disk encryption overwrite
- Cryptographically secure random data generation
- Secure key destruction
- Irrecoverable data sanitization

---

## 🏗 System Architecture

### Environment
- Minimal Linux OS (bootable USB)
- Root-level access to storage device

### Cryptographic Layer
- LUKS2 disk encryption
- AES-256-XTS cipher
- Secure key generation and destruction

### Execution Flow
1. Identify target storage device
2. Initialize LUKS2 container
3. Encrypt entire disk using AES-256-XTS
4. Overwrite device with encrypted random data
5. Destroy encryption keys
6. Remove cryptographic header (optional)

---

## 🔄 Workflow
Select Target Device
Initialize LUKS2 Encryption
Write Encrypted Random Data
Complete Full-Disk Overwrite
Destroy Encryption Keys
Data Becomes Unrecoverable
---

## 🧠 Security Model

This tool relies on the principle that:

> If strong encryption is applied and the encryption keys are permanently destroyed, the original data becomes computationally infeasible to recover.

Security guarantees are based on:

- AES-256-XTS cryptographic strength
- Full disk overwrite
- Key erasure

---

## 🚀 Features

- Full-disk sanitization
- AES-256-XTS encryption via LUKS2
- Cryptographically secure random data generation
- OS-independent execution (bootable USB)
- Root-level block device interaction
- Key destruction for irreversible wipe
- Suitable for HDDs and SSDs

---

## ⚙️ Requirements

- Linux environment (Live USB recommended)
- `cryptsetup` with LUKS2 support
- Root privileges
- Target block storage device

---

## 🛠 Usage (Conceptual)

⚠️ **Warning:** This process permanently destroys all data on the target device.

1. Boot into minimal Linux environment
2. Identify target device (e.g., `/dev/sdX`)
3. Initialize LUKS2 encryption container
4. Perform full-device overwrite
5. Destroy cryptographic keys

---

## 📌 Applications

- Secure device decommissioning
- Data center sanitization
- Privacy-preserving storage disposal
- Secure laboratory hardware recycling

---

## 🔒 Disclaimer

This tool permanently destroys data. Use only on devices intended for secure erasure. The authors are not responsible for accidental data loss.

---
