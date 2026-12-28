# Clear Defender History

Fixes Windows Defender's Protection History page freezing or 
taking minutes to load once it has too many entries, 
by clearing the event log and the detection database 
(`mpenginedb.db` + `History\Service`), then rebooting 
so Defender rebuilds clean.

This doesn't affect real-time protection - only the history/log data.

## Usage

Run `clear-defender-history.bat` as admin, confirm UAC, then restart when prompted. 
Cleanup runs automatically on next boot.

## Requirements

Windows 10/11, admin rights.

## Note

This deletes your Defender detection history. 
Don't use it on a managed/work PC to hide something from IT.
