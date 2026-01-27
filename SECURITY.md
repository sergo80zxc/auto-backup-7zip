# Security Policy

## 🔒 Security Considerations

This batch script handles sensitive operations (file archiving, password protection). Please review these security notes before use.

---

## ⚠️ Password Security

### **Password Handling**

The script supports password-protected archives via the `ARCHIVE_PASSWORD` variable:

```batch
set ARCHIVE_PASSWORD=YourSecretPassword123
```

**Security Notes:**

1. **⚠️ Passwords are stored in PLAIN TEXT** in the `.bat` file
   - Anyone with read access to the script can see the password
   - **Do NOT commit** passwords to version control
   - Use `.gitignore` to exclude configured scripts

2. **⚠️ Passwords MAY appear in:**
   - Command-line process list (`tasklist`, Process Explorer)
   - Log files (partially redacted as `[SET]` but structure visible)
   - System event logs (if audit logging is enabled)

3. **✅ Best Practices:**
   - Store scripts with passwords in **restricted folders** (ACL permissions)
   - Use **unique passwords** per backup set
   - Consider **Windows Credential Manager** for sensitive passwords (manual integration required)
   - Rotate passwords periodically

---

## 🛡️ File System Security

### **Path Validation**

The script validates paths before operations:
- Source folder must exist and be readable
- Destination folder is auto-created with inherited permissions
- 7-Zip path is validated before execution

### **Permission Requirements**

Minimum required permissions:
- **Source folder:** Read + Execute
- **Destination folder:** Write + Modify
- **7-Zip directory:** Read + Execute

**Note:** The script runs with **current user permissions**. It cannot backup files the user cannot read.

---

## 🔍 Log File Security

### **What Logs Contain**

Log files (`*.7z.log`) include:
- Full paths to source and destination
- Archive names with timestamps
- 7-Zip output (file list, compression stats)
- Error messages
- Password status: `[SET]` or `[EMPTY]` (not the actual password)

### **Security Recommendations**

1. **Restrict log file access:**
   ```batch
   icacls "D:\backup\*.log" /inheritance:r /grant:r "%USERNAME%:F"
   ```

2. **Rotate logs regularly** (script does this automatically)

3. **Review logs for sensitive paths** before sharing

---

## 🚨 Known Limitations

### **1. No Compression Mode (-mx0)**

When `COMPRESSION_LEVEL=-mx0` (no compression), files are stored without compression but **can still be encrypted** if `ARCHIVE_PASSWORD` is set. Note: uncompressed archives are larger in size but faster to create.

### **2. Weak Password Detection**

The script does **not validate** password strength. Use strong passwords:
- ✅ 12+ characters
- ✅ Mix of uppercase, lowercase, numbers, symbols
- ❌ Avoid: dictionary words, personal info

### **3. No Two-Factor Authentication**

Archive passwords are single-factor. For highly sensitive data, consider:
- Encrypting archives with additional tools (BitLocker, VeraCrypt)
- Storing archives on encrypted drives
- Using enterprise backup solutions with MFA

---

## 🐛 Reporting Security Vulnerabilities

**DO NOT open public issues for security vulnerabilities.**

Instead, please report security concerns privately using GitHub Security Advisories:

1. Go to the repository's **Security** tab
2. Click **"Report a vulnerability"**
3. Fill out the private advisory form

Include:
1. Description of the vulnerability
2. Steps to reproduce
3. Potential impact
4. Suggested fix (if any)

**Response Time:** I aim to respond within 48 hours.

---

## ✅ Security Best Practices Checklist

Before deploying this script in production:

- [ ] Review password handling and storage
- [ ] Restrict script file permissions (`icacls`)
- [ ] Audit log file contents for sensitive info
- [ ] Test with least-privilege user account
- [ ] Enable Windows Defender / antivirus scanning
- [ ] Use strong, unique passwords
- [ ] Store backups on separate physical drives
- [ ] Encrypt backup destination (BitLocker, etc.)
- [ ] Implement off-site backup rotation
- [ ] Document disaster recovery procedures

---

## 📚 Additional Resources

- [7-Zip Command Line Documentation](https://sevenzip.osdn.jp/chm/cmdline/index.htm)
- [Windows ACL Permissions](https://learn.microsoft.com/en-us/windows/security/identity-protection/access-control/access-control)
- [NIST Password Guidelines](https://pages.nist.gov/800-63-3/sp800-63b.html)

---

## 📄 Disclaimer

This script is provided "AS IS" without warranty. The author is not responsible for:
- Data loss due to misconfiguration
- Security breaches resulting from improper password handling
- Unauthorized access to archives or logs

**Always test backups and verify restore procedures before relying on them.**

---

**Last Updated:** 2026-01-19
