MODULE Module1

    CONST robtarget Target_10 := [[240,0,360],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_20 := [[240,80,330],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_30 := [[240,80,270],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_40 := [[230,-80,320],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    PROC Path_10()
        MoveJ Target_10, v200, fine, tool0\WObj:=wobj0;
        MoveL Target_20, v100, z10, tool0\WObj:=wobj0;
        MoveL Target_30, v100, fine, tool0\WObj:=wobj0;
        WaitTime 0.5;
        MoveL Target_40, v100, z10, tool0\WObj:=wobj0;
        MoveJ Target_10, v200, fine, tool0\WObj:=wobj0;
    ENDPROC

    PROC main()
        FOR i FROM 1 TO 5 DO
            Path_10;
            WaitTime 0.5;
        ENDFOR
        Stop;
    ENDPROC

ENDMODULE