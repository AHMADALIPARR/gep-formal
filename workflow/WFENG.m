; SPDX-License-Identifier: AGPL-3.0-only
; Copyright (C) 2026 AHMADALIPARR
; YottaDB workflow engine: linearized p-code interpreter over
; ^WF(WFID,"code",PC), registers in ^RUN(RUNID,"reg",n), receipts
; in ^RUN(RUNID,"receipt",NODEID), state in ^RUN(RUNID,"state").
; External calls via r30_xc.xc (libr30_xc.so).
;
; Fix vs draft: XC_CALL|fn|kind|spec|out|rc carries five fields
; after the op; DISPATCH now parses A5 so the rc slot survives.
; EMIT_REC|node|rc|out likewise passes all fields through.
WFENG ;
 QUIT
 ;
RUN(WFID,RUNID) ;
 NEW PC,INS,OP,A1,A2,A3,A4,A5,BRANCHED
 SET PC=1
 SET ^RUN(RUNID,"state")="RUNNING^"_PC_"^0^0"
 FOR  QUIT:PC=""  DO  QUIT:$PIECE(^RUN(RUNID,"state"),"^",1)="HALTED"
 . SET INS=$GET(^WF(WFID,"code",PC))
 . IF INS="" SET ^RUN(RUNID,"state")="HALTED^"_PC_"^0^99" QUIT
 . SET OP=$PIECE(INS,"|",1)
 . SET A1=$PIECE(INS,"|",2)
 . SET A2=$PIECE(INS,"|",3)
 . SET A3=$PIECE(INS,"|",4)
 . SET A4=$PIECE(INS,"|",5)
 . SET A5=$PIECE(INS,"|",6)
 . SET BRANCHED=0
 . DO DISPATCH(WFID,RUNID,OP,A1,A2,A3,A4,A5,.PC,.BRANCHED)
 . IF 'BRANCHED SET PC=PC+1
 . SET ^RUN(RUNID,"state")=$SELECT($PIECE(^RUN(RUNID,"state"),"^",1)="HALTED":"HALTED",1:"RUNNING")_"^"_PC_"^0^"_$GET(^RUN(RUNID,"reg",4),0)
 QUIT
 ;
DISPATCH(WFID,RUNID,OP,A1,A2,A3,A4,A5,PC,BRANCHED) ;
 IF OP="LDK" SET ^RUN(RUNID,"reg",A1)=$GET(^WF(WFID,"const",A2)) QUIT
 IF OP="MOV" SET ^RUN(RUNID,"reg",A1)=$GET(^RUN(RUNID,"reg",A2)) QUIT
 IF OP="JMP" SET PC=$GET(^WF(WFID,"label",A1),A1),BRANCHED=1 QUIT
 IF OP="JNZ" IF +$GET(^RUN(RUNID,"reg",A1))'=0 SET PC=$GET(^WF(WFID,"label",A2),A2),BRANCHED=1 QUIT
 IF OP="JZ"  IF +$GET(^RUN(RUNID,"reg",A1))=0 SET PC=$GET(^WF(WFID,"label",A2),A2),BRANCHED=1 QUIT
 IF OP="XC_CALL" DO EXECXC(RUNID,A1,A2,A3,A4,A5) QUIT
 IF OP="EMIT_REC" DO EMITREC(RUNID,A1,A2,A3) QUIT
 IF OP="HALT" SET ^RUN(RUNID,"state")="HALTED^"_PC_"^0^"_+$GET(^RUN(RUNID,"reg",A1),1) QUIT
 QUIT
 ;
; XC_CALL fields: A1=fn A2=kind_slot A3=spec_slot A4=out_slot A5=rc_slot
EXECXC(RUNID,FN,KIND_SLOT,SPEC_SLOT,OUT_SLOT,RC_SLOT) ;
 NEW KIND,SPEC,OUT,RC,ST
 SET KIND=+$GET(^RUN(RUNID,"reg",KIND_SLOT),0)
 SET SPEC=$GET(^RUN(RUNID,"reg",SPEC_SLOT),"")
 SET OUT="",RC=1
 IF FN=1 SET ST=$$r30_xc_run_step^r30_xc(KIND,SPEC,.OUT,.RC)
 IF FN=2 SET ST=$$r30_xc_sha256_file^r30_xc(SPEC,.OUT,.RC)
 IF FN=3 DO
 . NEW LOGP,VECID
 . SET LOGP=$PIECE(SPEC,"^",1),VECID=$PIECE(SPEC,"^",2)
 . SET ST=$$r30_xc_kat_check^r30_xc(LOGP,VECID,.RC)
 SET ^RUN(RUNID,"reg",OUT_SLOT)=OUT
 SET ^RUN(RUNID,"reg",RC_SLOT)=RC
 QUIT
 ;
; EMIT_REC fields: A1=node A2=rc_slot A3=out_slot
EMITREC(RUNID,NODEID,RC_SLOT,OUT_SLOT) ;
 NEW RC,SUM
 SET RC=+$GET(^RUN(RUNID,"reg",RC_SLOT),1)
 SET SUM=$EXTRACT($GET(^RUN(RUNID,"reg",OUT_SLOT),""),1,240)
 TSTART
 SET ^RUN(RUNID,"receipt",NODEID)=RC_"^"_SUM
 TCOMMIT
 QUIT
