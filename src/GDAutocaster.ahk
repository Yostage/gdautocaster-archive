; <COMPILER: v1.1.37.02>
#HotkeyModifierTimeout -1
#KeyHistory 50
#MaxHotkeysPerInterval 1000
#MaxThreadsPerHotkey 1
#NoEnv
#Persistent
#SingleInstance Force
CoordMode, Mouse, Screen
SetWorkingDir %A_ScriptDir%
SetDefaultMouseSpeed, 0
SetMouseDelay, -1
global _CONFIG_COMMENT := "//"
global _CONFIG_FILE_EXTENSION := "ini"
global _GAME_WINDOW_ID := "ahk_exe Grim Dawn.exe"
global _KILL_ON_EXIT := false
global _LOG_PATH := "GDAutocaster.log"
global _MAIN_LOOP_DELAY := 1000
global _PRESS_DURATION := -1
global _SUSPEND_STOPS_AUTOCAST := false
global _TITLE_MATCH_MODE := 3
global _DOUBLE_PRESS_TIME_GAP := 250
global _HOTKEY_MODIFIERS := "~*$"
global _HOTKEY_MODIFIERS_NATIVE_FUNCTION_BLOCKED := "*$"
global _MAX_NUMBER_OF_COMBINATIONS := 20
global _WHEEL_ID := "Wheel"
global _AUTOCAST_BY_HOLD_DOUBLE_PRESS := false
global _AUTOCAST_BY_HOLD_INITIAL_DELAY := 0
global _AUTOCAST_BY_HOLD_INNER_DELAY := 0
global _AUTOCAST_BY_HOLD_IN_BETWEEN_DELAY := 100
global _AUTOCAST_BY_HOLD_KEY_NATIVE_FUNCTION := true
global _AUTOCAST_BY_HOLD_SECTION_NAME := "autocast by hold"
global _AUTOCAST_BY_HOLD_TIME_OUT := 0
global _AUTOCAST_BY_TOGGLE_ALTERNATE := false
global _AUTOCAST_BY_TOGGLE_DELAY := 100
global _AUTOCAST_BY_TOGGLE_INNER_DELAY := 0
global _AUTOCAST_BY_TOGGLE_KEY_NATIVE_FUNCTION := false
global _AUTOCAST_BY_TOGGLE_ON_LAUNCH := false
global _AUTOCAST_BY_TOGGLE_RESET_KEY_NATIVE_FUNCTION := true
global _AUTOCAST_BY_TOGGLE_SECTION_NAME := "autocast by toggle"
global _AUTOMATIC_CAMERA_DELAY := 100
global _AUTOMATIC_CAMERA_IGNORE_AREA_SHAPE := "circle"
global _AUTOMATIC_CAMERA_IGNORE_AREA_SIZE := 50
global _AUTOMATIC_CAMERA_IGNORE_SEGMENT_ANGLE := 20
global _AUTOMATIC_CAMERA_INITIAL_DELAY := 200
global _AUTOMATIC_CAMERA_SECTION_NAME := "automatic camera"
global _AUTOMATIC_CAMERA_SHAPE_CIRCLE := "circle"
global _AUTOMATIC_CAMERA_SHAPE_RECTANGLE := "rectangle"
global _COMBOS_DOUBLE_PRESS := false
global _COMBOS_INITIAL_DELAY := 0
global _COMBOS_IN_BETWEEN_DELAY := 200
global _COMBOS_KEY_NATIVE_FUNCTION := true
global _COMBOS_SECTION_NAME := "combo presses"
global _COMBOS_STOP_ON_RELEASE := false
global _CENTER_CASTS_DELAY := 200
global _CENTER_CASTS_DISTANCE := 25
global _CENTER_CASTS_HEIGHT_CORRECTION := 60
global _CENTER_CASTS_INITIAL_DELAY := 0
global _CENTER_CASTS_OFF_CENTER := false
global _CENTER_CASTS_PAUSE_AFTER_MOVING_CURSOR := 10
global _CENTER_CASTS_SECTION_NAME := "center casts"
global _COMBO_HOLDS_DELAY_FROM_PRESS_TO_HOLD := 0
global _COMBO_HOLDS_HOLD_ON_DOUBLE_PRESS := false
global _COMBO_HOLDS_INTERRUPT_DELAY := 0
global _COMBO_HOLDS_INTERRUPT_DURATION := 200
global _COMBO_HOLDS_KEY_NATIVE_FUNCTION := true
global _COMBO_HOLDS_SECTION_NAME := "combo holds"
global _TOGGLE_HOLDS_INITIAL_DELAY := 0
global _TOGGLE_HOLDS_KEY_NATIVE_FUNCTION := true
global _TOGGLE_HOLDS_ON_DOUBLE_PRESS := false
global _TOGGLE_HOLDS_SECTION_NAME := "toggle holds"
global _CAMERA_ANGLE := 60
global _CAMERA_DELAY := 40
global _CAMERA_DRAG_DELAY := 0
global _CAMERA_SECTION_NAME := "camera"
global _CAMERA_WIDTH_ANGLE_RATIO := 3.491666
global _HOLD_TOGGLES_SECTION_NAME := "hold toggles"
global _HOLD_TOGGLES_TIME_OUT := 0
global _FIXED_CLICKS_DELAY := 25
global _FIXED_CLICKS_GO_BACK := true
global _FIXED_CLICKS_INITIAL_DELAY := 0
global _FIXED_CLICKS_KEY_NATIVE_FUNCTION := true
global _FIXED_CLICKS_REPEATS := 1
global _FIXED_CLICKS_SECTION_NAME := "fixed clicks"
global _FIXED_CLICKS_TRANSLATION := "0,0"
global _RELATIVE_CLICKS_DELAY := 25
global _RELATIVE_CLICKS_IS_LEFT := true
global _RELATIVE_CLICKS_SECTION_NAME := "relative clicks"
global _HACKER_CAMERA_CODE := 4
global _HACKER_DEFAULT_SPEEDS := "2,1"
global _HACKER_FREEZE_CODE := 1
global _HACKER_FREEZE_TRIBUTES := false
global _HACKER_INITIAL_SPEED := 1
global _HACKER_INITIAL_SPEED_DELAY := 0
global _HACKER_PROGRAM_NAME := "GDHacker.exe"
global _HACKER_SECTION_NAME := "hacker"
global _HACKER_SPEED_CODE := 0
global _HACKER_STATS_CODE := 2
global _GAMEPAD_IDENTIFIER := "Joy"
global _GAMEPAD_SECTION_NAME := "gamepad"
class Common
{
class ConfigSection
{
__New(config_name, section_name)
{
this.config_name := config_name
this.section_name := section_name
}
SectionRead(ByRef output_var, key, default_value := "ERROR")
{
IniRead
, output_var
, % this.config_name
, % this.section_name
, % key
, % default_value
global comment
comment_pos := InStr(output_var, comment, true)
if (comment_pos > 1)
output_var := SubStr(output_var, 1, comment_pos-1)
Common.StrToBool(output_var)
return Common.Configured(output_var)
}
}
ConfigRead(ByRef output_var
, section_name
, key
, default_value := "ERROR")
{
global config_name
global comment
IniRead
, output_var
, % config_name
, % section_name
, % key
, % default_value
comment_pos := InStr(output_var, comment, true)
if (comment_pos > 1)
output_var := SubStr(output_var, 1, comment_pos-1)
Common.StrToBool(output_var)
return Common.Configured(output_var)
}
AnyPressed(keys)
{
for not_used, key in keys
if (!InStr(key, _WHEEL_ID) and GetKeyState(key, "P"))
return true
return false
}
PressButtonsTimer(pressed_keys, inner_delay, held_keys)
{
global window_ids
if(!Common.IfActive(window_ids)
or (pressed_keys.Length() = 0)
or !Common.Pressed(held_keys))
return
key := pressed_keys.RemoveAt(1)
Send {%key%}
SetTimer,, -%inner_delay%
}
Configured(keys*)
{
for not_used, key in keys
if (key = "ERROR" or key = "")
return false
return true
}
PressButtons(pressed_keys, inner_delay := 0, held_keys := 0)
{
if (inner_delay = 0)
for not_used, key in pressed_keys
Common.PressModKeyPair(key)
else if (pressed_keys.Length() > 0)
{
pressed_keys := pressed_keys.Clone()
first_key := pressed_keys.RemoveAt(1)
Common.PressModKeyPair(first_key)
fn := ObjBindMethod(Common
, "PressButtonsTimer"
, pressed_keys
, inner_delay
, held_keys)
SetTimer, %fn%, -%inner_delay%
}
}
Pressed(keys, mode := "P")
{
for not_used, key in keys
if (!InStr(key, _WHEEL_ID) and !GetKeyState(key, mode))
return false
return true
}
StrToBool(ByRef str_bool)
{
if (str_bool = "true")
str_bool := 1
if (str_bool = "false")
str_bool := 0
}
IfActive(window_ids)
{
for not_used, id in window_ids
if (WinActive(id))
return id
return ""
}
IfExist(window_ids)
{
for not_used, id in window_ids
if (WinExist(id))
return true
return false
}
MoveMouse(X, Y)
{
DllCall("SetCursorPos", "int", X, "int", Y)
}
PressModKeyPair(pair)
{
modifier := pair[1]
key := pair[2]
Send %modifier%{%key%}
}
ButtonsToModKeys(buttons)
{
mod_keys := []
for index, key in buttons
{
temp_split := StrSplit(key, ["+", "!", "#", "^"])
modifiers := SubStr(key, 1, temp_split.Length()-1)
trimmed_key := SubStr(key, temp_split.Length())
mod_keys.Push([modifiers, trimmed_key])
}
return mod_keys
}
LogToFile(lines*)
{
for index, line in lines
FileAppend, %line%`n, % _LOG_PATH
FileAppend, `n, % _LOG_PATH
}
TimedLoopN(N
, function
, delay
, initial_delay := 0
, loop_finish := 0)
{
if (initial_delay > 0)
{
fn := ObjBindMethod(Common, "TimedLoopNPrivate", N, 1, function, delay, loop_finish)
SetTimer, %fn%, -%initial_delay%
}
else
Common.TimedLoopNPrivate(N, 1, function, delay, loop_finish)
}
TimedLoopNPrivate(N, i, function, delay, loop_finish)
{
function.Call(i)
if (i < N)
{
fn := ObjBindMethod(Common, "TimedLoopNPrivate", N, i+1, function, delay, loop_finish)
SetTimer, %fn%, -%delay%
}
else
if (IsObject(loop_finish))
loop_finish.Call()
}
}
class DelayedActivator
{
__New(function
, delay
, function_up
, spam_protection := true)
{
this.function := function
this.function_up := function_up
this.delay := delay
this.pressed_down := false
this.spam_protection := spam_protection
}
Press()
{
global window_ids
if (!Common.IfActive(window_ids)
or (this.spam_protection and this.pressed_down))
return
this.pressed_down := true
fn := this.function
SetTimer, %fn%, % -this.delay
}
PressUP()
{
this.function_up.Call()
this.pressed_down := false
}
KillPressUP()
{
fn := this.function
SetTimer, %fn%, Off
this.PressUP()
}
}
class DPActivator extends Common.ConfigSection
{
__New(function
, time_gap
, function_up
, spam_protection := true)
{
this.function := function
this.function_up := function_up
this.just_pressed := false
this.pressed_down := false
this.spam_protection := spam_protection
this.time_gap := time_gap
}
Press()
{
global window_ids
if (!Common.IfActive(window_ids)
or (this.spam_protection and this.pressed_down))
return
this.pressed_down := true
if (!this.just_pressed)
{
this.just_pressed := true
fn := ObjBindMethod(this, "PressTimer")
SetTimer, %fn%, % -this.time_gap
}
else
this.function.Call()
}
PressTimer()
{
this.just_pressed := false
}
PressUP()
{
this.function_up.Call()
this.pressed_down := false
}
}
class Timer
{
isOn := false
__New(delay, function)
{
this.delay := delay
this.function := function
}
Start()
{
this.function.Call()
this.isOn := true
function := this.function
delay := this.delay
SetTimer, % function, % delay
}
Stop()
{
function := this.function
SetTimer, % function, Off
this.isOn := false
}
Loop(N, initial_delay := 0, loop_finish := 0)
{
this.isOn := true
if (initial_delay > 0)
{
fn := ObjBindMethod(this, "LoopPrivate", N, 1, loop_finish)
SetTimer, %fn%, -%initial_delay%
}
else
this.LoopPrivate(N, 1, loop_finish)
}
LoopPrivate(N, i, loop_finish)
{
this.function.Call(i)
if (i < N)
{
fn := ObjBindMethod(this, "LoopPrivate", N, i+1, loop_finish)
delay := this.delay
SetTimer, %fn%, -%delay%
}
else
{
if (IsObject(loop_finish))
loop_finish.Call()
this.isOn := false
}
}
}
class AutocastByHold extends Common.ConfigSection
{
delayed_activators := {}
dp_activators := {}
pressing_timers := {}
timed_out := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _AUTOCAST_BY_HOLD_SECTION_NAME)
this.SectionRead(delay, "delay", _AUTOCAST_BY_HOLD_IN_BETWEEN_DELAY)
this.SectionRead(key_native_function, "key_native_function", _AUTOCAST_BY_HOLD_KEY_NATIVE_FUNCTION)
Loop, %_MAX_NUMBER_OF_COMBINATIONS%
{
this.SectionRead(cast_str, "cast" . A_INDEX)
this.SectionRead(delay%A_INDEX%, "delay" . A_INDEX, delay)
this.SectionRead(initial_delay, "initial_delay" . A_INDEX, _AUTOCAST_BY_HOLD_INITIAL_DELAY)
this.SectionRead(double_press, "double_press" . A_INDEX, _AUTOCAST_BY_HOLD_DOUBLE_PRESS)
this.SectionRead(inner_delay, "inner_delay" . A_INDEX, _AUTOCAST_BY_HOLD_INNER_DELAY)
this.SectionRead(time_out, "time_out" . A_INDEX, _AUTOCAST_BY_HOLD_TIME_OUT)
this.SectionRead(key_native_function%A_INDEX%, "key_native_function" . A_INDEX, key_native_function)
if (!Common.Configured(cast_str
, initial_delay
, delay%A_INDEX%
, double_press
, inner_delay
, time_out))
continue
cast_str := StrSplit(cast_str, ":")
held_keys_str := cast_str.RemoveAt(1)
held_keys := StrSplit(held_keys_str, ",")
pressed_keys_tmp := StrSplit(cast_str[1], ",")
pressed_keys := Common.ButtonsToModKeys(pressed_keys_tmp)
first_key := held_keys[held_keys.Length()]
this.timed_out[A_INDEX] := false
key_pressed_function := ObjBindMethod(this, "Start", held_keys, A_INDEX)
this.pressing_timers[A_INDEX] := new Timer(delay%A_INDEX%
, ObjBindMethod(this
, "PressingButtons"
, held_keys
, pressed_keys
, inner_delay
, time_out
, A_INDEX))
key_released_function := ObjBindMethod(this.pressing_timers[A_INDEX], "Stop")
if (initial_delay > 0)
{
delayed_activator := new DelayedActivator(key_pressed_function
, initial_delay
, key_released_function)
this.delayed_activators[A_INDEX] := delayed_activator
key_pressed_function := ObjBindMethod(delayed_activator, "Press")
key_released_function := ObjBindMethod(delayed_activator, "KillPressUP")
}
if (double_press)
{
this.SectionRead(time_gap
, "double_press_time_gap" . A_INDEX
, _DOUBLE_PRESS_TIME_GAP)
dp_activator := new DPActivator(key_pressed_function
, time_gap
, key_released_function)
this.dp_activators[A_INDEX] := dp_activator
key_pressed_function := ObjBindMethod(dp_activator, "Press")
key_released_function := ObjBindMethod(dp_activator, "PressUP")
}
hotkeys_collector.AddHotkey(first_key
, key_pressed_function
, !key_native_function%A_INDEX%)
hotkeys_collector.AddHotkey(first_key . " UP"
, key_released_function
, !key_native_function%A_INDEX%)
}
}
Start(held_keys, index)
{
global window_ids
if(!Common.IfActive(window_ids)
or this.pressing_timers[index].isOn
or !Common.Pressed(held_keys))
return
this.pressing_timers[index].Start()
}
PressingButtons(held_keys, pressed_keys, inner_delay, time_out, index)
{
global window_ids
if(!Common.IfActive(window_ids)
or !Common.Pressed(held_keys))
Return
if (time_out <= 0)
{
Common.PressButtons(pressed_keys, inner_delay, held_keys)
}
else if (!this.timed_out[index])
{
this.timed_out[index] := true
fn := ObjBindMethod(this, "TimeIn", index)
SetTimer,  %fn%, -%time_out%
Common.PressButtons(pressed_keys, inner_delay, held_keys)
}
}
TimeIn(index)
{
this.timed_out[index] := false
}
}
class Clicker extends Common.ConfigSection
{
pressed_down := {}
class Click
{
__New(x
, y
, is_left := true
, mods := "")
{
this.x := x
this.y := y
this.is_left := is_left
this.mods := mods
}
}
Clicking(clicks, repeats, repeat_translation, i)
{
global window_ids
if(!Common.IfActive(window_ids))
return
click := clicks[1 + Mod(i-1, clicks.Length())]
X := click.x + Floor((i-1) / clicks.Length()) * repeat_translation.x
Y := click.y + Floor((i-1) / clicks.Length()) * repeat_translation.y
WhichButton := click.is_left ? "Left" : "Right"
modifiers := click.mods
Send %modifiers%{Click %X% %Y% %WhichButton%}
}
GoBack(return_point)
{
if (IsObject(return_point))
MouseMove, return_point.x, return_point.y, 0
}
ClickingUP(index)
{
this.pressed_down[index] := false
}
}
class FixedClicks extends Clicker
{
spam_protection := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _FIXED_CLICKS_SECTION_NAME)
this.SectionRead(delay, "delay", _FIXED_CLICKS_DELAY)
this.SectionRead(initial_delay, "initial_delay", _FIXED_CLICKS_INITIAL_DELAY)
this.SectionRead(go_back, "go_back", _FIXED_CLICKS_GO_BACK)
Loop % _MAX_NUMBER_OF_COMBINATIONS
{
this.SectionRead(clicks_str, "clicks" . A_INDEX)
this.SectionRead(button, "button" . A_INDEX)
this.SectionRead(delay%A_INDEX%, "delay" . A_INDEX, delay)
this.SectionRead(repeats, "repeats" . A_INDEX, _FIXED_CLICKS_REPEATS)
this.SectionRead(translation_str
, "repeat_translation" . A_INDEX
, _FIXED_CLICKS_TRANSLATION)
this.SectionRead(key_native_function%A_INDEX%
, "key_native_function" . A_INDEX
, _FIXED_CLICKS_KEY_NATIVE_FUNCTION)
this.SectionRead(initial_delay%A_INDEX%
, "initial_delay" . A_INDEX
, _FIXED_CLICKS_INITIAL_DELAY)
clicks_str := StrSplit(clicks_str, [")", "]"])
clicks := []
for index, click in clicks_str
{
if (Common.Configured(click))
{
is_left := ( "(" = SubStr(click, RegExMatch(click, "[[(]"), 1) )
click_temp := StrSplit(click, ["(", "["])
mods := click_temp[1]
coords := StrSplit(click_temp[2], [","])
clicks.Push(new this.Click(coords[1], coords[2], is_left, mods))
}
}
repeat_translation := new this.Click(StrSplit(translation_str, ",")[1]
, StrSplit(translation_str, ",")[2])
if (!Common.Configured(clicks
, button
, delay%A_INDEX%
, initial_delay%A_INDEX%
, key_native_function%A_INDEX%
, repeats
, repeat_translation))
continue
is_wheel := InStr(button, _WHEEL_ID)
this.spam_protection[A_INDEX] := !is_wheel
this.pressed_down[A_INDEX] := false
hotkeys_collector.AddHotkey(button
, ObjBindMethod(this
, "StartClicking"
, clicks
, delay%A_INDEX%
, initial_delay%A_INDEX%
, repeats
, repeat_translation
, A_INDEX
, go_back)
, !key_native_function%A_INDEX%)
hotkeys_collector.AddHotkey(button . " UP"
, ObjBindMethod(this, "ClickingUP", A_INDEX)
, !key_native_function%A_INDEX%)
}
}
StartClicking(clicks
, delay
, initial_delay
, repeats
, repeat_translation
, index
, go_back)
{
global window_ids
if(!Common.IfActive(window_ids)
or (this.spam_protection[index] and this.pressed_down[index]))
return
this.pressed_down[index] := true
MouseGetPos, xpos, ypos
return_point := go_back ? new this.Click(xpos, ypos) : 0
Common.TimedLoopN(clicks.Length() * repeats
, ObjBindMethod(this
, "Clicking"
, clicks
, repeats
, repeat_translation)
, delay
, initial_delay
, ObjBindMethod(this, "GoBack", return_point))
}
}
class RelativeClicks extends Clicker
{
spam_protection := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _RELATIVE_CLICKS_SECTION_NAME)
this.SectionRead(delay, "delay", _RELATIVE_CLICKS_DELAY)
this.SectionRead(is_left, "is_left", _RELATIVE_CLICKS_IS_LEFT)
Loop % _MAX_NUMBER_OF_COMBINATIONS
{
this.SectionRead(button, "button" . A_INDEX)
this.SectionRead(rows, "rows" . A_INDEX)
this.SectionRead(columns, "columns" . A_INDEX)
this.SectionRead(width, "width" . A_INDEX)
this.SectionRead(height, "height" . A_INDEX)
this.SectionRead(delay%A_INDEX%, "delay" . A_INDEX, delay)
this.SectionRead(is_left%A_INDEX%, "is_left" . A_INDEX, is_left)
if (!Common.Configured(delay%A_INDEX%
, button
, rows
, columns
, width
, height
, is_left%A_INDEX%))
continue
is_wheel := InStr(button, _WHEEL_ID)
this.spam_protection[A_INDEX] := !is_wheel
this.pressed_down[A_INDEX] := false
hotkeys_collector.AddHotkey(button . " UP"
, ObjBindMethod(this, "ClickingUP", A_INDEX))
hotkeys_collector.AddHotkey(button
, ObjBindMethod(this
, "StartClicking"
, delay%A_INDEX%
, rows
, columns
, width
, height
, A_INDEX
, is_left%A_INDEX%))
}
}
StartClicking(delay
, rows
, columns
, width
, height
, index
, is_left)
{
global window_ids
if(!Common.IfActive(window_ids)
or (this.spam_protection[index] and this.pressed_down[index]))
return
this.pressed_down[index] := true
MouseGetPos, xpos, ypos
clicks := []
Loop % columns
clicks.Push(new this.Click(xpos+(A_INDEX-1)*width, ypos, is_left))
Common.TimedLoopN(clicks.Length() * rows
, ObjBindMethod(this
, "Clicking"
, clicks
, rows
, new this.Click(0, height))
, delay
, 0
, ObjBindMethod(this
, "GoBack"
, new this.Click(xpos, ypos+rows*height)))
}
}
class HotkeysCollector
{
functionDict := {}
AddHotkey(key, function, block_native := false)
{
if (!this.functionDict.HasKey(key))
{
this.functionDict[key]
:= {functions: [function]
, native_function: !block_native}
fn := ObjBindMethod(this, "CallFunctions", key)
modifiers := block_native
? _HOTKEY_MODIFIERS_NATIVE_FUNCTION_BLOCKED
: _HOTKEY_MODIFIERS
Hotkey, % modifiers . key, %fn%, On
}
else
{
if (block_native = this.functionDict[key]["native_function"])
{
MsgBox,
                (LTrim
                Some functions bound to %key% differ in
                whether they allow %key% native function.
)
ExitApp
}
this.functionDict[key]["functions"].Push(function)
}
}
CallFunctions(key)
{
For not_used, function in this.functionDict[key]["functions"]
function.Call()
}
}
class AutocastByToggle extends Common.ConfigSection
{
any_timer_on := 0
autocast_on_launch := false
current_buttons := {}
timers := {}
__New(config_name
, hotkeys_collector
, played_already
, autocast_prev_state)
{
Common.ConfigSection.__New(config_name, _AUTOCAST_BY_TOGGLE_SECTION_NAME)
this.SectionRead(delay, "delay", _AUTOCAST_BY_TOGGLE_DELAY)
this.SectionRead(inner_delay, "inner_delay", _AUTOCAST_BY_TOGGLE_INNER_DELAY)
this.SectionRead(autocast_on_launch
, "autocast_on_launch"
, _AUTOCAST_BY_TOGGLE_ON_LAUNCH)
this.SectionRead(key_native_function
, "key_native_function"
, _AUTOCAST_BY_TOGGLE_KEY_NATIVE_FUNCTION)
Loop, %_MAX_NUMBER_OF_COMBINATIONS%
{
this.SectionRead(cast_str, "cast" . A_INDEX)
this.SectionRead(delay%A_INDEX%, "delay" . A_INDEX, delay)
this.SectionRead(not_hold_keys_str, "not_hold_keys" . A_INDEX)
this.SectionRead(reset_key, "reset_key" . A_INDEX)
this.SectionRead(inner_delay%A_INDEX%, "inner_delay" . A_INDEX, inner_delay)
this.SectionRead(alternate%A_INDEX%
, "alternate" . A_INDEX
, _AUTOCAST_BY_TOGGLE_ALTERNATE)
this.SectionRead(key_native_function%A_INDEX%
, "key_native_function" . A_INDEX
, key_native_function)
toggle_key := StrSplit(cast_str, ":")[1]
keys_pressed_tmp := StrSplit(cast_str, ":")[2]
keys_pressed_tmp := StrSplit(keys_pressed_tmp, ",")
keys_pressed := Common.ButtonsToModKeys(keys_pressed_tmp)
not_hold_keys := Common.Configured(not_hold_keys_str)
? StrSplit(not_hold_keys_str, ",")
: []
if (Common.Configured(delay%A_INDEX%
, not_hold_keys
, toggle_key
, keys_pressed
, alternate%A_INDEX%
, inner_delay%A_INDEX%))
{
if (alternate%A_INDEX%)
this.current_buttons[A_INDEX] := 1
hotkeys_collector.AddHotkey(toggle_key, ObjBindMethod(this, "ToggleTimer", A_INDEX))
if (Common.Configured(reset_key))
hotkeys_collector.AddHotkey(reset_key
, ObjBindMethod(this, "ResetTimer", A_INDEX)
, !_AUTOCAST_BY_TOGGLE_RESET_KEY_NATIVE_FUNCTION)
timer := {}
timer.delay := delay%A_INDEX%
timer.function := ObjBindMethod(this
, "PressButton"
, keys_pressed
, not_hold_keys
, alternate%A_INDEX% ? A_INDEX : 0
, inner_delay%A_INDEX%)
this.timers[A_INDEX] := timer
}
}
if ((autocast_on_launch and not (played_already))
or autocast_prev_state)
this.ToggleAllTimers()
}
ToggleTimer(index)
{
global window_ids
if (!Common.IfActive(window_ids))
return
bit_mask := 2**index
this.any_timer_on ^= bit_mask
timer_function := this.timers[index].function
timer_delay := this.timers[index].delay
if (this.any_timer_on & bit_mask)
SetTimer, % timer_function, % timer_delay
else
SetTimer, % timer_function, Off
}
PressButton(keys_pressed, not_hold_keys, index, inner_delay)
{
global window_ids
if (Common.IfActive(window_ids)
and (not_hold_keys.Length() = 0
or !Common.AnyPressed(not_hold_keys)))
{
if (index)
{
key := keys_pressed[this.current_buttons[index]]
Common.PressModKeyPair(key)
this.current_buttons[index] := 1 + Mod(this.current_buttons[index], keys_pressed.Length())
}
else
Common.PressButtons(keys_pressed, inner_delay)
}
}
ToggleAllTimers()
{
global window_ids
if (!Common.IfActive(window_ids))
return
if (this.any_timer_on)
{
this.any_timer_on := 0
for not_used, timer in this.timers
{
timer_function := timer.function
SetTimer, % timer_function, Off
}
}
else
{
for index, not_used in this.timers
this.ToggleTimer(index)
}
}
ResetTimer(index)
{
global window_ids
if (!Common.IfActive(window_ids))
return
bit_mask := 2**index
if (this.any_timer_on & bit_mask)
{
timer_function := this.timers[index].function
SetTimer, % timer_function, Off
SetTimer, % timer_function, On
}
}
}
class AutomaticCamera extends Common.ConfigSection
{
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _AUTOMATIC_CAMERA_SECTION_NAME)
this.SectionRead(rotate_left, "rotate_left")
this.SectionRead(rotate_right, "rotate_right")
this.SectionRead(initial_delay
, "initial_delay"
, _AUTOMATIC_CAMERA_INITIAL_DELAY)
this.SectionRead(delay, "delay", _AUTOMATIC_CAMERA_DELAY)
this.SectionRead(rotate_key, "rotate_key")
this.SectionRead(ignore_area_shape
, "ignore_area_shape"
, _AUTOMATIC_CAMERA_IGNORE_AREA_SHAPE)
this.SectionRead(ignore_area_size
, "ignore_area_size"
, _AUTOMATIC_CAMERA_IGNORE_AREA_SIZE)
this.SectionRead(ignore_segment_angle
, "ignore_segment_angle"
, _AUTOMATIC_CAMERA_IGNORE_SEGMENT_ANGLE)
if (!Common.Configured(rotate_left
, rotate_right
, rotate_key
, delay
, ignore_area_shape
, ignore_area_size
, ignore_segment_angle
, initial_delay))
return
this.rotationFunction := ObjBindMethod(this
, "Rotation"
, rotate_left
, rotate_right
, ignore_area_shape
, ignore_area_size
, ignore_segment_angle
, delay
, rotate_key)
key_pressed_function := ObjBindMethod(this, "Start")
key_released_function := ObjBindMethod(this, "RotateButtonUP")
if (initial_delay > 0)
{
this.delayed_activator := new DelayedActivator(key_pressed_function
, initial_delay
, key_released_function)
key_pressed_function := ObjBindMethod(this.delayed_activator, "Press")
key_released_function := ObjBindMethod(this.delayed_activator, "KillPressUP")
}
hotkeys_collector.AddHotkey(rotate_key, key_pressed_function)
hotkeys_collector.AddHotkey(rotate_key . " UP", key_released_function)
}
Start()
{
fn := this.rotationFunction
SetTimer, %fn%, 0
}
Rotation(rotate_left
, rotate_right
, ignore_area_shape
, ignore_area_size
, ignore_segment_angle
, delay
, rotate_key)
{
Send {%rotate_left% UP}
Send {%rotate_right% UP}
global window_ids
if (!Common.IfActive(window_ids)
or !GetKeyState(rotate_key, "P"))
return
WinGetActiveStats, Title, Width, Height, X, Y
MouseGetPos, xpos, ypos
xpos := xpos - Width/2
ypos := Height/2 - ypos
radius := ignore_area_size * Height / 200
if ( !( (ypos > 0) and (Abs(ATan(xpos / ypos)) * 57.29578 < ignore_segment_angle) )
and !( (ignore_area_shape = _AUTOMATIC_CAMERA_SHAPE_CIRCLE)
and (xpos*xpos + ypos*ypos < radius*radius) )
and !( (ignore_area_shape = _AUTOMATIC_CAMERA_SHAPE_RECTANGLE)
and ( (Abs(xpos) < Width * ignore_area_size / 200)
and (Abs(ypos) < radius) ) ) )
{
if (xpos > 0)
Send {%rotate_right% down}
else
Send {%rotate_left% down}
}
fn := this.rotationFunction
SetTimer,,-%delay%
}
RotateButtonUP()
{
}
}
class Camera extends Common.ConfigSection
{
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _CAMERA_SECTION_NAME)
this.SectionRead(angle, "angle", _CAMERA_ANGLE)
this.SectionRead(counter_clockwise, "counter_clockwise")
this.SectionRead(clockwise, "clockwise")
this.SectionRead(rotation_key, "rotation_key")
this.SectionRead(camera_sleep, "delay", _CAMERA_DELAY)
this.SectionRead(drag_delay, "drag_delay", _CAMERA_DRAG_DELAY)
if (Common.Configured(angle
, counter_clockwise
, clockwise
, rotation_key
, camera_sleep
, drag_delay))
{
hotkeys_collector.AddHotkey(counter_clockwise
, ObjBindMethod(this
, "Counterclock"
, camera_sleep
, rotation_key
, angle
, drag_delay))
hotkeys_collector.AddHotkey(clockwise
, ObjBindMethod(this
, "Clock"
, camera_sleep
, rotation_key
, angle
, drag_delay))
}
}
Counterclock(camera_sleep, rotation_key, angle, drag_delay)
{
global window_ids
if(Common.IfActive(window_ids))
this.Rotate(camera_sleep, rotation_key, angle, drag_delay)
}
Clock(camera_sleep, rotation_key, angle, drag_delay)
{
global window_ids
if(Common.IfActive(window_ids))
this.Rotate(camera_sleep, rotation_key, -angle, drag_delay)
}
Rotate(camera_sleep, rotation_key, angle, drag_delay)
{
static resolution_read := false
static Width
static Height
if (!resolution_read)
{
WinGetActiveStats, Title, Width, Height, X, Y
resolution_read := true
}
SetKeyDelay, -1
MouseGetPos, xpos, ypos
BlockInput, MouseMove
MouseMove, this.CalculateX(angle, Width), Height-1, 0
Sleep, %camera_sleep%
Send {%rotation_key% down}
MouseMove, this.CalculateX(-angle, Width), Height-1, drag_delay
Sleep, %camera_sleep%
Send {%rotation_key% up}
MouseMove, xpos, ypos, 0
BlockInput, MouseMoveOff
}
CalculateX(angle, width)
{
return (Abs(angle) - angle) * _CAMERA_WIDTH_ANGLE_RATIO
}
}
class CenterCasts extends Common.ConfigSection
{
center_x := 0
center_y := 0
delayed_activators := {}
mouse_moving := false
pressed_down := {}
spam_protection := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _CENTER_CASTS_SECTION_NAME)
this.SectionRead(screen_width, "screen_width", 0)
this.SectionRead(screen_height, "screen_height", 0)
this.SectionRead(off_center, "off_center", _CENTER_CASTS_OFF_CENTER)
this.SectionRead(center_str, "center")
if (Common.Configured(center_str))
{
this.center_x := StrSplit(center_str, ",")[1]
this.center_y := StrSplit(center_str, ",")[2]
}
Loop, %_MAX_NUMBER_OF_COMBINATIONS%
{
this.SectionRead(cast_str, "cast" . A_INDEX)
this.SectionRead(off_center%A_INDEX%
, "off_center" . A_INDEX
, off_center)
this.SectionRead(initial_delay
, "initial_delay" . A_INDEX
, _CENTER_CASTS_INITIAL_DELAY)
this.SectionRead(delay
, "delay" . A_INDEX
, _CENTER_CASTS_DELAY)
this.SectionRead(delay_after_cursor
, "delay_after_cursor" . A_INDEX
, _CENTER_CASTS_PAUSE_AFTER_MOVING_CURSOR)
if (!Common.Configured(cast_str
, off_center%A_INDEX%
, initial_delay
, delay
, delay_after_cursor
, screen_width
, screen_height))
continue
keys := StrSplit(cast_str, [":", ","])
key := keys.RemoveAt(1)
is_wheel := InStr(key, _WHEEL_ID)
this.spam_protection[A_INDEX] := !is_wheel
this.pressed_down[A_INDEX] := false
key_pressed_function := ObjBindMethod(this
, "MoveToCenter"
, keys
, off_center%A_INDEX%
, delay
, A_INDEX
, delay_after_cursor
, screen_width
, screen_height)
key_released_function := ObjBindMethod(this, "PressUP", A_INDEX)
if (initial_delay > 0)
{
delayed_activator := new DelayedActivator(key_pressed_function
, initial_delay
, key_released_function
, !is_wheel)
this.delayed_activators[A_INDEX] := delayed_activator
key_pressed_function := ObjBindMethod(delayed_activator, "Press")
key_released_function := ObjBindMethod(delayed_activator, "PressUP")
}
hotkeys_collector.AddHotkey(key, key_pressed_function)
hotkeys_collector.AddHotkey(key . " UP", key_released_function)
}
}
MoveToCenter(keys
, off_center
, delay
, index
, delay_after_cursor
, screen_width
, screen_height)
{
global window_ids
if (!Common.IfActive(window_ids)
or (this.spam_protection[index] and this.pressed_down[index])
or this.mouse_moving)
return
this.pressed_down[index] := true
this.mouse_moving := true
MouseGetPos, xpos, ypos
if (this.center_x != 0 or this.center_y != 0)
{
center_x := this.center_x
center_y := this.center_y
}
else
{
if (screen_width * screen_height = 0)
{
WinGetActiveStats, Title, Width, Height, X, Y
}
else
{
Width := screen_width
Height := screen_height
}
Height += _CENTER_CASTS_HEIGHT_CORRECTION
center_x := Width/2
center_y := Height/2
}
if (off_center)
{
dist := sqrt((xpos - center_x)**2 + (ypos - center_y)**2)
if (dist != 0)
{
center_x += _CENTER_CASTS_DISTANCE * (xpos - center_x) / dist
center_y += _CENTER_CASTS_DISTANCE * (ypos - center_y) / dist
}
}
BlockInput, MouseMove
Common.MoveMouse(center_x, center_y)
Common.TimedLoopN(keys.Length()
, ObjBindMethod(this, "PressButton", keys)
, delay
, delay_after_cursor
, ObjBindMethod(this, "GoBack", xpos, ypos))
}
PressButton(keys, i)
{
key := keys[i]
Send {%key%}
}
GoBack(xpos, ypos)
{
Common.MoveMouse(xpos, ypos)
BlockInput, MouseMoveOff
this.mouse_moving := false
}
PressUP(index)
{
this.pressed_down[index] := false
}
}
class ComboHolds extends Common.ConfigSection
{
delayed_activators := {}
dp_activators := {}
interruptors := {}
spam_prevention := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _COMBO_HOLDS_SECTION_NAME)
this.SectionRead(initial_delay, "initial_delay", _COMBO_HOLDS_DELAY_FROM_PRESS_TO_HOLD)
this.SectionRead(interrupt_delay, "interrupt_delay", _COMBO_HOLDS_INTERRUPT_DELAY)
this.SectionRead(interrupt_duration, "interrupt_duration", _COMBO_HOLDS_INTERRUPT_DURATION)
Loop, %_MAX_NUMBER_OF_COMBINATIONS%
{
this.SectionRead(combo_str, "combo" . A_INDEX)
this.SectionRead(initial_delay%A_INDEX%
, "initial_delay" . A_INDEX
, initial_delay)
this.SectionRead(interrupt_delay%A_INDEX%
, "interrupt_delay" . A_INDEX
, interrupt_delay)
this.SectionRead(interrupt_duration%A_INDEX%
, "interrupt_duration" . A_INDEX
, interrupt_duration)
this.SectionRead(key_native_function
, "key_native_function" . A_INDEX
, _COMBO_HOLDS_KEY_NATIVE_FUNCTION)
this.SectionRead(double_press
, "double_press" . A_INDEX
, _COMBO_HOLDS_HOLD_ON_DOUBLE_PRESS)
if (!Common.Configured(combo_str
, double_press
, initial_delay%A_INDEX%
, key_native_function
, interrupt_delay%A_INDEX%))
continue
combo_keys := StrSplit(combo_str, [":", ","])
held_key := combo_keys.RemoveAt(1)
this.spam_prevention[A_INDEX] := false
if (interrupt_delay%A_INDEX% = 0)
{
first_function := ObjBindMethod(this
, "ComboHold"
, combo_keys
, A_INDEX)
first_function_up := ObjBindMethod(this, "ComboHoldUp", combo_keys, A_INDEX)
}
else
{
if (!Common.Configured(interrupt_duration%A_INDEX%))
continue
this.interruptors[A_INDEX] := ObjBindMethod(this
, "ComboHoldInterrupt"
, combo_keys
, A_INDEX
, interrupt_delay%A_INDEX%
, held_key
, interrupt_duration%A_INDEX%)
first_function := ObjBindMethod(this
, "ComboHoldInterrupted"
, combo_keys
, A_INDEX
, interrupt_delay%A_INDEX%
, held_key)
first_function_up := ObjBindMethod(this, "ComboHoldInterruptedUp", combo_keys, A_INDEX)
}
if (initial_delay%A_INDEX% > 0)
{
delayed_activator := new DelayedActivator(first_function
, initial_delay%A_INDEX%
, first_function_up)
this.delayed_activators[A_INDEX] := delayed_activator
first_function := ObjBindMethod(delayed_activator, "Press")
first_function_up := ObjBindMethod(delayed_activator, "KillPressUP")
}
if (double_press)
{
this.SectionRead(time_gap
, "double_press_time_gap" . A_INDEX
, _DOUBLE_PRESS_TIME_GAP)
dp_activator := new DPActivator(first_function
, time_gap
, first_function_up)
this.dp_activators[A_INDEX] := dp_activator
first_function := ObjBindMethod(dp_activator, "Press")
first_function_up := ObjBindMethod(dp_activator, "PressUP")
}
hotkeys_collector.AddHotkey(held_key
, first_function
, !key_native_function)
hotkeys_collector.AddHotkey(held_key . " UP"
, first_function_up
, !key_native_function)
}
}
ComboHold(combo_keys, index)
{
global window_ids
if (!Common.IfActive(window_ids)
or this.spam_prevention[index])
return
this.spam_prevention[index] := true
for not_used, key in combo_keys
Send {%key% down}
}
ComboHoldUp(combo_keys, index)
{
Loop % combo_keys.Length()
{
key := combo_keys[combo_keys.Length() - A_INDEX + 1]
Send {%key% up}
}
this.spam_prevention[index] := false
}
ComboHoldInterrupted(combo_keys, index, interrupt_delay, held_key)
{
global window_ids
if (!Common.IfActive(window_ids)
or this.spam_prevention[index])
return
this.spam_prevention[index] := true
for not_used, key in combo_keys
Send {%key% down}
fn := this.interruptors[index]
SetTimer, %fn%, %interrupt_delay%
}
ComboHoldInterrupt(combo_keys
, index
, interrupt_delay
, held_key
, interrupt_duration)
{
global window_ids
if (!Common.IfActive(window_ids)
or !Common.Pressed([held_key]))
{
SetTimer,, off
return
}
Loop % combo_keys.Length()
{
key := combo_keys[combo_keys.Length() - A_INDEX + 1]
Send {%key% up}
}
fn := ObjBindMethod(this, "PressDown", held_key, combo_keys)
SetTimer, %fn%, -%interrupt_duration%
}
PressDown(held_key, combo_keys)
{
if (Common.Pressed([held_key]))
for not_used, key in combo_keys
Send {%key% down}
}
ComboHoldInterruptedUp(combo_keys, index)
{
fn := this.interruptors[index]
SetTimer, %fn%, off
this.ComboHoldUp(combo_keys, index)
}
}
class Combos extends Common.ConfigSection
{
combo_in_progress := {}
delayed_activators := {}
dp_activators := {}
pressed_down := {}
spam_protection := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _COMBOS_SECTION_NAME)
this.SectionRead(delay, "delay", _COMBOS_IN_BETWEEN_DELAY)
this.SectionRead(initial_delay, "initial_delay", _COMBOS_INITIAL_DELAY)
Loop, %_MAX_NUMBER_OF_COMBINATIONS%
{
this.SectionRead(combo_str, "combo" . A_INDEX)
this.SectionRead(delay%A_INDEX%, "delay" . A_INDEX, delay)
this.SectionRead(initial_delay%A_INDEX%, "initial_delay" . A_INDEX, initial_delay)
this.SectionRead(stop_on_release, "stop_on_release" . A_INDEX, _COMBOS_STOP_ON_RELEASE)
this.SectionRead(double_press, "double_press" . A_INDEX, _COMBOS_DOUBLE_PRESS)
this.SectionRead(key_native_function
, "key_native_function" . A_INDEX
, _COMBOS_KEY_NATIVE_FUNCTION)
if (!Common.Configured(combo_str
, initial_delay%A_INDEX%
, stop_on_release
, delay%A_INDEX%
, double_press
, key_native_function))
continue
combo_keys_tmp := StrSplit(combo_str, [":", ","])
combo_key := combo_keys_tmp.RemoveAt(1)
is_wheel := InStr(combo_key, _WHEEL_ID)
combo_keys := Common.ButtonsToModKeys(combo_keys_tmp)
this.pressed_down[A_INDEX] := false
this.combo_in_progress[A_INDEX] := false
this.spam_protection[A_INDEX] := !is_wheel
first_function := ObjBindMethod(this
, "ComboPress"
, delay%A_INDEX%
, combo_keys
, A_INDEX
, combo_key
, stop_on_release)
first_function_up := ObjBindMethod(this, "ComboPressUP", A_INDEX)
if (initial_delay%A_INDEX% > 0)
{
delayed_activator := new DelayedActivator(first_function
, initial_delay%A_INDEX%
, first_function_up
, !is_wheel)
this.delayed_activators[A_INDEX] := delayed_activator
first_function := ObjBindMethod(delayed_activator, "Press")
first_function_up := ObjBindMethod(delayed_activator, "PressUP")
}
if (double_press)
{
this.SectionRead(time_gap
, "double_press_time_gap" . A_INDEX
, _DOUBLE_PRESS_TIME_GAP)
dp_activator := new DPActivator(first_function
, time_gap
, first_function_up
, !is_wheel)
this.dp_activators[A_INDEX] := dp_activator
first_function := ObjBindMethod(dp_activator, "Press")
first_function_up := ObjBindMethod(dp_activator, "PressUP")
}
hotkeys_collector.AddHotkey(combo_key
, first_function
, !key_native_function)
hotkeys_collector.AddHotkey(combo_key . " UP"
, first_function_up
, !key_native_function)
}
}
ComboPress(delay
, combo_keys
, index
, combo_key
, stop_on_release)
{
global window_ids
if(!Common.IfActive(window_ids)
or (this.spam_protection[index] and this.pressed_down[index])
or this.combo_in_progress[index]
or (stop_on_release and !GetKeyState(combo_key, "P")))
{
return
}
this.pressed_down[index] := true
this.combo_in_progress[index] := true
combo_keys := combo_keys.Clone()
Common.PressModKeyPair(combo_keys.RemoveAt(1))
fn := ObjBindMethod(this
, "ComboLoop"
, delay
, combo_keys
, index
, combo_key
, stop_on_release)
SetTimer, %fn%, -%delay%
}
ComboLoop(delay
, combo_keys
, index
, combo_key
, stop_on_release)
{
global window_ids
if(!Common.IfActive(window_ids)
or (stop_on_release and !GetKeyState(combo_key, "P")))
{
this.combo_in_progress[index] := false
return
}
Common.PressModKeyPair(combo_keys.RemoveAt(1))
if (combo_keys.Length() = 0)
{
this.combo_in_progress[index] := false
return
}
SetTimer,, -%delay%
}
ComboPressUP(index)
{
this.pressed_down[index] := false
}
}
class Gamepad extends Common.ConfigSection
{
shift := 0
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _GAMEPAD_SECTION_NAME)
this.SectionRead(delay, "delay")
this.SectionRead(vertical_shift, "vertical_shift")
this.SectionRead(key, "key")
this.SectionRead(button_nr, "button_nr")
if (!Common.Configured(delay
, vertical_shift
, key
, button_nr))
return
hotkeys_collector.AddHotkey(_GAMEPAD_IDENTIFIER . button_nr
, ObjBindMethod(this
, "CenterCast"
, delay
, vertical_shift
, key)
, true)
}
CenterCast(delay, vertical_shift, key)
{
global window_ids
if(!Common.IfActive(window_ids))
return
WinGetActiveStats, Title, Width, Height, X, Y
MouseMove, this.shift + Width/2, Height/2 - vertical_shift, 0
this.shift := this.shift ^ 1
Sleep, %delay%
Send {%key%}
}
}
class Hacker extends Common.ConfigSection
{
speed_index := 1
speed_spam_protection := true
speed_toggle_down := false
stats_spam_protection := true
stats_state := 0
stats_toggle_down := false
__New(config_name, hotkeys_collector, played_already)
{
Common.ConfigSection.__New(config_name, _HACKER_SECTION_NAME)
this.SectionRead(hacker_dir, "hacker_dir", A_ScriptDir)
this.SectionRead(stats_toggle, "stats_toggle")
this.SectionRead(freeze_tributes, "freeze_tributes", _FREEZE_TRIBUTES)
this.SectionRead(faster_camera, "faster_camera")
this.SectionRead(speed_toggle, "speed_toggle")
this.SectionRead(speeds_str, "speeds", _HACKER_DEFAULT_SPEEDS)
this.SectionRead(speed_initial, "speed_initial")
this.SectionRead(speed_initial_delay
, "speed_initial_delay"
, _HACKER_INITIAL_SPEED_DELAY)
if (!Common.Configured(hacker_dir))
return
if (Common.Configured(speed_toggle, speeds_str))
{
is_wheel := InStr(speed_toggle, _WHEEL_ID)
this.speed_spam_protection := !is_wheel
speeds := StrSplit(speeds_str, ",")
hotkeys_collector.AddHotkey(speed_toggle
, ObjBindMethod(this
, "ToggleSpeed"
, speeds
, hacker_dir))
hotkeys_collector.AddHotkey(speed_toggle . " UP"
, ObjBindMethod(this, "ToggleSpeedUp"))
}
if (Common.Configured(stats_toggle))
{
is_wheel := InStr(stats_toggle, _WHEEL_ID)
this.stats_spam_protection := !is_wheel
hotkeys_collector.AddHotkey(stats_toggle
, ObjBindMethod(this, "ToggleStats", hacker_dir))
hotkeys_collector.AddHotkey(stats_toggle . " UP"
, ObjBindMethod(this, "ToggleStatsUP"))
}
if (Common.Configured(faster_camera))
this.FasterCamera(hacker_dir, faster_camera)
if (not played_already)
{
if (Common.Configured(freeze_tributes) and freeze_tributes)
this.FreezeTributes(hacker_dir)
if (Common.Configured(speed_initial, speed_initial_delay)
and speed_initial != _HACKER_INITIAL_SPEED)
{
fn := ObjBindMethod(this
, "SetInitialSpeed"
, speed_initial
, hacker_dir)
SetTimer, %fn%, -%speed_initial_delay%
}
}
}
ToggleSpeed(speeds, hacker_dir)
{
global window_ids
if (!Common.IfActive(window_ids)
or (this.speed_spam_protection and this.speed_toggle_down))
return
this.speed_toggle_down := true
speed := speeds[this.speed_index]
RunWait, %hacker_dir%\%_HACKER_PROGRAM_NAME% %_HACKER_SPEED_CODE% %speed%,,Hide
this.speed_index += 1
if (this.speed_index > speeds.Length())
this.speed_index := 1
}
FreezeTributes(hacker_dir)
{
global window_ids
if (!Common.IfActive(window_ids))
return
RunWait, %hacker_dir%\%_HACKER_PROGRAM_NAME% %_HACKER_FREEZE_CODE%,,Hide
}
SetInitialSpeed(speed_initial, hacker_dir)
{
global window_ids
if (!Common.IfActive(window_ids))
return
RunWait, %hacker_dir%\%_HACKER_PROGRAM_NAME% %_HACKER_SPEED_CODE% %speed_initial%,,Hide
}
ToggleStats(hacker_dir)
{
global window_ids
if (!Common.IfActive(window_ids)
or (this.stats_spam_protection and this.stats_toggle_down))
return
this.stats_toggle_down := true
this.stats_state ^= 1
stats_state := this.stats_state
RunWait, %hacker_dir%\%_HACKER_PROGRAM_NAME% %_HACKER_STATS_CODE% %stats_state%,,Hide
}
ToggleSpeedUp()
{
this.speed_toggle_down := false
}
ToggleStatsUP()
{
this.stats_toggle_down := false
}
FasterCamera(hacker_dir, faster_camera)
{
global window_ids
if (!Common.IfActive(window_ids))
return
RunWait, %hacker_dir%\%_HACKER_PROGRAM_NAME% %_HACKER_CAMERA_CODE% %faster_camera%,,Hide
}
}
class HoldToggles extends Common.ConfigSection
{
spam_protection := {}
toggleOffFunction := {}
toggled := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _HOLD_TOGGLES_SECTION_NAME)
Loop, %_MAX_NUMBER_OF_COMBINATIONS%
{
this.SectionRead(hold_str, "hold" . A_INDEX)
this.SectionRead(time_out, "time_out" . A_INDEX, _HOLD_TOGGLES_TIME_OUT)
hold_str := StrSplit(hold_str, ":")
held_buttons := StrSplit(hold_str[1], ",")
toggle_button := hold_str[2]
if (Common.Configured(held_buttons, toggle_button, time_out))
{
this.toggled[A_INDEX] := false
if (time_out > 0)
{
this.spam_protection[A_INDEX] := {}
for not_used, key in held_buttons
this.spam_protection[A_INDEX][key] := false
index_copy := A_INDEX
for not_used, key in held_buttons
{
hotkeys_collector.AddHotkey(key
, ObjBindMethod(this
, "ToggleOnTimeout"
, toggle_button
, index_copy
, key))
hotkeys_collector.AddHotkey(key . " UP"
, ObjBindMethod(this
, "ReleaseTimeout"
, index_copy
, key
, time_out))
}
this.toggleOffFunction[A_INDEX] := ObjBindMethod(this
, "ToggleOffTimeout"
, toggle_button
, A_INDEX)
}
else
{
this.spam_protection[A_INDEX] := false
first_held_button := held_buttons[1]
hotkeys_collector.AddHotkey(first_held_button
, ObjBindMethod(this
, "Toggle"
, first_held_button
, toggle_button
, A_INDEX))
hotkeys_collector.AddHotkey(first_held_button . " UP"
, ObjBindMethod(this, "ToggleOff", toggle_button, A_INDEX))
}
}
}
}
Toggle(held_button, toggle_button, index)
{
global window_ids
if(!Common.IfActive(window_ids)
or !Common.Pressed(held_button)
or this.spam_protection[index])
Return
this.spam_protection[index] := true
Send {%toggle_button%}
}
ToggleOff(toggle_button, index)
{
Send {%toggle_button%}
this.spam_protection[index] := false
}
ToggleOnTimeout(toggle_button, index, key)
{
global window_ids
if(!Common.IfActive(window_ids)
or this.spam_protection[index][key])
Return
this.spam_protection[index][key] := true
if (!this.toggled[index])
{
Send {%toggle_button%}
this.toggled[index] := true
}
}
ToggleOffTimeout(toggle_button, index)
{
Send {%toggle_button%}
this.toggled[index] := false
}
ReleaseTimeout(index, key, time_out)
{
this.spam_protection[index][key] := false
fn := this.toggleOffFunction[index]
SetTimer, %fn%, -%time_out%
}
}
class ToggleHolds extends Common.ConfigSection
{
delayed_activators := {}
dp_activators := {}
spam_prevention := {}
__New(config_name, hotkeys_collector)
{
Common.ConfigSection.__New(config_name, _TOGGLE_HOLDS_SECTION_NAME)
this.SectionRead(initial_delay, "initial_delay", _TOGGLE_HOLDS_INITIAL_DELAY)
this.SectionRead(key_native_function
, "key_native_function"
, _TOGGLE_HOLDS_KEY_NATIVE_FUNCTION)
Loop, %_MAX_NUMBER_OF_COMBINATIONS%
{
this.SectionRead(toggle_str, "toggle" . A_INDEX)
this.SectionRead(initial_delay%A_INDEX%
, "initial_delay" . A_INDEX
, initial_delay)
this.SectionRead(key_native_function%A_INDEX%
, "key_native_function" . A_INDEX
, key_native_function)
this.SectionRead(double_press
, "double_press" . A_INDEX
, _TOGGLE_HOLDS_ON_DOUBLE_PRESS)
if (!Common.Configured(toggle_str
, double_press
, initial_delay%A_INDEX%
, key_native_function%A_INDEX%))
continue
toggle_keys := StrSplit(toggle_str, [":", ","])
toggle_key := toggle_keys.RemoveAt(1)
this.spam_prevention[A_INDEX] := false
first_function := ObjBindMethod(this
, "ToggleHold"
, toggle_keys
, A_INDEX)
first_function_up := ObjBindMethod(this, "ToggleHoldUp", A_INDEX)
if (initial_delay%A_INDEX% > 0)
{
delayed_activator := new DelayedActivator(first_function
, initial_delay%A_INDEX%
, first_function_up)
this.delayed_activators[A_INDEX] := delayed_activator
first_function := ObjBindMethod(delayed_activator, "Press")
first_function_up := ObjBindMethod(delayed_activator, "PressUP")
}
if (double_press)
{
this.SectionRead(time_gap
, "double_press_time_gap" . A_INDEX
, _DOUBLE_PRESS_TIME_GAP)
dp_activator := new DPActivator(first_function
, time_gap
, first_function_up)
this.dp_activators[A_INDEX] := dp_activator
first_function := ObjBindMethod(dp_activator, "Press")
first_function_up := ObjBindMethod(dp_activator, "PressUP")
}
hotkeys_collector.AddHotkey(toggle_key
, first_function
, !key_native_function)
hotkeys_collector.AddHotkey(toggle_key . " UP"
, first_function_up
, !key_native_function)
}
}
ToggleHold(toggle_keys, index)
{
global window_ids
if (!Common.IfActive(window_ids)
or this.spam_prevention[index])
return
this.spam_prevention[index] := true
direction := Common.Pressed([toggle_keys[1]], "") ? "up" : "down"
for not_used, key in toggle_keys
Send {%key% %direction%}
}
ToggleHoldUp(index)
{
this.spam_prevention[index] := false
}
}
class Tray
{
config_label := ObjBindMethod(this, "ConfigLabel")
exit_action := ObjBindMethod(this, "ExitAction")
load_config_action := ObjBindMethod(this, "LoadConfigAction")
restart_action := ObjBindMethod(this, "RestartAction", false)
__New()
{
Menu, Tray, Icon , *, -1, 1
Menu, Tray, NoStandard
load_config_action := this.load_config_action
Menu, Tray, Add, Load Config, % load_config_action
restart_action := this.restart_action
Menu, Tray, Add, Restart, % restart_action
exit_action := this.exit_action
Menu, Tray, Add, Exit, % exit_action
config_label := this.config_label
Menu, Tray, Insert, Load Config, Config not loaded, % config_label
Menu, Tray, Insert, Load Config
Menu, Tray, Disable, Config not loaded
Menu, Tray, Default, Config not loaded
}
ConfigLabel()
{
}
LoadConfigAction()
{
Run % A_ScriptFullPath
ExitApp
}
RestartAction(played_already)
{
global config_name
global autocast_by_toggle
global hotkeys_suspended_by_user
if (config_name = "")
this.LoadConfigAction()
else
{
bit_mask := hotkeys_suspended_by_user
+ 2 * (played_already)
+ 4 * (autocast_by_toggle.any_timer_on > 0)
Run, %A_ScriptFullPath% "%config_name%" %bit_mask%
}
ExitApp
}
ExitAction()
{
ExitApp
}
DisplayConfigName()
{
global config_name
SplitPath, config_name,,,, config_shortname
config_label := this.config_label
Menu, Tray, Rename, Config not loaded, % config_shortname
}
}
tray_instance := new Tray()
if (A_Args.Length() > 0)
config_name := A_Args[1]
else
FileSelectFile, config_name,,,Select Config File,Configs (*.ini)
hotkeys_suspended_by_user := false
played_already := false
if (A_Args.Length() > 1)
{
hotkeys_suspended_by_user := A_Args[2] & 1
played_already := A_Args[2] & 2
autocast_prev_state := A_Args[2] & 4
}
If (!FileExist(config_name))
{
MsgBox, %config_name% config file not found
ExitApp
}
tray_instance.DisplayConfigName()
IniRead, comment, % config_name, general, comment, % _CONFIG_COMMENT
Common.ConfigRead(title_match_mode, "general", "title_match_mode", _TITLE_MATCH_MODE)
SetTitleMatchMode, % title_match_mode
Common.ConfigRead(window_ids, "general", "game_window_ids")
if (!Common.Configured(window_ids))
Common.ConfigRead(window_ids, "general", "game_window_id", _GAME_WINDOW_ID)
if (!Common.Configured(window_ids))
{
MsgBox, Missing "game_window_id" in the config, i.e. game_window_id=ahk_exe Grim Dawn.exe in [general] section.
ExitApp
}
window_ids := StrSplit(window_ids, ",")
Common.ConfigRead(kill_on_exit, "general", "kill_on_exit", _KILL_ON_EXIT)
Common.ConfigRead(press_duration, "general", "press_duration", _PRESS_DURATION)
SetKeyDelay,, % press_duration
Common.ConfigRead(suspend_keys, "general", "suspend_keys")
if (!Common.Configured(suspend_keys))
Common.ConfigRead(suspend_keys, "general", "suspend_key")
Common.ConfigRead(suspend_stops_autocast, "general", "suspend_stops_autocast", _SUSPEND_STOPS_AUTOCAST)
if (!Common.Configured(suspend_keys))
suspend_keys := []
else
suspend_keys := StrSplit(suspend_keys, ",")
for not_used, key in suspend_keys
Hotkey, ~$%key%, SuspendHotkeys
hotkeys_collector := new HotkeysCollector()
new AutocastByHold(config_name, hotkeys_collector)
new AutomaticCamera(config_name, hotkeys_collector)
new Camera(config_name, hotkeys_collector)
new CenterCasts(config_name, hotkeys_collector)
new FixedClicks(config_name, hotkeys_collector)
new Combos(config_name, hotkeys_collector)
new ComboHolds(config_name, hotkeys_collector)
new ToggleHolds(config_name, hotkeys_collector)
new HoldToggles(config_name, hotkeys_collector)
new RelativeClicks(config_name, hotkeys_collector)
new Hacker(config_name, hotkeys_collector, played_already)
new Gamepad(config_name, hotkeys_collector)
autocast_by_toggle := new AutocastByToggle(config_name
, hotkeys_collector
, played_already
, autocast_prev_state)
played_already := false
already_restarted := Common.IfActive(window_ids)
previous_id := ""
SetTimer, MainLoop, % _MAIN_LOOP_DELAY
MainLoop()
{
global already_restarted
global hotkeys_suspended_by_user
global kill_on_exit
global played_already
global previous_id
global suspend_keys
global tray_instance
global window_ids
id := Common.IfActive(window_ids)
if (!id)
{
if (!A_IsSuspended)
Suspend, On
for not_used, key in suspend_keys
Hotkey, $%key%, Off
already_restarted := false
previous_id := ""
if (!Common.IfExist(window_ids))
{
if (played_already and kill_on_exit)
ExitApp
played_already := false
}
}
else
{
if (!already_restarted
or (previous_id and (id != previous_id)))
{
fn := ObjBindMethod(tray_instance, "RestartAction", played_already)
SetTimer, %fn%, -3000
already_restarted := true
}
if (!played_already and Common.Configured(suspend_keys))
{
for not_used, key in suspend_keys
Hotkey, $%key%, On
if (hotkeys_suspended_by_user)
Suspend, On
}
previous_id := id
played_already := true
}
}
SuspendHotkeys()
{
Suspend
global autocast_by_toggle
global hotkeys_suspended_by_user
global suspend_stops_autocast
hotkeys_suspended_by_user := A_IsSuspended
if (suspend_stops_autocast
and (!A_IsSuspended or autocast_by_toggle.any_timer_on))
autocast_by_toggle.ToggleAllTimers()
}