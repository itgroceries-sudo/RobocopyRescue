# =========================================================
#  ROBOCOPY DATA RESCUE v2.0 (IT GROCERIES EDITION)
#  Dual-Tab WPF GUI: User Profile Rescue + FastCopy Mode
# =========================================================

# [0] บังคับใช้ TLS 1.2 สำหรับการดาวน์โหลดผ่าน HTTPS
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12

# ---------------------------------------------------------
# [1] ตั้งค่าพื้นฐานและพจนานุกรมภาษา (EN / TH)
# ---------------------------------------------------------
$AppVersion  = "2.0 Build 01.12.2026"
$InstallDir  = "$env:LOCALAPPDATA\ITG_RobocopyRescue"
$TempScript  = "$env:TEMP\RobocopyRescue.ps1"
$GitHubRepo  = "https://github.com/itgroceries-sudo/RobocopyRescue"
$FacebookURL = "https://www.facebook.com/Adm1n1straTOE"
$SelfURL     = "https://raw.githubusercontent.com/itgroceries-sudo/RobocopyRescue/main/RobocopyRescue.ps1"
$IconURL     = "https://itgroceries.blogspot.com/favicon.ico"
$LogoURL     = "https://adamtheautomator.com/wp-content/uploads/2019/08/robocopy.png"
$TargetFile  = if ($ScriptPath) { $ScriptPath } elseif ($PSScriptRoot) { $PSCommandPath } else { $null }

