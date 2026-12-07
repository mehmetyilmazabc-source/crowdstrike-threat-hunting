// Windows / Microsoft
| TaskName!=/^\\?SoftLanding\\/i
| TaskName!=/^\\?Microsoft\\Windows\\GroupPolicy\\\{/i
| TaskName!=/^\\?Microsoft\\Office\\/i
| !(TaskName=/^\\?Microsoft\\Windows\\/i AND TaskExecCommand=/^(<none>|%windir%\\system32\\[^\\]+\.exe|C:\\Windows\\System32\\[^\\]+\.exe)$/i)
// Per-user updaters
| TaskExecCommand!=/(OneDriveStandaloneUpdater\.exe|\\Zoom\\bin\\Zoom\.exe)/i
| !(TaskName=/^OneDrive Startup Task-S-1-5-21-/i AND TaskExecCommand=/(\\Program Files\\Microsoft OneDrive\\|\\AppData\\Local\\Microsoft\\OneDrive\\)[\d.]+\\OneDriveLauncher\.exe/i)
// Vendor tasks
| !(TaskName=/^\\?Lenovo\\ImController\\TimeBasedEvents\\/i AND TaskExecCommand=/\\Windows\\Lenovo\\ImController\\Service\\Lenovo\.Modern\.ImController\.exe/i)
| !(TaskName=/^\\?Lenovo\\ITS\\/i AND TaskExecCommand=/\\DriverStore\\FileRepository\\litsdrv\.inf_/i)
| !(TaskName=/^\\?Lenovo\\Vantage\\Schedule\\/i AND TaskExecCommand=/(\\Program Files \(x86\)\\Lenovo\\VantageService\\|\\ProgramData\\Lenovo\\Vantage\\Addins\\)/i)
| !(TaskName=/^\\?GoogleSystem\\GoogleUpdater\\/i AND TaskExecCommand=/\\Program Files( \(x86\))?\\Google\\GoogleUpdater\\/i)
| !(TaskName=/^\\?GoogleUserPEH\\/i AND TaskExecCommand=/\\Google\\Chrome\\Application\\PlatformExperienceHelper\\/i)
| !(TaskName=/^GrammarlyUpdateHealthRollback/i AND TaskExecCommand=/\\AppData\\Local\\Grammarly\\DesktopIntegrations\\Uninstall\.exe/i)
| !(TaskName=/^(Toolbox|HPCustPartic)\.exe_\{|^HPCustParticipation /i AND TaskExecCommand=/\\Program Files( \(x86\))?\\HP\\HP LaserJet [^\\]+\\Bin\\/i)
| !(TaskName=/^EPSON .+ Series Update \{/i AND TaskExecCommand=/\\system32\\spool\\DRIVERS\\x64\\3\\E_[A-Z0-9]+\.EXE$/i)
// Normalize user paths, SIDs and GUIDs
| ExecNorm := replace(field=TaskExecCommand, regex="(?i)\\\\Users\\\\[^\\\\]+\\\\", with="\\Users\\<user>\\")
| TaskNorm := replace(field=TaskName, regex="S-1-5-21-[\\d-]+", with="<SID>")
| TaskNorm := replace(field=TaskNorm, regex="\\{[0-9A-Fa-f-]{36}\\}", with="{GUID}")
// Aggregate and prioritize
| groupBy([TaskNorm, ExecNorm], function=[
    count(as=regs),
    count(aid, distinct=true, as=hosts),
    collect([ComputerName, UserName], limit=20)
], limit=max)
| sort(hosts, order=asc, limit=500)
