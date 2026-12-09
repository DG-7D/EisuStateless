#Requires AutoHotkey v2.0
#SingleInstance Force

TIMEOUT := 500

_lastImeOn := false

vkf0::
{
    global _lastImeOn

    if (A_TimeSincePriorHotkey && A_TimeSincePriorHotkey < TIMEOUT)
    {
        if (_lastImeOn)
        {
            ImeOff()
            return
        }
        else
        {
            ImeOn()
            return
        }
    }

    ImeOff()
    return
}

ImeOn()
{
    global _lastImeOn
    Send("{vk16}")
    _lastImeOn := true
}

ImeOff()
{
    global _lastImeOn
    Send("{vk1a}")
    _lastImeOn := false
}

*CapsLock::return