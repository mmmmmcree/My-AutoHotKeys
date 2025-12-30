#NoEnv  ; 推荐用于运行前清理环境
SendMode Input  ; 更快的发送模式

esc_presses := 0  ; 初始化计数器，用于跟踪Esc键的点击次数
wheel_counter := 0  ; 初始化滚动计数器，用于跟踪滚动次数
step_size := 150
; 设置放大或缩小的步长
zoom_size := 130

right_cnt := 0
~Right::
    right_cnt++
    SetTimer, HandleRight, -150
return

HandleRight:
    if (right_cnt = 2) {
        Send, {Media_Next}
    }
    right_cnt := 0
return

left_cnt := 0
~Left::
    left_cnt++
    SetTimer, HandleLeft, -150
return

HandleLeft:
    if (left_cnt = 2) {
        Send, {Media_Prev}
    }
    left_cnt := 0
return



!WheelUp::
    WinGetPos, X, Y, Width, Height, A
    NewHeight := Height + zoom_size
    WinMove, A,, X, Y, Width, NewHeight
return

!WheelDown::
    WinGetPos, X, Y, Width, Height, A
    NewHeight := Height - zoom_size
    WinMove, A,, X, Y, Width, NewHeight
return

^!WheelUp::
    WinGetPos, X, Y, Width, Height, A
    NewWidth := Width + zoom_size
    NewHeight := Height + zoom_size
    WinMove, A,, X, Y, NewWidth, NewHeight
return

^!WheelDown::
    WinGetPos, X, Y, Width, Height, A
    NewWidth := max(Width - zoom_size, 100)
    NewHeight := max(Height - zoom_size, 100)
    WinMove, A,, X, Y, NewWidth, NewHeight
return

mbutton_pressed := 0

~MButton::  
    mbutton_pressed++  
    SetTimer, HandleMButtonPressed, -300
return

HandleMButtonPressed:
    if (mbutton_pressed >= 2) {
        WinClose, A
    }
    mbutton_pressed := 0  ; 重置计数器
return

#Esc::
    MouseGetPos, , , window_under_mouse
    WinClose, ahk_id %window_under_mouse%  ; 恢复窗口（如果最大化或最小化）
return

~Esc::  
    esc_presses++  
    SetTimer, HandleEsc, -300
return

^Esc::  ; Ctrl + Esc
    WinGet, WinState, MinMax, A
    if (WinState = 1)
        WinRestore, A  ; 如果已最大化，则还原
    else
        WinMaximize, A  ; 否则最大化
return

HandleEsc:
    if (esc_presses = 2) {
        WinMinimize, A
    } else if (esc_presses > 2) {
        WinClose, A
    }
    esc_presses := 0  ; 重置计数器
return

#MButton::
    MouseGetPos, , , window_under_mouse
    WinClose, ahk_id %window_under_mouse%  ; 关闭窗口
return


#Down::  ; 监听 Win + ↓ 快捷键
    WinMinimizeAll
return

#Up::  ; 监听 Win + ↑ 快捷键
    WinGet, windows, List
    Loop, %windows%
    {
        this_ID := windows%A_Index%
        WinRestore, ahk_id %this_ID%
    }
return

#Space::  ; 监听 Win + 空格 快捷键
    Send, {Media_Play_Pause}
return

~RButton & WheelUp::  ; 监听 Win + 鼠标向上滚动
    MouseGetPos, , , window_under_mouse
    WinRestore, ahk_id %window_under_mouse%  ; 恢复窗口（如果最大化或最小化）
    WinMaximize, ahk_id %window_under_mouse%  ; 然后最大化窗口
return

~RButton & WheelDown::  ; 监听 Win + 鼠标向下滚动
    wheel_counter++  ; 每次滚动递增计数器
    SetTimer, HandleWheelDown, -200
return

HandleWheelDown:
    MouseGetPos, , , window_under_mouse  ; 获取鼠标下的窗口句柄
    if (wheel_counter <= 4)  ; 
    {
        WinRestore, ahk_id %window_under_mouse%; 恢复窗口至正常大小
    }
    else
    {
        WinMinimize,  ahk_id %window_under_mouse%; 最小化窗口
    }
    wheel_counter := 0  ; 重置计数器
return

CapsLock & v::
    if (WinExist("ahk_exe Code.exe")) {
        WinActivate
        return
    }
    clipboard := ""  ; Empty the clipboard to use it for storing the folder path
    Send, ^+c
    ClipWait, 0.2
    if ErrorLevel {
        Send, ^a
        ClipWait, 0.2
        Send, ^c
        ClipWait, 0.2
    }
    if ErrorLevel
    {
        folderPath := ""
    }
    else
    {
        folderPath := clipboard
    }
    Run, "D:\Microsoft VS Code\Code.exe" "%folderPath%"
return

CapsLock & f::
if !WinExist("ahk_exe Files.exe")
{
    Run "C:\Program Files\WindowsApps\49306atecsolution.FilesUWP_3.5.0.0_x64__et10x9a9vyk8t\Files.App\Files.exe"
    WinWait ahk_exe Files.exe ; 
}
    WinActivate ;
return

CapsLock & e::
If !WinExist("ahk_exe msedge.exe")
{
    Run "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" ; 如果Edge没有运行，则打开它
    WinWait ahk_exe msedge.exe ; 等待Edge运行
}
    WinActivate ; 激活新打开的Edge窗口
return

CapsLock & c::
    if !WinExist("ahk_exe WindowsTerminal.exe")  ; 检测是否有Windows Terminal窗口存在
    {
        Run, wt.exe  ; 如果不存在，启动Windows Terminal
        WinWait, ahk_exe WindowsTerminal.exe  ; 等待Windows Terminal窗口打开
    }
    WinActivate
return


CapsLock & g::
    if !WinExist("ahk_exe chat8.exe")
    {
        Run "D:\Desktop\chat8\chat8.exe" ; 
        WinWait ahk_exe chat8.exe ; 
    }
    WinActivate ; 
return

CapsLock & m::
if !WinExist("ahk_exe mtcloud.exe")
    {
        Run "D:\Desktop\naicha\mtcloud.exe" ;
        WinWait ahk_exe mtcloud.exe ; 
    }
    WinActivate ; 
return

CapsLock & n::
    if !WinExist("ahk_exe cloudmusic.exe")
    {
        Run "D:\CloudMusic\cloudmusic.exe" ;
        WinWait ahk_exe cloudmusic.exe ; 
    }
    WinActivate ; 
return

CapsLock & b::
    Run "https://www.bilibili.com/" ;
return

CapsLock & t::
    Run "C:\Program Files\Typora\Typora.exe" ;
    WinWait ahk_exe cloudmusic.exe ; 
    WinActivate ; 
    WinWaitActive ahk_exe cloudmusic.exe ; 
    WinRestore ; 
return