# สร้างชื่อโฟลเดอร์สำรองตามวันที่ปัจจุบัน (BAK-DD-MM-YY)
$DateTag      = "BAK-" + [DateTime]::Now.ToString("dd-MM-yy", [System.Globalization.CultureInfo]::InvariantCulture)
$DefaultDrive = if (Test-Path "D:\") { "D:" } else { $env:SystemDrive }
$DefaultDest  = "$DefaultDrive\$DateTag"

# พจนานุกรมข้อความ 2 ภาษา
$LangDict = @{
    "EN" = @{
        "WinTitle"    = "Robocopy Data Rescue v2.0 - IT Groceries Shop"
        "Title"       = "Robocopy Rescue"
        "Dev"         = "Developed by IT Groceries Shop™ ♥ ♥ ♥"
        "Tab1"        = "User Profile Rescue"
        "Tab2"        = "FastCopy Mode"
        "ScanLabel"   = "Detected Windows Users (Auto-Scan):"
        "BtnScan"     = "Scan"
        "SrcLabel"    = "Source Folder (Old Windows User Profile):"
        "DstLabel"    = "Destination Folder (Auto BAK-DD-MM-YY):"
        "Browse"      = "Browse"
        "SecFolders"  = "Select Folders to Copy:"
        "AllProfile"  = "Copy Entire Profile (Ignore checkboxes above)"
        "SecOptions"  = "Robocopy Options:"
        "OptZB"       = "Bypass Permissions (/ZB - Backup Mode)"
        "OptAppData"  = "Exclude AppData (/XD AppData)"
        "OptMT"       = "Fast Multi-Thread Copy (/MT:8)"
        "BtnNotepad"  = "Admin Notepad"
        "BtnSaveCmd"  = "Save As .cmd"
        "BtnStart"    = "Start Copy"
        "BtnExit"     = "EXIT"
        "Facebook"    = "Facebook"
        "GitHub"      = "GitHub"
        "About"       = "About"
        "LangLabel"   = "Language"
        "ErrNoSrc"    = "Source folder not found:"
        "WarnNoFld"   = "Please select at least one folder to copy."
        "SaveOK"      = "Saved offline .cmd script successfully:`n"
        "SaveErr"     = "Failed to save .cmd file:`n"
        "AboutMsg"    = "Robocopy Data Rescue`nVersion: $AppVersion`n`nTab 1: User Profile Rescue (No Safe Mode)`nTab 2: FastCopy Style Engine (Robocopy)`nDeveloped by IT Groceries Shop"
        "FC_Exec"     = "Execute"
        "FC_Stop"     = "Stop"
        "FC_Listing"  = "Listing"
        "FC_NoSrc"    = "Please specify Source path(s)."
        "FC_NoDst"    = "Please specify Destination directory."
        "FC_ConfirmDel" = "WARNING: Delete All mode will permanently delete files in Source!`nContinue?"
        "FC_ConfirmMir" = "WARNING: Sync mode (/MIR) will delete extra files in DestDir that do not exist in Source!`nContinue?"
    }
    "TH" = @{
        "WinTitle"    = "Robocopy Data Rescue v2.0 - IT Groceries Shop"
        "Title"       = "กู้ข้อมูล Robocopy"
        "Dev"         = "พัฒนาโดย IT Groceries Shop™ ♥ ♥ ♥"
        "Tab1"        = "กู้ข้อมูล User เก่า"
        "Tab2"        = "โหมด FastCopy"
        "ScanLabel"   = "ตรวจพบ Windows & Users อัตโนมัติ:"
        "BtnScan"     = "สแกน"
        "SrcLabel"    = "โฟลเดอร์ต้นทาง (User ใน Windows เก่า):"
        "DstLabel"    = "โฟลเดอร์ปลายทาง (สร้าง BAK-DD-MM-YY อัตโนมัติ):"
        "Browse"      = "เลือก"
        "SecFolders"  = "เลือกโฟลเดอร์ที่ต้องการดึงข้อมูล:"
        "AllProfile"  = "ก๊อปปี้ทั้งโปรไฟล์ (ไม่สนใจตัวเลือกด้านบน)"
        "SecOptions"  = "ตั้งค่าพารามิเตอร์ Robocopy:"
        "OptZB"       = "ทะลุสิทธิ์ไฟล์ที่ล็อก (/ZB - Backup Mode)"
        "OptAppData"  = "ข้ามไฟล์ขยะ AppData (/XD AppData)"
        "OptMT"       = "ก๊อปปี้ความเร็วสูง (/MT:8)"
        "BtnNotepad"  = "เปิด Notepad แอดมิน"
        "BtnSaveCmd"  = "บันทึกเป็น .cmd"
        "BtnStart"    = "เริ่มก๊อปปี้"
        "BtnExit"     = "ออก"
        "Facebook"    = "Facebook"
        "GitHub"      = "GitHub"
        "About"       = "เกี่ยวกับ"
        "LangLabel"   = "ภาษา"
        "ErrNoSrc"    = "ไม่พบโฟลเดอร์ต้นทาง:"
        "WarnNoFld"   = "กรุณาเลือกโฟลเดอร์ที่ต้องการก๊อปปี้อย่างน้อย 1 รายการ"
        "SaveOK"      = "บันทึกไฟล์ .cmd สำหรับดับเบิลคลิกเรียบร้อยแล้ว:`n"
        "SaveErr"     = "เกิดข้อผิดพลาดในการบันทึกไฟล์:`n"
        "AboutMsg"    = "Robocopy Data Rescue`nเวอร์ชัน: $AppVersion`n`nTab 1: กู้ข้อมูล User เก่าทะลุสิทธิ์โดยไม่ต้องเข้า Safe Mode`nTab 2: โหมดก๊อปปี้ขั้นสูงสไตล์ FastCopy (พลัง Robocopy)`nพัฒนาโดย IT Groceries Shop"
        "FC_Exec"     = "Execute"
        "FC_Stop"     = "Stop"
        "FC_Listing"  = "Listing"
        "FC_NoSrc"    = "กรุณาระบุโฟลเดอร์หรือไฟล์ต้นทาง (Source)"
        "FC_NoDst"    = "กรุณาระบุโฟลเดอร์ปลายทาง (DestDir)"
        "FC_ConfirmDel" = "คำเตือน: โหมด Delete All จะลบไฟล์ต้นทางทิ้งทั้งหมด!`nยืนยันที่จะดำเนินการต่อหรือไม่?"
        "FC_ConfirmMir" = "คำเตือน: โหมด Sync (/MIR) จะลบไฟล์ในปลายทางที่ไม่มีอยู่ในต้นทางทิ้ง!`nยืนยันที่จะดำเนินการต่อหรือไม่?"
    }
}

# ตรวจสอบภาษาของระบบอัตโนมัติ
$SysRegion = (Get-Culture).TwoLetterISOLanguageName
$script:CurrentLang = if ($SysRegion -eq "th") { "TH" } else { "EN" }

# ---------------------------------------------------------
# [2] โหลด Win32 API สำหรับจัดการหน้าต่าง Console และไอคอน
# ---------------------------------------------------------
try {
    $User32 = Add-Type -MemberDefinition '
        [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
        [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
        [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr hWnd, IntPtr hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);
        [DllImport("user32.dll")] public static extern IntPtr LoadImage(IntPtr hinst, string lpszName, uint uType, int cxDesired, int cyDesired, uint fuLoad);
        [DllImport("user32.dll")] public static extern int SendMessage(IntPtr hWnd, int msg, int wParam, IntPtr lParam);
    ' -Name "User32" -Namespace Win32 -PassThru
    $ConsoleHandle = [Win32.User32]::GetConsoleWindow()
} catch {}

# ---------------------------------------------------------
# [3] ตรวจสอบสิทธิ์ Administrator และหน้าจอ Launcher
# ---------------------------------------------------------
$Identity  = [Security.Principal.WindowsIdentity]::GetCurrent()
$Principal = [Security.Principal.WindowsPrincipal]$Identity
$IsAdmin   = $Principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $IsAdmin) {
    if ($ConsoleHandle) { [Win32.User32]::ShowWindow($ConsoleHandle, 5) | Out-Null }
    try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(90, 20) } catch {}

    $host.UI.RawUI.WindowTitle = "IT Groceries Launcher"
    $host.UI.RawUI.BackgroundColor = "DarkBlue"; $host.UI.RawUI.ForegroundColor = "White"; Clear-Host
    Write-Host "`n====================================================================================" -ForegroundColor DarkGray
    Write-Host "                     Robocopy Data Rescue [ Cloud Edition ]                         " -ForegroundColor Cyan -BackgroundColor DarkBlue
    Write-Host "                         Powered by IT Groceries Shop                               " -ForegroundColor DarkCyan -BackgroundColor DarkBlue
    Write-Host "====================================================================================" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "          This tool requires Administrator privileges for /ZB & Admin Notepad." -ForegroundColor Yellow
    Write-Host "          If you find this tool helpful, please Support Us on YouTube: " -NoNewline -ForegroundColor Gray
    Write-Host "IT Groceries" -ForegroundColor Green
    Write-Host ""
    Write-Host "        [ PERMISSION CHECK ] Press Enter, then click 'Yes' to continue: " -NoNewline -ForegroundColor White
    $null = Read-Host

    try {
        if ($TargetFile -and (Test-Path $TargetFile)) {
            if ($TargetFile -match '\.(cmd|bat)$') {
                Start-Process -FilePath "$TargetFile" -Verb RunAs
            } else {
                Start-Process "powershell" -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$TargetFile`"" -Verb RunAs
            }
        } else {
            $WebClient = New-Object System.Net.WebClient
            $WebClient.Encoding = [System.Text.Encoding]::UTF8
            $ScriptContent = $WebClient.DownloadString($SelfURL)
            $Utf8WithBom = New-Object System.Text.UTF8Encoding $True
            [System.IO.File]::WriteAllText($TempScript, $ScriptContent, $Utf8WithBom)
            Start-Process "powershell" -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$TempScript`"" -Verb RunAs
        }
    } catch {
        Write-Host "`n [ERROR] Failed to elevate: $_" -ForegroundColor Red
        Read-Host
    }
    exit
}

# ---------------------------------------------------------
# [4] เตรียมหน้าต่างคู่ Side-by-Side (ขนาดเท่ากัน 100%)
# ---------------------------------------------------------
Add-Type -AssemblyName PresentationFramework, System.Windows.Forms, System.Drawing
$Graphics = [System.Drawing.Graphics]::FromHwnd([IntPtr]::Zero)
$Scale    = $Graphics.DpiX / 96.0
$Graphics.Dispose()

$BaseW = 610; $BaseH = 870
$ConsoleW_Px = [int]($BaseW * $Scale)
$ConsoleH_Px = [int]($BaseH * $Scale)
$Scr = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea

$TotalWidth_Px = $ConsoleW_Px * 2
$StartX_Px = [int](($Scr.Width - $TotalWidth_Px) / 2)
$StartY_Px = [int](($Scr.Height - $ConsoleH_Px) / 2)

$WindowX_WPF = ($StartX_Px + $ConsoleW_Px) / $Scale
$WindowY_WPF = $StartY_Px / $Scale

try { $host.UI.RawUI.BufferSize = New-Object System.Management.Automation.Host.Size(120, 9999) } catch {}
if ($ConsoleHandle) {
    [Win32.User32]::ShowWindow($ConsoleHandle, 5) | Out-Null
    [Win32.User32]::SetWindowPos($ConsoleHandle, [IntPtr]0, $StartX_Px, $StartY_Px, $ConsoleW_Px, $ConsoleH_Px, 0x0040) | Out-Null
}

# ---------------------------------------------------------
# [5] ดาวน์โหลดและตั้งค่าไอคอน + โลโก้
# ---------------------------------------------------------
if (-not (Test-Path $InstallDir)) { New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null }
$LocalIcon = "$InstallDir\ITG_Icon.ico"
$LocalLogo = "$InstallDir\RobocopyLogo.png"

$host.UI.RawUI.WindowTitle = "Robocopy Rescue - Log Console"
$host.UI.RawUI.BackgroundColor = "Black"; $host.UI.RawUI.ForegroundColor = "Gray"; Clear-Host

Write-Host "==========================================" -ForegroundColor Yellow
Write-Host "   INITIALIZING ASSETS...                 " -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Yellow

$Assets = @{
    "ITG_Icon.ico"     = $IconURL
    "RobocopyLogo.png" = $LogoURL
}

foreach ($file in $Assets.Keys) {
    $destPath = Join-Path $InstallDir $file
    if (-not (Test-Path $destPath) -or (Get-Item $destPath).Length -lt 100) {
        try {
            $wc = New-Object Net.WebClient
            $wc.Headers.Add("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64)")
            $wc.DownloadFile($Assets[$file], $destPath)
            Write-Host " [DOWNLOAD] OK: $file" -ForegroundColor Green
        } catch {
            Write-Host " [ERROR]    Fail to download $file" -ForegroundColor Red
        }
    } else {
        Write-Host " [CACHE]    OK: $file" -ForegroundColor DarkGray
    }
}

if ((Test-Path $LocalIcon) -and $ConsoleHandle) {
    $hIcon = [Win32.User32]::LoadImage([IntPtr]::Zero, $LocalIcon, 1, 0, 0, 0x10)
    if ($hIcon) {
        [Win32.User32]::SendMessage($ConsoleHandle, 0x80, [IntPtr]0, $hIcon) | Out-Null
        [Win32.User32]::SendMessage($ConsoleHandle, 0x80, [IntPtr]1, $hIcon) | Out-Null
    }
}

Write-Host "`n==========================================" -ForegroundColor Green
Write-Host "   Robocopy Rescue (v$AppVersion)         " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host " [INIT] Launching Dual-Tab GUI..." -ForegroundColor Yellow

function Play-Sound($Type) {
    try {
        switch ($Type) {
            "Click" { [System.Media.SystemSounds]::Beep.Play() }
            "Tick"  { [System.Console]::Beep(2000, 20) }
            "Warn"  { [System.Media.SystemSounds]::Hand.Play() }
            "Done"  { [System.Media.SystemSounds]::Asterisk.Play() }
        }
    } catch {}
}

# ฟังก์ชันแปลงขนาดไฟล์ เช่น 500MB, 2GB, 1024KB -> ไบต์ (สำหรับ /MIN และ /MAX ของ Robocopy)
function Convert-SizeToBytes([string]$sizeStr) {
    if ([string]::IsNullOrWhiteSpace($sizeStr)) { return $null }
    $clean = $sizeStr.Trim().ToUpper()
    if ($clean -match '^(\d+(\.\d+)?)\s*(B|KB|K|MB|M|GB|G|TB|T)?$') {
        $num  = [double]$Matches[1]
        $unit = $Matches[3]
        switch ($unit) {
            { $_ -in "KB","K" } { return [int64]($num * 1024) }
            { $_ -in "MB","M" } { return [int64]($num * 1048576) }
            { $_ -in "GB","G" } { return [int64]($num * 1073741824) }
            { $_ -in "TB","T" } { return [int64]($num * 1099511627776) }
            default             { return [int64]$num }
        }
    }
    return $null
}

# ---------------------------------------------------------
# [6] ออกแบบ XAML UI (2 Tabs: Profile Rescue + FastCopy Mode)
# ---------------------------------------------------------
try {
    [xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Robocopy Data Rescue v2.0 - IT Groceries Shop"
        Height="$BaseH" Width="$BaseW"
        WindowStartupLocation="Manual"
        ResizeMode="CanMinimize"
        WindowStyle="SingleBorderWindow"
        Background="#181818">
    <Window.Resources>
        <!-- สไตล์สวิตช์เปิด-ปิดสีฟ้า -->
        <Style x:Key="BlueSwitch" TargetType="{x:Type CheckBox}">
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="{x:Type CheckBox}">
                        <Border x:Name="T" Width="44" Height="24" Background="#3E3E3E" CornerRadius="12" Cursor="Hand">
                            <Border x:Name="D" Width="20" Height="20" Background="White" CornerRadius="10" HorizontalAlignment="Left" Margin="2,0,0,0">
                                <Border.RenderTransform><TranslateTransform x:Name="Tr" X="0"/></Border.RenderTransform>
                            </Border>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsChecked" Value="True">
                                <Trigger.EnterActions>
                                    <BeginStoryboard><Storyboard>
                                        <DoubleAnimation Storyboard.TargetName="Tr" Storyboard.TargetProperty="X" To="20" Duration="0:0:0.15"/>
                                        <ColorAnimation Storyboard.TargetName="T" Storyboard.TargetProperty="Background.Color" To="#2196F3" Duration="0:0:0.15"/>
                                    </Storyboard></BeginStoryboard>
                                </Trigger.EnterActions>
                                <Trigger.ExitActions>
                                    <BeginStoryboard><Storyboard>
                                        <DoubleAnimation Storyboard.TargetName="Tr" Storyboard.TargetProperty="X" To="0" Duration="0:0:0.15"/>
                                        <ColorAnimation Storyboard.TargetName="T" Storyboard.TargetProperty="Background.Color" To="#3E3E3E" Duration="0:0:0.15"/>
                                    </Storyboard></BeginStoryboard>
                                </Trigger.ExitActions>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- สไตล์ปุ่มโค้งมน -->
        <Style x:Key="Btn" TargetType="Button">
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="b" Background="{TemplateBinding Background}" CornerRadius="20">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center" TextElement.FontWeight="Bold"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Opacity" Value="0.85"/></Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- สไตล์ปุ่มเหลี่ยมสไตล์ FastCopy -->
        <Style x:Key="FCBtn" TargetType="Button">
            <Setter Property="Background" Value="#2D2D30"/>
            <Setter Property="Foreground" Value="#F0F0F0"/>
            <Setter Property="BorderBrush" Value="#555555"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="b" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="3" Padding="6,2">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Background" Value="#3E3E42"/></Trigger>
                            <Trigger Property="IsPressed" Value="True"><Setter TargetName="b" Property="Background" Value="#007ACC"/></Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- สไตล์ปุ่มแถบล่าง -->
        <Style x:Key="LabeledBtn" TargetType="Button">
            <Setter Property="Background" Value="#333333"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Height" Value="40"/>
            <Setter Property="Margin" Value="0,0,6,0"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="b" Background="{TemplateBinding Background}" CornerRadius="6" Padding="10,0,10,0">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center" TextElement.FontWeight="Bold" TextElement.FontSize="13"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Opacity" Value="0.85"/></Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- สไตล์ ComboBox โทนมืด -->
        <ControlTemplate x:Key="ComboBoxToggleButton" TargetType="ToggleButton">
            <Border x:Name="Border" CornerRadius="4" Background="#252526" BorderBrush="#0078D7" BorderThickness="1">
                <Path x:Name="Arrow" Fill="#2196F3" HorizontalAlignment="Right" VerticalAlignment="Center" Margin="0,0,8,0" Data="M 0 0 L 4 4 L 8 0 Z"/>
            </Border>
        </ControlTemplate>
        <Style TargetType="{x:Type ComboBox}">
            <Setter Property="Foreground" Value="White"/>
            <Setter Property="FontSize" Value="12.5"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="ComboBox">
                        <Grid>
                            <ToggleButton Name="ToggleButton" Template="{StaticResource ComboBoxToggleButton}" Focusable="false" IsChecked="{Binding Path=IsDropDownOpen,Mode=TwoWay,RelativeSource={RelativeSource TemplatedParent}}" ClickMode="Press"/>
                            <ContentPresenter Name="ContentSite" IsHitTestVisible="False" Content="{TemplateBinding SelectionBoxItem}" Margin="8,3,22,3" VerticalAlignment="Center" HorizontalAlignment="Left"/>
                            <Popup Name="Popup" Placement="Bottom" IsOpen="{TemplateBinding IsDropDownOpen}" AllowsTransparency="True" Focusable="False" PopupAnimation="Slide">
                                <Grid Name="DropDown" SnapsToDevicePixels="True" MinWidth="{TemplateBinding ActualWidth}" MaxHeight="220">
                                    <Border x:Name="DropDownBorder" Background="#252526" BorderThickness="1" BorderBrush="#2196F3"/>
                                    <ScrollViewer Margin="2" SnapsToDevicePixels="True">
                                        <StackPanel IsItemsHost="True" KeyboardNavigation.DirectionalNavigation="Contained"/>
                                    </ScrollViewer>
                                </Grid>
                            </Popup>
                        </Grid>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- สไตล์ช่องกรอก Path -->
        <Style TargetType="TextBox">
            <Setter Property="Background" Value="#252526"/>
            <Setter Property="Foreground" Value="#FFFFFF"/>
            <Setter Property="BorderBrush" Value="#444444"/>
            <Setter Property="Padding" Value="6,4"/>
            <Setter Property="FontSize" Value="12.5"/>
        </Style>

        <!-- สไตล์ TabItem โทนมืด -->
        <Style TargetType="TabItem">
            <Setter Property="Foreground" Value="#AAAAAA"/>
            <Setter Property="FontWeight" Value="Bold"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="TabItem">
                        <Border x:Name="Bd" Background="#222222" BorderBrush="#333333" BorderThickness="1,1,1,0" CornerRadius="6,6,0,0" Padding="14,7" Margin="0,0,4,0">
                            <ContentPresenter ContentSource="Header" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsSelected" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#0078D7"/>
                                <Setter TargetName="Bd" Property="BorderBrush" Value="#2196F3"/>
                                <Setter Property="Foreground" Value="White"/>
                            </Trigger>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="Bd" Property="Opacity" Value="0.9"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
    </Window.Resources>

    <Grid Margin="16,12,16,12">
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>

        <!-- ส่วนหัว: โลโก้ + ชื่อโปรแกรม -->
        <Grid Grid.Row="0" Margin="0,0,0,8">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="Auto"/>
                <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>

            <Border Grid.Column="0" Width="98" Height="52" CornerRadius="8" ClipToBounds="True" Background="#000000" VerticalAlignment="Center">
                <Image x:Name="Logo" Stretch="Uniform" RenderOptions.BitmapScalingMode="HighQuality" RenderTransformOrigin="0.5,0.5">
                    <Image.RenderTransform>
                        <ScaleTransform ScaleX="2.2" ScaleY="2.2"/>
                    </Image.RenderTransform>
                </Image>
            </Border>

            <StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="14,0,0,0">
                <TextBlock x:Name="T_Title" Text="Robocopy Rescue" Foreground="White" FontSize="24" FontWeight="Bold">
                    <TextBlock.Effect><DropShadowEffect Color="#2196F3" BlurRadius="12" Opacity="0.7"/></TextBlock.Effect>
                </TextBlock>
                <TextBlock x:Name="T_Dev" Text="Developed by IT Groceries Shop™ ♥ ♥ ♥" Foreground="#FF4444" FontSize="12.5" FontWeight="Bold" Margin="2,2,0,0"/>
            </StackPanel>
        </Grid>

        <!-- พื้นที่ TabControl (2 Tabs) -->
        <TabControl x:Name="MainTabs" Grid.Row="1" Background="#1A1A1A" BorderBrush="#333333" BorderThickness="1" Padding="10" Margin="0,0,0,10">

            <!-- ========================================================= -->
            <!-- TAB 1: USER PROFILE RESCUE (ฟีเจอร์กู้ User เก่าทั้งหมด)      -->
            <!-- ========================================================= -->
            <TabItem x:Name="Tab1Item" Header="User Profile Rescue">
                <Grid>
                    <Grid.RowDefinitions>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="*"/>
                        <RowDefinition Height="Auto"/>
                    </Grid.RowDefinitions>

                    <!-- ส่วนสแกน Windows/Users และเลือก Path ต้นทาง / ปลายทาง -->
                    <Border Grid.Row="0" Background="#1E1E1E" CornerRadius="6" Padding="10" Margin="0,0,0,8" BorderBrush="#333333" BorderThickness="1">
                        <StackPanel>
                            <TextBlock x:Name="T_ScanLabel" Text="Detected Windows Users (Auto-Scan):" Foreground="#00FFFF" FontSize="12" FontWeight="Bold" Margin="0,0,0,3"/>
                            <Grid Margin="0,0,0,6">
                                <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
                                <ComboBox x:Name="cmbUsers" Grid.Column="0" Height="30" Cursor="Hand"/>
                                <Button x:Name="btnScan" Content="Scan" Grid.Column="1" Width="72" Margin="8,0,0,0" Background="#2E7D32" Foreground="White" BorderThickness="0" Cursor="Hand" FontWeight="Bold"/>
                            </Grid>

                            <TextBlock x:Name="T_SrcLabel" Text="Source Folder (Old Windows User Profile):" Foreground="#CCCCCC" FontSize="12" Margin="0,0,0,3"/>
                            <Grid Margin="0,0,0,6">
                                <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
                                <TextBox x:Name="txtSource" Text="E:\Users\User" Grid.Column="0"/>
                                <Button x:Name="btnBrowseSrc" Content="Browse" Grid.Column="1" Width="72" Margin="8,0,0,0" Background="#0078D7" Foreground="White" BorderThickness="0" Cursor="Hand" FontWeight="Bold"/>
                            </Grid>

                            <TextBlock x:Name="T_DstLabel" Text="Destination Folder (Auto BAK-DD-MM-YY):" Foreground="#CCCCCC" FontSize="12" Margin="0,0,0,3"/>
                            <Grid>
                                <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
                                <TextBox x:Name="txtDest" Text="$DefaultDest" Grid.Column="0"/>
                                <Button x:Name="btnBrowseDst" Content="Browse" Grid.Column="1" Width="72" Margin="8,0,0,0" Background="#0078D7" Foreground="White" BorderThickness="0" Cursor="Hand" FontWeight="Bold"/>
                            </Grid>
                        </StackPanel>
                    </Border>

                    <!-- ส่วนรายการโฟลเดอร์และออปชัน -->
                    <Border Grid.Row="1" Background="#1E1E1E" CornerRadius="6" Padding="10" BorderBrush="#333333" BorderThickness="1">
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <StackPanel>
                                <TextBlock x:Name="T_SecFolders" Text="Select Folders to Copy:" Foreground="#00FFFF" FontSize="12.5" FontWeight="Bold" Margin="0,0,0,5"/>

                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock Text="Desktop" Foreground="White" FontSize="13.5" VerticalAlignment="Center"/><CheckBox x:Name="chkDesktop" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="True"/></Grid>
                                </Border>
                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock Text="Documents" Foreground="White" FontSize="13.5" VerticalAlignment="Center"/><CheckBox x:Name="chkDocuments" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="True"/></Grid>
                                </Border>
                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock Text="Downloads" Foreground="White" FontSize="13.5" VerticalAlignment="Center"/><CheckBox x:Name="chkDownloads" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="True"/></Grid>
                                </Border>
                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock Text="Pictures" Foreground="White" FontSize="13.5" VerticalAlignment="Center"/><CheckBox x:Name="chkPictures" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="True"/></Grid>
                                </Border>
                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock Text="Videos" Foreground="White" FontSize="13.5" VerticalAlignment="Center"/><CheckBox x:Name="chkVideos" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="False"/></Grid>
                                </Border>
                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock Text="Music" Foreground="White" FontSize="13.5" VerticalAlignment="Center"/><CheckBox x:Name="chkMusic" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="False"/></Grid>
                                </Border>
                                <Border Background="#2A2418" CornerRadius="5" Padding="10,5" Margin="0,0,0,8" BorderBrush="#665500" BorderThickness="1">
                                    <Grid><TextBlock x:Name="T_AllProfile" Text="Copy Entire Profile (Ignore checkboxes above)" Foreground="#FFD700" FontSize="12.5" FontWeight="SemiBold" VerticalAlignment="Center"/><CheckBox x:Name="chkAllProfile" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="False"/></Grid>
                                </Border>

                                <TextBlock x:Name="T_SecOptions" Text="Robocopy Options:" Foreground="#00FFFF" FontSize="12.5" FontWeight="Bold" Margin="0,2,0,5"/>

                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock x:Name="T_OptZB" Text="Bypass Permissions (/ZB - Backup Mode)" Foreground="White" FontSize="12.5" VerticalAlignment="Center"/><CheckBox x:Name="chkZB" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="True"/></Grid>
                                </Border>
                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,4">
                                    <Grid><TextBlock x:Name="T_OptAppData" Text="Exclude AppData (/XD AppData)" Foreground="White" FontSize="12.5" VerticalAlignment="Center"/><CheckBox x:Name="chkExcludeAppData" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="True"/></Grid>
                                </Border>
                                <Border Background="#252526" CornerRadius="5" Padding="10,5" Margin="0,0,0,2">
                                    <Grid><TextBlock x:Name="T_OptMT" Text="Fast Multi-Thread Copy (/MT:8)" Foreground="White" FontSize="12.5" VerticalAlignment="Center"/><CheckBox x:Name="chkMultiThread" Style="{StaticResource BlueSwitch}" HorizontalAlignment="Right" IsChecked="True"/></Grid>
                                </Border>
                            </StackPanel>
                        </ScrollViewer>
                    </Border>

                    <!-- แถบปุ่มดำเนินการหลัก: Notepad Admin | Save As .cmd (สีส้ม) | Start Copy -->
                    <Grid Grid.Row="2" Margin="0,10,0,0">
                        <Grid.ColumnDefinitions>
                            <ColumnDefinition Width="Auto"/>
                            <ColumnDefinition Width="*"/>
                            <ColumnDefinition Width="Auto"/>
                        </Grid.ColumnDefinitions>
                        <Button x:Name="btnNotepad" Content="Admin Notepad" Grid.Column="0" Width="165" Height="42" Background="#1565C0" Foreground="White" Style="{StaticResource Btn}" FontSize="13.5"/>
                        <Button x:Name="btnSaveCmd" Content="Save As .cmd" Grid.Column="1" Width="145" Height="42" Background="#FF9800" Foreground="#000000" Style="{StaticResource Btn}" FontSize="13.5" HorizontalAlignment="Center"/>
                        <Button x:Name="btnApply" Content="Start Copy" Grid.Column="2" Width="165" Height="42" Background="#2E7D32" Foreground="White" Style="{StaticResource Btn}" FontSize="14.5"/>
                    </Grid>
                </Grid>
            </TabItem>

            <!-- ========================================================= -->
            <!-- TAB 2: FASTCOPY MODE (หน้าตาถอดแบบ FastCopy + Robocopy)   -->
            <!-- ========================================================= -->
            <TabItem x:Name="Tab2Item" Header="FastCopy Mode">
                <Grid>
                    <Grid.RowDefinitions>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="*"/>
                    </Grid.RowDefinitions>

                    <!-- แถว 1: Source (กล่องหลายบรรทัดเหมือน FastCopy) + ปุ่ม File / Folder -->
                    <Grid Grid.Row="0" Margin="0,0,0,6">
                        <Grid.ColumnDefinitions>
                            <ColumnDefinition Width="68"/>
                            <ColumnDefinition Width="*"/>
                        </Grid.ColumnDefinitions>
                        <StackPanel Grid.Column="0" Margin="0,0,6,0">
                            <Button x:Name="fcBtnSrcFile" Content="File..." Style="{StaticResource FCBtn}" Height="23" FontSize="11.5" Margin="0,0,0,3"/>
                            <Button x:Name="fcBtnSrcDir" Content="Source" Style="{StaticResource FCBtn}" Height="25" FontSize="11.5" FontWeight="Bold"/>
                        </StackPanel>
                        <TextBox x:Name="fcTxtSource" Grid.Column="1" Height="52" AcceptsReturn="True" VerticalScrollBarVisibility="Auto" TextWrapping="NoWrap" FontFamily="Consolas" FontSize="12" ToolTip="รองรับหลาย Path (บรรทัดละ 1 รายการ)"/>
                    </Grid>

                    <!-- แถว 2: DestDir + Mode Dropdown (มุมขวาบนสไตล์ FastCopy) -->
                    <Grid Grid.Row="1" Margin="0,0,0,6">
                        <Grid.ColumnDefinitions>
                            <ColumnDefinition Width="68"/>
                            <ColumnDefinition Width="*"/>
                            <ColumnDefinition Width="165"/>
                        </Grid.ColumnDefinitions>
                        <Button x:Name="fcBtnDstDir" Content="DestDir" Grid.Column="0" Style="{StaticResource FCBtn}" Height="28" FontSize="11.5" FontWeight="Bold" Margin="0,0,6,0"/>
                        <TextBox x:Name="fcTxtDest" Grid.Column="1" Height="28" FontFamily="Consolas" FontSize="12" VerticalContentAlignment="Center" Margin="0,0,6,0"/>
                        <ComboBox x:Name="fcCmbMode" Grid.Column="2" Height="28" SelectedIndex="1" FontWeight="Bold">
                            <ComboBoxItem Content="Diff (No Overwrite)" Background="#252526" Foreground="White"/>
                            <ComboBoxItem Content="Diff (Size/Date)" Background="#252526" Foreground="#00FFFF"/>
                            <ComboBoxItem Content="Diff (Newer)" Background="#252526" Foreground="White"/>
                            <ComboBoxItem Content="Copy (Overwrite all)" Background="#252526" Foreground="White"/>
                            <ComboBoxItem Content="Sync (Size/Date)" Background="#252526" Foreground="#FFD700"/>
                            <ComboBoxItem Content="Move (Overwrite all)" Background="#252526" Foreground="#FF9800"/>
                            <ComboBoxItem Content="Delete All" Background="#252526" Foreground="#FF5252"/>
                        </ComboBox>
                    </Grid>

                    <!-- แถว 3: Filter (Include / Exclude / MinSize / MaxSize) -->
                    <Border Grid.Row="2" Background="#1F1F22" BorderBrush="#38383D" BorderThickness="1" CornerRadius="4" Padding="7,5" Margin="0,0,0,6">
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                            </Grid.RowDefinitions>
                            <Grid Grid.Row="0" Margin="0,0,0,4">
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="52"/>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="52"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>
                                <TextBlock Text="Include" Foreground="#CCCCCC" FontSize="11.5" VerticalAlignment="Center"/>
                                <TextBox x:Name="fcTxtInclude" Grid.Column="1" Height="23" Padding="4,2" FontSize="11.5" Margin="0,0,8,0" ToolTip="เช่น *.jpg;*.mp4;*.docx"/>
                                <TextBlock Text="Exclude" Grid.Column="2" Foreground="#CCCCCC" FontSize="11.5" VerticalAlignment="Center"/>
                                <TextBox x:Name="fcTxtExclude" Grid.Column="3" Height="23" Padding="4,2" FontSize="11.5" Text="$RECYCLE.BIN;System Volume Information" ToolTip="ชื่อไฟล์หรือโฟลเดอร์ที่ต้องการข้าม คั่นด้วย ;"/>
                            </Grid>
                            <Grid Grid.Row="1">
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="52"/>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="52"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>
                                <TextBlock Text="MinSize" Foreground="#CCCCCC" FontSize="11.5" VerticalAlignment="Center"/>
                                <TextBox x:Name="fcTxtMinSize" Grid.Column="1" Height="23" Padding="4,2" FontSize="11.5" Margin="0,0,8,0" ToolTip="เช่น 10MB หรือ 500MB"/>
                                <TextBlock Text="MaxSize" Grid.Column="2" Foreground="#CCCCCC" FontSize="11.5" VerticalAlignment="Center"/>
                                <TextBox x:Name="fcTxtMaxSize" Grid.Column="3" Height="23" Padding="4,2" FontSize="11.5" ToolTip="เช่น 500MB หรือ 2GB (ข้ามไฟล์ใหญ่กว่านี้)"/>
                            </Grid>
                        </Grid>
                    </Border>

                    <!-- แถว 4: FastCopy Options (Buffer, ACL, AltStream, Verify, Wipe, Low Speed) -->
                    <Border Grid.Row="3" Background="#1F1F22" BorderBrush="#38383D" BorderThickness="1" CornerRadius="4" Padding="7,5" Margin="0,0,0,6">
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                            </Grid.RowDefinitions>
                            <StackPanel Grid.Row="0" Orientation="Horizontal" Margin="0,0,0,4">
                                <TextBlock Text="Buffer (MB)" Foreground="#CCCCCC" FontSize="11.5" VerticalAlignment="Center" Margin="0,0,5,0"/>
                                <TextBox x:Name="fcTxtBuffer" Text="128" Width="46" Height="22" Padding="3,1" FontSize="11.5" Margin="0,0,12,0" ToolTip="แปลงเป็น Multi-Thread (/MT) อัตโนมัติ"/>
                                <CheckBox x:Name="fcChkACL" Content="ACL" Foreground="White" FontSize="11.5" VerticalAlignment="Center" IsChecked="False" Margin="0,0,12,0" ToolTip="ก๊อปปี้สิทธิ์ NTFS Permissions (/COPY:DATSO)"/>
                                <CheckBox x:Name="fcChkAltStream" Content="AltStream" Foreground="White" FontSize="11.5" VerticalAlignment="Center" IsChecked="False" Margin="0,0,12,0" ToolTip="ก๊อปปี้ข้อมูลทั้งหมด (/COPYALL)"/>
                                <CheckBox x:Name="fcChkVerify" Content="Verify" Foreground="White" FontSize="11.5" VerticalAlignment="Center" IsChecked="False" ToolTip="แสดงชื่อไฟล์และตรวจสอบความถูกต้อง (/V)"/>
                            </StackPanel>
                            <StackPanel Grid.Row="1" Orientation="Horizontal">
                                <CheckBox x:Name="fcChkSkipEmpty" Content="Skip Empty Dir" Foreground="White" FontSize="11.5" VerticalAlignment="Center" IsChecked="False" Margin="0,0,12,0" ToolTip="ข้ามโฟลเดอร์ว่าง (/S แทน /E)"/>
                                <CheckBox x:Name="fcChkWipe" Content="Wipe &amp; Delete" Foreground="#FF8A80" FontSize="11.5" VerticalAlignment="Center" IsChecked="False" Margin="0,0,12,0" ToolTip="เขียนทับข้อมูลก่อนลบ (สำหรับโหมด Delete All)"/>
                                <CheckBox x:Name="fcChkLowSpeed" Content="Low Speed (HDD Safe)" Foreground="#FFD54F" FontSize="11.5" VerticalAlignment="Center" IsChecked="False" ToolTip="ลดเหลือ 1 เธรด + หน่วงเวลา 20ms กัน HDD 3.5/2.5 ค้าง"/>
                                <CheckBox x:Name="fcChkZB" Content="/ZB Mode" Foreground="#80D8FF" FontSize="11.5" VerticalAlignment="Center" IsChecked="True" Margin="10,0,0,0" ToolTip="ทะลุสิทธิ์ Permission"/>
                            </StackPanel>
                        </Grid>
                    </Border>

                    <!-- แถว 5: ปุ่ม Execute / Listing + แผงสถิติสไตล์ FastCopy -->
                    <Grid Grid.Row="4" Margin="0,0,0,6">
                        <Grid.ColumnDefinitions>
                            <ColumnDefinition Width="125"/>
                            <ColumnDefinition Width="*"/>
                        </Grid.ColumnDefinitions>

                        <StackPanel Grid.Column="0" Margin="0,0,8,0">
                            <Button x:Name="fcBtnExecute" Content="Execute" Height="42" Background="#2E7D32" Foreground="White" FontSize="15" FontWeight="Bold" Style="{StaticResource FCBtn}" Margin="0,0,0,4"/>
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>
                                <Button x:Name="fcBtnListing" Content="Listing" Grid.Column="0" Height="24" FontSize="11" Style="{StaticResource FCBtn}" Margin="0,0,3,0" ToolTip="จำลองรายการไฟล์ที่จะก๊อปปี้ (/L)"/>
                                <Button x:Name="fcBtnClearLog" Content="Clear" Grid.Column="1" Height="24" FontSize="11" Style="{StaticResource FCBtn}"/>
                            </Grid>
                        </StackPanel>

                        <Border Grid.Column="1" Background="#141416" BorderBrush="#38383D" BorderThickness="1" CornerRadius="4" Padding="8,5">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0">
                                    <TextBlock x:Name="fcStatFiles" Text="TotalFiles = 0" Foreground="#E0E0E0" FontFamily="Consolas" FontSize="12" Margin="0,0,0,2"/>
                                    <TextBlock x:Name="fcStatSize"  Text="TotalSize  = 0.0 MB" Foreground="#00E5FF" FontFamily="Consolas" FontSize="12" Margin="0,0,0,2"/>
                                    <TextBlock x:Name="fcStatTime"  Text="TotalTime  = 00:00" Foreground="#BDBDBD" FontFamily="Consolas" FontSize="12"/>
                                </StackPanel>
                                <StackPanel Grid.Column="1">
                                    <TextBlock x:Name="fcStatRate"  Text="TransRate  = 0.0 MB/s" Foreground="#69F0AE" FontFamily="Consolas" FontSize="12" Margin="0,0,0,2"/>
                                    <TextBlock x:Name="fcStatFRate" Text="FileRate   = 0.0 files/s" Foreground="#BDBDBD" FontFamily="Consolas" FontSize="12" Margin="0,0,0,2"/>
                                    <TextBlock x:Name="fcStatErr"   Text="ErrFiles   = 0" Foreground="#FF5252" FontFamily="Consolas" FontSize="12"/>
                                </StackPanel>
                            </Grid>
                        </Border>
                    </Grid>

                    <!-- แถว 6: หน้าต่าง Log ผลลัพธ์ด้านล่างเหมือน FastCopy -->
                    <Border Grid.Row="5" Background="#0D0D0D" BorderBrush="#38383D" BorderThickness="1" CornerRadius="4">
                        <TextBox x:Name="fcTxtLog" Background="#0D0D0D" Foreground="#D4D4D4" BorderThickness="0" IsReadOnly="True" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Auto" FontFamily="Consolas" FontSize="11.5" Text="Ready. (FastCopy Mode powered by Robocopy Engine)"/>
                    </Border>
                </Grid>
            </TabItem>
        </TabControl>

        <!-- แถบปุ่มด้านล่าง: Social, About, Language, EXIT -->
        <Grid Grid.Row="2">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="Auto"/>
                <ColumnDefinition Width="*"/>
                <ColumnDefinition Width="Auto"/>
            </Grid.ColumnDefinitions>
            <StackPanel Orientation="Horizontal" Grid.Column="0">
                <Button x:Name="BF" Style="{StaticResource LabeledBtn}">
                    <StackPanel Orientation="Horizontal">
                        <TextBlock Text="f" Foreground="#1877F2" FontSize="20" FontWeight="Bold" Margin="0,-3,6,0" VerticalAlignment="Center"/>
                        <TextBlock x:Name="T_FB" Text="Facebook" Foreground="White" VerticalAlignment="Center"/>
                    </StackPanel>
                </Button>
                <Button x:Name="BG" Style="{StaticResource LabeledBtn}">
                    <StackPanel Orientation="Horizontal">
                        <Viewbox Width="17" Height="17" Margin="0,0,6,0"><Path Fill="White" Data="M12 .297c-6.63 0-12 5.373-12 12 0 5.303 3.438 9.8 8.205 11.385.6.113.82-.258.82-.577 0-.285-.01-1.04-.015-2.04-3.338.724-4.042-1.61-4.042-1.61C4.422 18.07 3.633 17.7 3.633 17.7c-1.087-.744.084-.729.084-.729 1.205.084 1.838 1.236 1.838 1.236 1.07 1.835 2.809 1.305 3.495.998.108-.776.417-1.305.76-1.605-2.665-.3-5.466-1.332-5.466-5.93 0-1.31.465-2.38 1.235-3.22-.135-.303-.54-1.523.105-3.176 0 0 1.005-.322 3.3 1.23.96-.267 1.98-.399 3-.405 1.02.006 2.04.138 3 .405 2.28-1.552 3.285-1.23 3.285-1.23.645 1.653.24 2.873.12 3.176.765.84 1.23 1.91 1.23 3.22 0 4.61-2.805 5.625-5.475 5.92.42.36.81 1.096.81 2.22 0 1.606-.015 2.896-.015 3.286 0 .315.21.69.825.57C20.565 22.092 24 17.592 24 12.297c0-6.627-5.373-12-12-12"/></Viewbox>
                        <TextBlock x:Name="T_Git" Text="GitHub" Foreground="White" VerticalAlignment="Center"/>
                    </StackPanel>
                </Button>
                <Button x:Name="BAbt" Style="{StaticResource LabeledBtn}" Background="#546E7A">
                    <StackPanel Orientation="Horizontal">
                        <Viewbox Width="17" Height="17" Margin="0,0,6,0"><Path Fill="White" Data="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 17h-2v-2h2v2zm2.07-7.75l-.9.92C13.45 12.9 13 13.5 13 15h-2v-.5c0-1.1.45-2.1 1.17-2.83l1.24-1.26c.37-.36.59-.86.59-1.41 0-1.1-.9-2-2-2s-2 .9-2 2H8c0-2.21 1.79-4 4-4s4 1.79 4 4c0 .88-.36 1.68-.93 2.25z"/></Viewbox>
                        <TextBlock x:Name="T_Abt" Text="About" Foreground="White" VerticalAlignment="Center"/>
                    </StackPanel>
                </Button>
                <Button x:Name="BLang" Style="{StaticResource LabeledBtn}" Background="#444444">
                    <StackPanel Orientation="Horizontal">
                        <Viewbox Width="17" Height="17" Margin="0,0,6,0"><Path Fill="White" Data="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-1 17.93c-3.95-.49-7-3.85-7-7.93 0-.62.08-1.21.21-1.79L9 15v1c0 1.1.9 2 2 2v1.93zm6.9-2.54c-.26-.81-1-1.39-1.9-1.39h-1v-3c0-.55-.45-1-1-1H8v-2h2c.55 0 1-.45 1-1V7h2c1.1 0 2-.9 2-2v-.41c2.93 1.19 5 4.06 5 7.41 0 2.08-.8 3.97-2.1 5.39z"/></Viewbox>
                        <TextBlock x:Name="T_Lang" Text="Language" Foreground="White" VerticalAlignment="Center"/>
                    </StackPanel>
                </Button>
            </StackPanel>
            <Button x:Name="BC" Content="EXIT" Grid.Column="2" Width="85" Height="40" Background="#D32F2F" Foreground="White" Style="{StaticResource Btn}" FontSize="14"/>
        </Grid>
    </Grid>
</Window>
"@

    $reader = (New-Object System.Xml.XmlNodeReader $xaml)
    $Window = [Windows.Markup.XamlReader]::Load($reader)
    try { $Window.Left = $WindowX_WPF; $Window.Top = $WindowY_WPF } catch {}
    if (Test-Path $LocalIcon) { $Window.Icon = $LocalIcon }
    if (Test-Path $LocalLogo) { $Window.FindName("Logo").Source = $LocalLogo }

    # เชื่อมต่อ Control Tab 1
    $Tab1Item          = $Window.FindName("Tab1Item")
    $Tab2Item          = $Window.FindName("Tab2Item")
    $cmbUsers          = $Window.FindName("cmbUsers")
    $btnScan           = $Window.FindName("btnScan")
    $txtSource         = $Window.FindName("txtSource")
    $txtDest           = $Window.FindName("txtDest")
    $btnBrowseSrc      = $Window.FindName("btnBrowseSrc")
    $btnBrowseDst      = $Window.FindName("btnBrowseDst")
    $chkDesktop        = $Window.FindName("chkDesktop")
    $chkDocuments      = $Window.FindName("chkDocuments")
    $chkDownloads      = $Window.FindName("chkDownloads")
    $chkPictures       = $Window.FindName("chkPictures")
    $chkVideos         = $Window.FindName("chkVideos")
    $chkMusic          = $Window.FindName("chkMusic")
    $chkAllProfile     = $Window.FindName("chkAllProfile")
    $chkZB             = $Window.FindName("chkZB")
    $chkExcludeAppData = $Window.FindName("chkExcludeAppData")
    $chkMultiThread    = $Window.FindName("chkMultiThread")
    $btnNotepad        = $Window.FindName("btnNotepad")
    $btnSaveCmd        = $Window.FindName("btnSaveCmd")
    $btnApply          = $Window.FindName("btnApply")

    # เชื่อมต่อ Control Tab 2 (FastCopy Mode)
    $fcBtnSrcFile      = $Window.FindName("fcBtnSrcFile")
    $fcBtnSrcDir       = $Window.FindName("fcBtnSrcDir")
    $fcTxtSource       = $Window.FindName("fcTxtSource")
    $fcBtnDstDir       = $Window.FindName("fcBtnDstDir")
    $fcTxtDest         = $Window.FindName("fcTxtDest")
    $fcCmbMode         = $Window.FindName("fcCmbMode")
    $fcTxtInclude      = $Window.FindName("fcTxtInclude")
    $fcTxtExclude      = $Window.FindName("fcTxtExclude")
    $fcTxtMinSize      = $Window.FindName("fcTxtMinSize")
    $fcTxtMaxSize      = $Window.FindName("fcTxtMaxSize")
    $fcTxtBuffer       = $Window.FindName("fcTxtBuffer")
    $fcChkACL          = $Window.FindName("fcChkACL")
    $fcChkAltStream    = $Window.FindName("fcChkAltStream")
    $fcChkVerify       = $Window.FindName("fcChkVerify")
    $fcChkSkipEmpty    = $Window.FindName("fcChkSkipEmpty")
    $fcChkWipe         = $Window.FindName("fcChkWipe")
    $fcChkLowSpeed     = $Window.FindName("fcChkLowSpeed")
    $fcChkZB           = $Window.FindName("fcChkZB")
    $fcBtnExecute      = $Window.FindName("fcBtnExecute")
    $fcBtnListing      = $Window.FindName("fcBtnListing")
    $fcBtnClearLog     = $Window.FindName("fcBtnClearLog")
    $fcStatFiles       = $Window.FindName("fcStatFiles")
    $fcStatSize        = $Window.FindName("fcStatSize")
    $fcStatTime        = $Window.FindName("fcStatTime")
    $fcStatRate        = $Window.FindName("fcStatRate")
    $fcStatFRate       = $Window.FindName("fcStatFRate")
    $fcStatErr         = $Window.FindName("fcStatErr")
    $fcTxtLog          = $Window.FindName("fcTxtLog")

    # ปุ่มแถบล่าง
    $BF    = $Window.FindName("BF")
    $BG    = $Window.FindName("BG")
    $BAbt  = $Window.FindName("BAbt")
    $BLang = $Window.FindName("BLang")
    $BC    = $Window.FindName("BC")

    # ฟังก์ชันสแกนหา Windows และ Users จากทุกไดรฟ์
    function Scan-WindowsUsers {
        Write-Host "`n [SCAN] Scanning drives for Windows & Users..." -ForegroundColor Cyan
        $cmbUsers.Items.Clear()
        $ExcludeNames = @("Public", "Default", "Default User", "All Users", "defaultuser0")
        $FoundExternal = @()
        $FoundCurrent  = @()

        $Drives = [System.IO.DriveInfo]::GetDrives() | Where-Object { $_.IsReady -and ($_.DriveType -eq 'Fixed' -or $_.DriveType -eq 'Removable') }
        foreach ($drv in $Drives) {
            $root = $drv.RootDirectory.FullName.TrimEnd('\')
            $winPath   = "$root\Windows"
            $usersPath = "$root\Users"

            if ((Test-Path $winPath) -and (Test-Path $usersPath)) {
                Write-Host " [FOUND] Windows detected on $root" -ForegroundColor Green
                $userDirs = Get-ChildItem -Path $usersPath -Directory -ErrorAction SilentlyContinue | Where-Object { $ExcludeNames -notcontains $_.Name }
                foreach ($u in $userDirs) {
                    Write-Host "   -> User: $($u.FullName)" -ForegroundColor Gray
                    if ($root -ieq $env:SystemDrive) {
                        $FoundCurrent += $u.FullName
                    } else {
                        $FoundExternal += $u.FullName
                    }
                }
            }
        }

        $AllFound = $FoundExternal + $FoundCurrent
        if ($AllFound.Count -gt 0) {
            foreach ($path in $AllFound) {
                $item = New-Object System.Windows.Controls.ComboBoxItem
                $item.Content = $path
                $item.Foreground = "White"
                $item.Background = "#252526"
                $cmbUsers.Items.Add($item) | Out-Null
            }
            $cmbUsers.SelectedIndex = 0
            $txtSource.Text = $AllFound[0]
        } else {
            Write-Host " [WARN] No Windows User profiles found." -ForegroundColor Yellow
        }
    }

    # ฟังก์ชันอัปเดตข้อความตามภาษาที่เลือก
    function Update-Language {
        $D = $LangDict[$script:CurrentLang]
        $Window.Title = $D["WinTitle"]
        $Window.FindName("T_Title").Text      = $D["Title"]
        $Window.FindName("T_Dev").Text        = $D["Dev"]
        $Tab1Item.Header                      = $D["Tab1"]
        $Tab2Item.Header                      = $D["Tab2"]
        $Window.FindName("T_ScanLabel").Text  = $D["ScanLabel"]
        $btnScan.Content                      = $D["BtnScan"]
        $Window.FindName("T_SrcLabel").Text   = $D["SrcLabel"]
        $Window.FindName("T_DstLabel").Text   = $D["DstLabel"]
        $btnBrowseSrc.Content                 = $D["Browse"]
        $btnBrowseDst.Content                 = $D["Browse"]
        $Window.FindName("T_SecFolders").Text = $D["SecFolders"]
        $Window.FindName("T_AllProfile").Text = $D["AllProfile"]
        $Window.FindName("T_SecOptions").Text = $D["SecOptions"]
        $Window.FindName("T_OptZB").Text      = $D["OptZB"]
        $Window.FindName("T_OptAppData").Text = $D["OptAppData"]
        $Window.FindName("T_OptMT").Text      = $D["OptMT"]
        $btnNotepad.Content                   = $D["BtnNotepad"]
        $btnSaveCmd.Content                   = $D["BtnSaveCmd"]
        $btnApply.Content                     = $D["BtnStart"]
        $BC.Content                           = $D["BtnExit"]
        $Window.FindName("T_FB").Text         = $D["Facebook"]
        $Window.FindName("T_Git").Text        = $D["GitHub"]
        $Window.FindName("T_Abt").Text        = $D["About"]
        $Window.FindName("T_Lang").Text       = $D["LangLabel"]
    }

    function Select-FolderDialog($initialPath) {
        $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
        if ($initialPath -and (Test-Path $initialPath)) { $dialog.SelectedPath = $initialPath }
        if ($dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { return $dialog.SelectedPath }
        return $null
    }

    Update-Language
    Scan-WindowsUsers
    $fcTxtDest.Text = $DefaultDest

    # =========================================================
    # EVENTS: TAB 1 (User Profile Rescue)
    # =========================================================
    $cmbUsers.Add_SelectionChanged({
        if ($cmbUsers.SelectedItem) {
            $txtSource.Text = $cmbUsers.SelectedItem.Content
            Write-Host " [SELECT] Source set to: $($txtSource.Text)" -ForegroundColor Cyan
        }
    })

    $btnScan.Add_Click({ Play-Sound "Click"; Scan-WindowsUsers })

    $btnBrowseSrc.Add_Click({
        Play-Sound "Click"
        $p = Select-FolderDialog $txtSource.Text
        if ($p) { $txtSource.Text = $p; Write-Host " [PATH] Source set to: $p" -ForegroundColor Cyan }
    })

    $btnBrowseDst.Add_Click({
        Play-Sound "Click"
        $p = Select-FolderDialog $txtDest.Text
        if ($p) {
            $cleanP = $p.TrimEnd('\')
            if ($cleanP -notmatch "BAK-\d{2}-\d{2}-\d{2}$") { $cleanP = "$cleanP\$DateTag" }
            $txtDest.Text = $cleanP
            Write-Host " [PATH] Target set to: $cleanP" -ForegroundColor Cyan
        }
    })

    $btnNotepad.Add_Click({
        Play-Sound "Click"
        Write-Host " [ACTION] Launching Notepad as Administrator (Use Ctrl+O -> All Files)..." -ForegroundColor Cyan
        Start-Process notepad.exe -Verb RunAs
    })

    $btnSaveCmd.Add_Click({
        Play-Sound "Click"
        $D = $LangDict[$script:CurrentLang]
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Title = "Save Offline Hybrid Script (.cmd)"
        $sfd.Filter = "Windows Command Script (*.cmd)|*.cmd"
        $sfd.FileName = "RobocopyRescue.cmd"
        $sfd.InitialDirectory = [Environment]::GetFolderPath("Desktop")

        if ($sfd.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
            try {
                Write-Host " [SAVE] Preparing offline .cmd script..." -ForegroundColor Yellow
                $rawCode = ""
                if ($TargetFile -and (Test-Path $TargetFile)) {
                    $rawCode = [System.IO.File]::ReadAllText($TargetFile, [System.Text.Encoding]::UTF8)
                } else {
                    $wc = New-Object System.Net.WebClient
                    $wc.Encoding = [System.Text.Encoding]::UTF8
                    $rawCode = $wc.DownloadString($SelfURL)
                }

                $rawCode = $rawCode.TrimStart([char]0xFEFF)
                $hybridHeader = "<# : hybrid batch + powershell script`r`n@echo off`r`nmode con: cols=85 lines=20`r`npowershell -noprofile -c `"`$param='%*';`$ScriptPath='%~f0';iex((Get-Content('%~f0') -Raw -Encoding UTF8))`"`r`nexit /b`r`n#>`r`n`r`n"
                if ($rawCode -notmatch "^<#\s*:\s*hybrid") { $rawCode = $hybridHeader + $rawCode }

                $utf8NoBom = New-Object System.Text.UTF8Encoding $False
                [System.IO.File]::WriteAllText($sfd.FileName, $rawCode, $utf8NoBom)

                Write-Host " [SAVE] Saved to: $($sfd.FileName)" -ForegroundColor Green
                Play-Sound "Done"
                [System.Windows.MessageBox]::Show("$($D['SaveOK'])$($sfd.FileName)", "Success", "OK", "Information") | Out-Null
            } catch {
                Play-Sound "Warn"
                Write-Host " [ERROR] Save failed: $_" -ForegroundColor Red
                [System.Windows.MessageBox]::Show("$($D['SaveErr'])$_", "Error", "OK", "Error") | Out-Null
            }
        }
    })

    $btnApply.Add_Click({
        Play-Sound "Click"
        $D   = $LangDict[$script:CurrentLang]
        $src = $txtSource.Text.Trim().TrimEnd('\')
        $dst = $txtDest.Text.Trim().TrimEnd('\')

        # ป้องกันบั๊ก Root Drive เช่น "D:\" -> "D:\."
        $srcSafe = if ($src -match '^[A-Za-z]:$') { "$src\." } else { $src }
        $dstSafe = if ($dst -match '^[A-Za-z]:$') { "$dst\." } else { $dst }

        if (-not (Test-Path $src)) {
            Play-Sound "Warn"
            Write-Host " [ERROR] Source not found: $src" -ForegroundColor Red
            [System.Windows.MessageBox]::Show("$($D['ErrNoSrc']) $src", "Error", "OK", "Error") | Out-Null
            return
        }

        $flags = "/E /COPY:DAT /R:1 /W:1"
        if ($chkZB.IsChecked)             { $flags += " /ZB" }
        if ($chkExcludeAppData.IsChecked) { $flags += " /XD AppData" }
        if ($chkMultiThread.IsChecked)    { $flags += " /MT:8" }

        $commands = @()
        if ($chkAllProfile.IsChecked) {
            $commands += "robocopy `"$srcSafe`" `"$dstSafe`" $flags"
        } else {
            $folders = @()
            if ($chkDesktop.IsChecked)   { $folders += "Desktop" }
            if ($chkDocuments.IsChecked) { $folders += "Documents" }
            if ($chkDownloads.IsChecked) { $folders += "Downloads" }
            if ($chkPictures.IsChecked)  { $folders += "Pictures" }
            if ($chkVideos.IsChecked)    { $folders += "Videos" }
            if ($chkMusic.IsChecked)     { $folders += "Music" }

            if ($folders.Count -eq 0) {
                Play-Sound "Warn"
                [System.Windows.MessageBox]::Show($D["WarnNoFld"], "Warning", "OK", "Warning") | Out-Null
                return
            }

            foreach ($f in $folders) {
                $commands += "robocopy `"$src\$f`" `"$dst\$f`" $flags"
            }
        }

        $fullCmd = ($commands -join " & ") + " & echo. & echo [DONE] Backup process finished! & pause"
        Write-Host "`n [RUN] Executing Robocopy in elevated CMD..." -ForegroundColor Green
        Write-Host " [CMD] $fullCmd" -ForegroundColor DarkGray
        Start-Process cmd.exe -ArgumentList "/c $fullCmd" -Verb RunAs
        Play-Sound "Done"
    })

    # =========================================================
    # EVENTS: TAB 2 (FastCopy Mode - Robocopy Engine)
    # =========================================================
    $script:FCProcess = $null
    $script:FCStopRequested = $false

    $fcBtnSrcFile.Add_Click({
        Play-Sound "Click"
        $ofd = New-Object System.Windows.Forms.OpenFileDialog
        $ofd.Title = "Select Source File(s)"
        $ofd.Multiselect = $true
        if ($ofd.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
            $existing = $fcTxtSource.Text.Trim()
            $added = ($ofd.FileNames -join "`r`n")
            $fcTxtSource.Text = if ($existing) { "$existing`r`n$added" } else { $added }
        }
    })

    $fcBtnSrcDir.Add_Click({
        Play-Sound "Click"
        $p = Select-FolderDialog $null
        if ($p) {
            $existing = $fcTxtSource.Text.Trim()
            $fcTxtSource.Text = if ($existing) { "$existing`r`n$p" } else { $p }
        }
    })

    $fcBtnDstDir.Add_Click({
        Play-Sound "Click"
        $p = Select-FolderDialog $fcTxtDest.Text
        if ($p) { $fcTxtDest.Text = $p }
    })

    $fcBtnClearLog.Add_Click({
        Play-Sound "Click"
        $fcTxtLog.Clear()
        $fcStatFiles.Text = "TotalFiles = 0"
        $fcStatSize.Text  = "TotalSize  = 0.0 MB"
        $fcStatTime.Text  = "TotalTime  = 00:00"
        $fcStatRate.Text  = "TransRate  = 0.0 MB/s"
        $fcStatFRate.Text = "FileRate   = 0.0 files/s"
        $fcStatErr.Text   = "ErrFiles   = 0"
    })

    function Start-FastCopyEngine([bool]$IsListingOnly) {
        $D = $LangDict[$script:CurrentLang]

        # หากกำลังรันอยู่ กดปุ่มเดิมจะสั่ง Stop ทันที
        if ($script:FCProcess -and -not $script:FCProcess.HasExited) {
            $script:FCStopRequested = $true
            try { $script:FCProcess.Kill() } catch {}
            $fcTxtLog.AppendText("`r`n[STOP] Stopped by user.`r`n")
            return
        }

        $srcLines = $fcTxtSource.Text -split "`r?`n" | ForEach-Object { $_.Trim().Trim('"') } | Where-Object { $_ -ne "" }
        if ($srcLines.Count -eq 0) {
            Play-Sound "Warn"
            [System.Windows.MessageBox]::Show($D["FC_NoSrc"], "FastCopy Mode", "OK", "Warning") | Out-Null
            return
        }

        $modeIdx = $fcCmbMode.SelectedIndex
        $dstRaw  = $fcTxtDest.Text.Trim().Trim('"').TrimEnd('\')

        # โหมด 6 = Delete All ไม่ต้องใช้ DestDir
        if ($modeIdx -ne 6 -and [string]::IsNullOrWhiteSpace($dstRaw)) {
            Play-Sound "Warn"
            [System.Windows.MessageBox]::Show($D["FC_NoDst"], "FastCopy Mode", "OK", "Warning") | Out-Null
            return
        }

        # แจ้งเตือนยืนยันสำหรับโหมด Sync (/MIR) และ Delete All
        if (-not $IsListingOnly) {
            if ($modeIdx -eq 4) {
                $ans = [System.Windows.MessageBox]::Show($D["FC_ConfirmMir"], "Sync Confirmation", "YesNo", "Warning")
                if ($ans -ne "Yes") { return }
            } elseif ($modeIdx -eq 6) {
                $ans = [System.Windows.MessageBox]::Show($D["FC_ConfirmDel"], "Delete Confirmation", "YesNo", "Warning")
                if ($ans -ne "Yes") { return }
            }
        }

        # สร้างชุดพารามิเตอร์ Robocopy ตามการตั้งค่าสไตล์ FastCopy
        $baseFlags = New-Object System.Collections.Generic.List[string]
        if ($fcChkSkipEmpty.IsChecked) { $baseFlags.Add("/S") } else { $baseFlags.Add("/E") }
        if ($fcChkZB.IsChecked)        { $baseFlags.Add("/ZB") }

        # สิทธิ์ ACL / AltStream
        if ($fcChkAltStream.IsChecked) { $baseFlags.Add("/COPYALL") }
        elseif ($fcChkACL.IsChecked)   { $baseFlags.Add("/COPY:DATSO") }
        else                           { $baseFlags.Add("/COPY:DAT") }

        # โหมดการทำงาน 7 แบบ
        switch ($modeIdx) {
            0 { $baseFlags.Add("/XC"); $baseFlags.Add("/XN"); $baseFlags.Add("/XO") } # Diff (No Overwrite)
            1 { }                                                                     # Diff (Size/Date) - Default Robocopy
            2 { $baseFlags.Add("/XO") }                                               # Diff (Newer)
            3 { $baseFlags.Add("/IS"); $baseFlags.Add("/IT") }                        # Copy (Overwrite all)
            4 { $baseFlags.Add("/MIR") }                                              # Sync (Size/Date)
            5 { $baseFlags.Add("/MOVE") }                                             # Move (Overwrite all)
        }

        # Buffer -> แปลงเป็นจำนวน Thread (/MT) หรือโหมด Low Speed ถนอม HDD
        if ($fcChkLowSpeed.IsChecked) {
            $baseFlags.Add("/MT:1")
            $baseFlags.Add("/IPG:20")
        } else {
            $bufVal = 128
            [int]::TryParse($fcTxtBuffer.Text, [ref]$bufVal) | Out-Null
            $mt = [Math]::Max(1, [Math]::Min(32, [int]($bufVal / 16)))
            $baseFlags.Add("/MT:$mt")
        }

        $baseFlags.Add("/R:1")
        $baseFlags.Add("/W:1")
        $baseFlags.Add("/NP")
        $baseFlags.Add("/BYTES")
        if ($IsListingOnly) { $baseFlags.Add("/L") }

        # ตัวกรองขนาดไฟล์ (MinSize / MaxSize)
        $minBytes = Convert-SizeToBytes $fcTxtMinSize.Text
        $maxBytes = Convert-SizeToBytes $fcTxtMaxSize.Text
        if ($minBytes) { $baseFlags.Add("/MIN:$minBytes") }
        if ($maxBytes) { $baseFlags.Add("/MAX:$maxBytes") }

        # ตัวกรอง Exclude (โฟลเดอร์และไฟล์)
        $exItems = $fcTxtExclude.Text -split ';' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
        if ($exItems.Count -gt 0) {
            $baseFlags.Add("/XD")
            foreach ($ex in $exItems) { $baseFlags.Add("`"$ex`"") }
            $baseFlags.Add("/XF")
            foreach ($ex in $exItems) { $baseFlags.Add("`"$ex`"") }
        }

        # ตัวกรอง Include (*.jpg;*.mp4)
        $incItems = $fcTxtInclude.Text -split ';' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }

        # เริ่มต้นการทำงาน
        Play-Sound "Click"
        $script:FCStopRequested = $false
        $fcBtnExecute.Content = $D["FC_Stop"]
        $fcBtnExecute.Background = "#D32F2F"
        $fcBtnListing.IsEnabled = $false
        $fcTxtLog.Clear()

        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $totalFilesCopied = 0
        $totalBytesCopied = [int64]0
        $totalErrors      = 0

        $modeName = $fcCmbMode.SelectedItem.Content
        $prefixTag = if ($IsListingOnly) { "[LISTING SIMULATION]" } else { "[START]" }
        $fcTxtLog.AppendText("$prefixTag Mode: $modeName`r`n")
        Write-Host "`n [FastCopy Mode] $prefixTag Mode: $modeName" -ForegroundColor Cyan

        foreach ($srcItem in $srcLines) {
            if ($script:FCStopRequested) { break }
            if (-not (Test-Path $srcItem)) {
                $fcTxtLog.AppendText("[ERROR] Path not found: $srcItem`r`n")
                $totalErrors++
                continue
            }

            # กรณีโหมด Delete All (6)
            if ($modeIdx -eq 6) {
                $fcTxtLog.AppendText("[DELETE] Target: $srcItem`r`n")
                if (-not $IsListingOnly) {
                    try {
                        if ((Get-Item $srcItem).PSIsContainer) {
                            # ใช้ Robocopy /MIR กับโฟลเดอร์ว่างเพื่อลบโฟลเดอร์ขนาดใหญ่ที่ติดสิทธิ์ได้ไวกว่า Remove-Item
                            $emptyTmp = Join-Path $env:TEMP ("ITG_Empty_" + [guid]::NewGuid().ToString("N"))
                            New-Item -ItemType Directory -Path $emptyTmp -Force | Out-Null
                            $delProc = Start-Process "robocopy.exe" -ArgumentList "`"$emptyTmp`" `"$srcItem`" /MIR /ZB /R:1 /W:1 /NFL /NDL /NJH /NJS" -NoNewWindow -Wait -PassThru
                            Remove-Item $emptyTmp -Force -ErrorAction SilentlyContinue
                            Remove-Item $srcItem -Recurse -Force -ErrorAction SilentlyContinue
                        } else {
                            if ($fcChkWipe.IsChecked) {
                                $len = (Get-Item $srcItem).Length
                                if ($len -gt 0 -and $len -lt 104857600) {
                                    $zeros = New-Object byte[] $len
                                    [System.IO.File]::WriteAllBytes($srcItem, $zeros)
                                }
                            }
                            Remove-Item $srcItem -Force
                        }
                        $fcTxtLog.AppendText("[OK] Deleted: $srcItem`r`n")
                    } catch {
                        $fcTxtLog.AppendText("[ERR] Failed to delete: $_`r`n")
                        $totalErrors++
                    }
                }
                continue
            }

            # ตรวจสอบว่าต้นทางเป็น "ไฟล์เดี่ยว" หรือ "โฟลเดอร์"
            $itemObj = Get-Item $srcItem -ErrorAction SilentlyContinue
            $runSrc  = ""
            $runDst  = ""
            $fileMasks = @()

            if ($itemObj.PSIsContainer) {
                $cleanSrc = $srcItem.TrimEnd('\')
                # ป้องกันบั๊ก Root Drive เช่น "D:\" -> "D:\."
                $runSrc = if ($cleanSrc -match '^[A-Za-z]:$') { "$cleanSrc\." } else { $cleanSrc }
                # ถ้ามีหลาย Source ให้สร้างโฟลเดอร์ชื่อเดียวกับต้นทางในปลายทาง (เหมือน FastCopy)
                if ($srcLines.Count -gt 1 -and $cleanSrc -notmatch '^[A-Za-z]:$') {
                    $runDst = Join-Path $dstRaw $itemObj.Name
                } else {
                    $runDst = if ($dstRaw -match '^[A-Za-z]:$') { "$dstRaw\." } else { $dstRaw }
                }
                if ($incItems.Count -gt 0) { $fileMasks = $incItems }
            } else {
                # กรณีเลือกเป็นไฟล์เดี่ยว
                $runSrc = $itemObj.DirectoryName
                $runDst = if ($dstRaw -match '^[A-Za-z]:$') { "$dstRaw\." } else { $dstRaw }
                $fileMasks = @("`"$($itemObj.Name)`"")
            }

            $argList = New-Object System.Collections.Generic.List[string]
            $argList.Add("`"$runSrc`"")
            $argList.Add("`"$runDst`"")
            foreach ($fm in $fileMasks) { $argList.Add($fm) }
            foreach ($bf in $baseFlags) { $argList.Add($bf) }

            $cmdArgs = $argList -join " "
            $fcTxtLog.AppendText("CMD > robocopy $cmdArgs`r`n")
            Write-Host " [CMD] robocopy $cmdArgs" -ForegroundColor DarkGray

            # รัน Robocopy แบบดักจับ Output Real-time เพื่ออัปเดตตัวเลขสถิติและ Log
            $psi = New-Object System.Diagnostics.ProcessStartInfo
            $psi.FileName = "robocopy.exe"
            $psi.Arguments = $cmdArgs
            $psi.UseShellExecute = $false
            $psi.RedirectStandardOutput = $true
            $psi.RedirectStandardError  = $true
            $psi.CreateNoWindow = $true
            $psi.StandardOutputEncoding = [System.Text.Encoding]::UTF8

            $proc = New-Object System.Diagnostics.Process
            $proc.StartInfo = $psi
            $script:FCProcess = $proc
            $proc.Start() | Out-Null

            $lastUiUpdate = [DateTime]::Now
            while (-not $proc.StandardOutput.EndOfStream) {
                $line = $proc.StandardOutput.ReadLine()
                if ($null -eq $line) { continue }
                $trimLine = $line.Trim()

                # ดักจับสรุปสถิติท้ายตารางของ Robocopy (Files : / Bytes :)
                if ($trimLine -match '^Files\s*:\s*\d+\s+(\d+)\s+\d+\s+\d+\s+(\d+)') {
                    $totalFilesCopied += [int64]$Matches[1]
                    $totalErrors      += [int64]$Matches[2]
                } elseif ($trimLine -match '^Bytes\s*:\s*\d+\s+(\d+)') {
                    $totalBytesCopied += [int64]$Matches[1]
                } elseif ($trimLine -match '^\d+(\.\d+)?%$') {
                    # ข้ามบรรทัดเปอร์เซ็นต์ย่อยเพื่อไม่ให้ UI หน่วง
                } elseif ($trimLine -ne "") {
                    if ($fcChkVerify.IsChecked -or $IsListingOnly -or $trimLine -match '^(New File|Newer|Older|ERROR|Dirs|Files|Bytes|Times|Speed)') {
                        $fcTxtLog.AppendText("$line`r`n")
                    }
                }

                # อัปเดตตัวเลขสถิติบนหน้าจอทุกๆ 120ms (ไม่ให้ UI ค้าง)
                if (([DateTime]::Now - $lastUiUpdate).TotalMilliseconds -ge 120) {
                    $sec = [Math]::Max(0.1, $sw.Elapsed.TotalSeconds)
                    $mb  = $totalBytesCopied / 1048576.0
                    $rate = $mb / $sec
                    $frate = $totalFilesCopied / $sec

                    $fcStatFiles.Text = "TotalFiles = $totalFilesCopied"
                    $fcStatSize.Text  = ("TotalSize  = {0:N1} MB" -f $mb)
                    $fcStatTime.Text  = ("TotalTime  = {0:mm\:ss}" -f $sw.Elapsed)
                    $fcStatRate.Text  = ("TransRate  = {0:N1} MB/s" -f $rate)
                    $fcStatFRate.Text = ("FileRate   = {0:N1} files/s" -f $frate)
                    $fcStatErr.Text   = "ErrFiles   = $totalErrors"
                    $fcTxtLog.ScrollToEnd()
                    [System.Windows.Forms.Application]::DoEvents()
                    $lastUiUpdate = [DateTime]::Now
                }
            }
            $proc.WaitForExit()
        }

        $sw.Stop()
        $secFinal  = [Math]::Max(0.1, $sw.Elapsed.TotalSeconds)
        $mbFinal   = $totalBytesCopied / 1048576.0
        $rateFinal = $mbFinal / $secFinal
        $frFinal   = $totalFilesCopied / $secFinal

        $fcStatFiles.Text = "TotalFiles = $totalFilesCopied"
        $fcStatSize.Text  = ("TotalSize  = {0:N1} MB" -f $mbFinal)
        $fcStatTime.Text  = ("TotalTime  = {0:mm\:ss}" -f $sw.Elapsed)
        $fcStatRate.Text  = ("TransRate  = {0:N1} MB/s" -f $rateFinal)
        $fcStatFRate.Text = ("FileRate   = {0:N1} files/s" -f $frFinal)
        $fcStatErr.Text   = "ErrFiles   = $totalErrors"

        $fcTxtLog.AppendText("==================================================`r`n")
        $fcTxtLog.AppendText("[DONE] Finished in $($sw.Elapsed.ToString('mm\:ss')) | Files: $totalFilesCopied | Size: $([math]::Round($mbFinal,2)) MB | Errors: $totalErrors`r`n")
        $fcTxtLog.ScrollToEnd()

        $fcBtnExecute.Content = $D["FC_Exec"]
        $fcBtnExecute.Background = "#2E7D32"
        $fcBtnListing.IsEnabled = $true
        $script:FCProcess = $null
        Play-Sound "Done"
    }

    $fcBtnExecute.Add_Click({ Start-FastCopyEngine -IsListingOnly $false })
    $fcBtnListing.Add_Click({ Start-FastCopyEngine -IsListingOnly $true })

    # =========================================================
    # EVENTS: แถบปุ่มด้านล่าง (Social / About / Language / Exit)
    # =========================================================
    $BF.Add_Click({ Play-Sound "Click"; Start-Process $FacebookURL })
    $BG.Add_Click({ Play-Sound "Click"; Start-Process $GitHubRepo })
    $BAbt.Add_Click({ Play-Sound "Click"; [System.Windows.MessageBox]::Show($LangDict[$script:CurrentLang]["AboutMsg"], "About", "OK", "Information") | Out-Null })
    $BLang.Add_Click({
        $script:CurrentLang = if ($script:CurrentLang -eq "EN") { "TH" } else { "EN" }
        Play-Sound "Click"
        Update-Language
        Write-Host " [LANG] Switched to: $script:CurrentLang" -ForegroundColor DarkCyan
    })

    $CleanupAndExit = {
        if ($script:FCProcess -and -not $script:FCProcess.HasExited) {
            try { $script:FCProcess.Kill() } catch {}
        }
        Write-Host "`n [EXIT] Clean & Bye !!" -ForegroundColor Cyan
        if ($PSCommandPath -eq $TempScript) {
            Start-Process "cmd.exe" -ArgumentList "/c timeout /t 2 >nul & del `"$TempScript`"" -WindowStyle Hidden
        }
        [Environment]::Exit(0)
    }
    $BC.Add_Click({ Play-Sound "Click"; $Window.Close() })
    $Window.Add_Closed($CleanupAndExit)

    $Window.ShowDialog() | Out-Null

} catch {
    Write-Host "`n [FATAL ERROR] The application crashed:" -ForegroundColor Red
    Write-Host " $_" -ForegroundColor Red
    Write-Host "`n Press Enter to exit..." -ForegroundColor Gray
    Read-Host
}
