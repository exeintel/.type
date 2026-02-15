================================================================
                    .type - TECHNICAL README
                      Developer: ExEintel
================================================================

ARCHITECTURE:
-------------
Entry Point:    run.bat
  └─> Admin elevation check
  └─> Calls Data\serves.bat

Core Logic:     Data\serves.bat
  ├─> Parses config.ini (key value format)
  ├─> Validates configuration
  ├─> Generates .reg file
  ├─> Executes regedit /s [file]
  └─> Error handling & reporting

Configuration:  Data\config.ini
  ├─> type:  file extension with dot
  ├─> ico:   icon path (optional)
  └─> as:    executable path (required)

Output:         Data\release\[type].reg
                Generated Windows Registry file

REGISTRY STRUCTURE CREATED:
---------------------------
HKEY_CLASSES_ROOT\[.extension]
  ├─ DefaultIcon  → Icon path
  └─ shell\open\command → "program" "%1"

HKEY_CLASSES_ROOT\[ExtensionWithoutDot]File
  └─ Friendly type name

CODE FEATURES:
--------------
• UTF-8 encoding support (chcp 65001)
• Delayed variable expansion for special chars
• Path escaping for registry format (\\)
• Automatic directory creation
• Input validation
• Error level checking
• UAC auto-elevation via PowerShell

LIMITATIONS:
------------
• Windows only (uses regedit)
• Requires admin privileges
• No uninstaller included
• Single file type per config
• No command-line arguments support

VERSION HISTORY:
----------------
v1.0.0 - Initial release
       - Basic association support
       - Icon customization
       - Config-based operation

DEVELOPER NOTES:
----------------
To debug: Remove @echo off from serves.bat
To test: Use .test extension first
Safety: Generated .reg files can be inspected before manual import

CONTACT:
--------
Developer: ExEintel
Project:   .type File Association Utility