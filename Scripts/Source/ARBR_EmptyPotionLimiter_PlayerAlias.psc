Scriptname ARBR_EmptyPotionLimiter_PlayerAlias extends ReferenceAlias

; =========================
; PROPERTIES
; =========================

; The same empty bottle item ARBR uses
MiscObject Property _p7ARBR_EmptyBottle Auto

; Max number of bottles the player is allowed to carry
Int Property BottleCap = 20 Auto

; If true, extra bottles are dropped instead of deleted
Bool Property DropOverflowInsteadOfDelete = False Auto

Actor PlayerRef

Event OnInit()
    PlayerRef = GetReference() as Actor
    if PlayerRef
        ; Only listen for changes to empty bottles
        AddInventoryEventFilter(_p7ARBR_EmptyBottle)
    endif
EndEvent

Event OnPlayerLoadGame()
    if !PlayerRef
        PlayerRef = GetReference() as Actor
    endif
    if PlayerRef
        AddInventoryEventFilter(_p7ARBR_EmptyBottle)
    endif
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemRef, ObjectReference akSourceContainer)
    if akBaseItem != _p7ARBR_EmptyBottle
        return
    endif

    if PlayerRef == None
        PlayerRef = GetReference() as Actor
        if PlayerRef == None
            return
        endif
    endif

    ClampBottles()
EndEvent

Function ClampBottles()
    if BottleCap <= 0
        Int current = PlayerRef.GetItemCount(_p7ARBR_EmptyBottle)
        if current > 0
            RemoveOrDrop(current)
        endif
        return
    endif

    Int currentCount = PlayerRef.GetItemCount(_p7ARBR_EmptyBottle)
    if currentCount <= BottleCap
        return
    endif

    Int overflow = currentCount - BottleCap
    RemoveOrDrop(overflow)
EndFunction

Function RemoveOrDrop(Int count)
    if count <= 0
        return
    endif

    if DropOverflowInsteadOfDelete
        while count > 0
            PlayerRef.DropObject(_p7ARBR_EmptyBottle, 1)
            count -= 1
        endwhile
    else
        PlayerRef.RemoveItem(_p7ARBR_EmptyBottle, count, True)
    endif
EndFunction

; These will be used later by the MCM / config quest
Function SetBottleCap(Int newCap)
    BottleCap = newCap
    ClampBottles()
EndFunction

Function SetDropOverflow(Bool flag)
    DropOverflowInsteadOfDelete = flag
EndFunction
