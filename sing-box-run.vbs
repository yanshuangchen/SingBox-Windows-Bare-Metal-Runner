Option Explicit

Const SINGBOX_DIR  = "D:\Program Files\sing-box"
Const SINGBOX_EXE  = "sing-box.exe"
Const SINGBOX_ARGS = " run -c config.json"

Dim wmi, shell

Set wmi   = GetObject("winmgmts:root\cimv2")
Set shell = CreateObject("WScript.Shell")

' -------------------------------------------------------
' 函数：检查 sing-box 是否在运行
' -------------------------------------------------------
Function IsSingBoxRunning()
    Dim procs, p
    On Error Resume Next
    Set procs = wmi.ExecQuery( _
        "SELECT * FROM Win32_Process WHERE Name='" & SINGBOX_EXE & "'", "WQL", 48)

    If Err.Number <> 0 Then
        ' 查询出错就当作没在运行，避免 80004005 中断
        Err.Clear
        IsSingBoxRunning = False
        Exit Function
    End If

    IsSingBoxRunning = False
    For Each p In procs
        IsSingBoxRunning = True
        Exit For
    Next
    On Error GoTo 0
End Function

' -------------------------------------------------------
' 主逻辑
' -------------------------------------------------------
Dim ret

If IsSingBoxRunning() Then

    ret = MsgBox("sing-box is running." & vbCrLf & vbCrLf & _
                 "Click Yes to stop, No to keep running.", _
                 vbQuestion + vbYesNo, "sing-box")

    If ret = vbYes Then
        Dim procs, p
        On Error Resume Next
        Set procs = wmi.ExecQuery( _
            "SELECT * FROM Win32_Process WHERE Name='" & SINGBOX_EXE & "'", "WQL", 48)

        If Err.Number = 0 Then
            For Each p In procs
                p.Terminate
            Next
        Else
            Err.Clear
        End If
        On Error GoTo 0

        MsgBox "sing-box stopped (or no process found).", vbInformation, "sing-box"
    End If

Else

    ret = MsgBox("sing-box is not running." & vbCrLf & vbCrLf & _
                 "Click Yes to start, No to keep stopped.", _
                 vbQuestion + vbYesNo, "sing-box")

    If ret = vbYes Then
        Dim cmd
        On Error Resume Next

        ' 用 cmd 中转，等价于你手动输入的命令，不会弹出窗口
        cmd = "cmd /c ""cd /d """ & SINGBOX_DIR & """ && " & _
              """" & SINGBOX_EXE & """" & SINGBOX_ARGS & """"

        shell.Run cmd, 0, False

        ' 不再关心 shell.Run 的返回错误，避免 800704C7
        On Error GoTo 0

        ' 稍微等一下再提示
        WScript.Sleep 700

        If IsSingBoxRunning() Then
            MsgBox "sing-box started.", vbInformation, "sing-box"
        Else
            MsgBox "Tried to start sing-box, but process not detected." & vbCrLf & _
                   "If sing-box is controlled by other tools, you can ignore this.", _
                   vbExclamation, "sing-box"
        End If
    End If

End If