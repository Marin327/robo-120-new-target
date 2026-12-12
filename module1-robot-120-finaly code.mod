MODULE Module1

    ! Safe workspace targets for IRB 120
    CONST robtarget pHome       := [[245, 0, 345],   [0, 0, 1, 0], [0, 0, 0, 0], [9E9, 9E9, 9E9, 9E9, 9E9, 9E9]];
    CONST robtarget pPickAbove  := [[235, -60, 315], [0, 0, 1, 0], [0, 0, 0, 0], [9E9, 9E9, 9E9, 9E9, 9E9, 9E9]];
    CONST robtarget pPick       := [[235, -60, 275], [0, 0, 1, 0], [0, 0, 0, 0], [9E9, 9E9, 9E9, 9E9, 9E9, 9E9]];
    CONST robtarget pPlaceAbove := [[235, 60, 315],  [0, 0, 1, 0], [0, 0, 0, 0], [9E9, 9E9, 9E9, 9E9, 9E9, 9E9]];
    CONST robtarget pPlace      := [[235, 60, 275],  [0, 0, 1, 0], [0, 0, 0, 0], [9E9, 9E9, 9E9, 9E9, 9E9, 9E9]];

    ! Process state variables and counters
    VAR bool clamp_state := FALSE;
    VAR bool batch_ready := FALSE;
    VAR num completed_cycles := 0;
    VAR num total_processed := 0;
    CONST num TARGET_CYCLES := 3;

    ! Single entry point for clamp state (ready for real I/O mapping)
    PROC SetClampState(bool active)
        clamp_state := active;
    ENDPROC

    ! Single pick-and-place motion sequence
    PROC ExecuteCycle(num dwell_time)
        MoveJ pHome, v200, fine, tool0;

        MoveJ pPickAbove, v200, fine, tool0;
        MoveL pPick, v100, fine, tool0;
        SetClampState TRUE;
        WaitTime dwell_time;
        MoveL pPickAbove, v150, fine, tool0;

        MoveJ pPlaceAbove, v200, fine, tool0;
        MoveL pPlace, v100, fine, tool0;
        SetClampState FALSE;
        WaitTime dwell_time;
        MoveL pPlaceAbove, v150, fine, tool0;

        MoveJ pHome, v200, fine, tool0;
    ENDPROC

    ! Select dwell time based on completed cycle count
    PROC RunPath30()
        IF completed_cycles = 1 THEN
            ExecuteCycle 1.0;
        ELSE
            ExecuteCycle 0.5;
        ENDIF
    ENDPROC

    PROC main()
        completed_cycles := 0;
        batch_ready := FALSE;

        FOR i FROM 1 TO TARGET_CYCLES DO
            RunPath30;
            completed_cycles := completed_cycles + 1;
            total_processed := total_processed + 1;
            TPWrite "Cycle completed: " \Num:=completed_cycles;

            IF completed_cycles >= TARGET_CYCLES THEN
                batch_ready := TRUE;
                TPWrite "Batch finished. Total processed: " \Num:=total_processed;
            ENDIF
        ENDFOR

        ! Return to safe home position at the end of the program
        MoveJ pHome, v200, fine, tool0;
    ENDPROC

ENDMODULE