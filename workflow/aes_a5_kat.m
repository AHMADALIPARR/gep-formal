; SPDX-License-Identifier: AGPL-3.0-only
; Copyright (C) 2026 AHMADALIPARR
; AES_A5_KAT workflow definition: load globals, then
; DO RUN^WFENG("AES_A5_KAT",RUNID)
AES_A5_KAT ;
 SET ^WF("AES_A5_KAT","meta","rev")="a5-rcon-baseline"
 SET ^WF("AES_A5_KAT","const",1)="1"
 SET ^WF("AES_A5_KAT","const",2)="-g2012 -Wall -o build/aes.vvp rtl/aes_top.v rtl/tb_aes_kat.v"
 SET ^WF("AES_A5_KAT","const",3)="2"
 SET ^WF("AES_A5_KAT","const",4)="-N build/aes.vvp"
 SET ^WF("AES_A5_KAT","const",5)="logs/sim.log^KAT_01"
 SET ^WF("AES_A5_KAT","const",6)="0"
 ;
 SET ^WF("AES_A5_KAT","edge","N0","N1")=1
 SET ^WF("AES_A5_KAT","edge","N1","N2")=1
 ;
 ; Linearized p-code stream (pc = 1..17)
 SET ^WF("AES_A5_KAT","code",1)="LDK|1|1|0"          ; r1 = op_kind 1 (iverilog)
 SET ^WF("AES_A5_KAT","code",2)="LDK|2|2|0"          ; r2 = iverilog args
 SET ^WF("AES_A5_KAT","code",3)="XC_CALL|1|1|2|3|4"  ; fn=1, kind=r1, spec=r2, out_slot=r3, rc_slot=r4
 SET ^WF("AES_A5_KAT","code",4)="JNZ|4|ERR_HALT|0"   ; if rc != 0 jump to ERR_HALT
 SET ^WF("AES_A5_KAT","code",5)="EMIT_REC|N0|4|3|0"  ; record N0 receipt
 ;
 SET ^WF("AES_A5_KAT","code",6)="LDK|1|3|0"          ; r1 = op_kind 2 (vvp)
 SET ^WF("AES_A5_KAT","code",7)="LDK|2|4|0"          ; r2 = vvp args
 SET ^WF("AES_A5_KAT","code",8)="XC_CALL|1|1|2|3|4"  ; run vvp
 SET ^WF("AES_A5_KAT","code",9)="JNZ|4|ERR_HALT|0"
 SET ^WF("AES_A5_KAT","code",10)="EMIT_REC|N1|4|3|0"
 ;
 SET ^WF("AES_A5_KAT","code",11)="LDK|2|5|0"         ; r2 = "logs/sim.log^KAT_01"
 SET ^WF("AES_A5_KAT","code",12)="XC_CALL|3|0|2|3|4" ; fn=3 -> r30_xc_kat_check
 SET ^WF("AES_A5_KAT","code",13)="JNZ|4|ERR_HALT|0"
 SET ^WF("AES_A5_KAT","code",14)="EMIT_REC|N2|4|3|0"
 SET ^WF("AES_A5_KAT","code",15)="LDK|6|6|0"         ; r6 = 0
 SET ^WF("AES_A5_KAT","code",16)="HALT|6|0|0"        ; exit 0
 ;
 SET ^WF("AES_A5_KAT","label","ERR_HALT")=17
 SET ^WF("AES_A5_KAT","code",17)="HALT|4|0|0"        ; exit with failure rc in r4
 QUIT
