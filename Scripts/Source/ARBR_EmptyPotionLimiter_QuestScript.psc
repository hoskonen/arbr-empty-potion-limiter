Scriptname ARBR_EmptyPotionLimiter_QuestScript extends Quest

ARBR_EmptyPotionLimiter_PlayerAlias Property PlayerAliasScript Auto

Int Property CurrentCap = 20 Auto
Bool Property DropOverflow = False Auto

Event OnInit()
    ApplySettings()
EndEvent

Event OnPlayerLoadGame()
    ApplySettings()
EndEvent

Function ApplySettings()
    if PlayerAliasScript
        PlayerAliasScript.SetBottleCap(CurrentCap)
        PlayerAliasScript.SetDropOverflow(DropOverflow)
    endif
EndFunction
