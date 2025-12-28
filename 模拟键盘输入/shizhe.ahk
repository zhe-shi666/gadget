#z::
#NoEnv  ; 避免检查空变量
SendMode Input  ; 更快的发送方式
SetKeyDelay, 50, 10  ; 按键延迟（模拟人工输入）

; 按下 F1 时触发
F1::
    ; 备份剪贴板内容（防止被后续操作覆盖）
    ClipSaved := ClipboardAll  
    
    ; 获取剪贴板文本（如果是文件/图片会跳过）
    Clipboard := Clipboard  
    ClipWait, 1  ; 等待剪贴板数据（1秒超时）
    
    if (ErrorLevel) {
        MsgBox, 剪贴板无文本或获取超时！
        return
    }

    ; 模拟键盘输入（逐字符输入，避免被检测为脚本）
    Loop, Parse, Clipboard
    {
        SendInput, %A_LoopField%  ; 发送当前字符
        Random, randDelay, 30, 100  ; 随机延迟（30~100毫秒）
        Sleep, %randDelay%  ; 更自然的输入间隔
    }

    ; 恢复剪贴板（可选）
    Clipboard := ClipSaved  
Return