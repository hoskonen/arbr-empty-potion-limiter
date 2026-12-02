Scriptname ARBR_EmptyPotionLimiter_MCM extends SKI_ConfigBase

ARBR_EmptyPotionLimiter_QuestScript Property ConfigQuest Auto

Int _optCap
Int _optDrop

Event OnConfigInit()
    ModName = "ARBR Empty Potion Limiter"
EndEvent

Event OnPageReset(String page)
    if page == ""
        ; Two-column vertical layout (same pattern as GripBreaker)
        SetCursorFillMode(TOP_TO_BOTTOM)

        ; ===== LEFT COLUMN – Bottle limit =====
        SetCursorPosition(0)
        AddHeaderOption("Bottle limit")
        _optCap = AddSliderOption("Max empty bottles carried", ConfigQuest.CurrentCap as float, "{0}")

        ; ===== RIGHT COLUMN – Dropping =====
        SetCursorPosition(1)
        AddHeaderOption("Dropping")
        _optDrop = AddToggleOption("Drop extra bottles instead of deleting", ConfigQuest.DropOverflow)
    endif
EndEvent

Event OnOptionSliderOpen(Int option)
    if option == _optCap
        SetSliderDialogStartValue(ConfigQuest.CurrentCap as float)
        SetSliderDialogDefaultValue(20.0)
        SetSliderDialogRange(1.0, 100.0)
        SetSliderDialogInterval(1.0)
    endif
EndEvent

Event OnOptionSliderAccept(Int option, Float value)
    if option == _optCap
        Int newCap = value as Int
        ConfigQuest.CurrentCap = newCap
        SetSliderOptionValue(_optCap, newCap, "{0}")
        ConfigQuest.ApplySettings()
    endif
EndEvent

Event OnOptionSelect(Int option)
    if option == _optDrop
        Bool newValue = !ConfigQuest.DropOverflow
        ConfigQuest.DropOverflow = newValue
        SetToggleOptionValue(_optDrop, newValue)
        ConfigQuest.ApplySettings()
    endif
EndEvent
