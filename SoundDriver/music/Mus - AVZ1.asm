BGM_AVZ1_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_AVZ1_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_AVZ1_DAC
	smpsHeaderFM        BGM_AVZ1_FM1,	$00, $00
	smpsHeaderFM        BGM_AVZ1_FM2,	$00, $00
	smpsHeaderFM        BGM_AVZ1_FM3,	$00, $00
	smpsHeaderFM        BGM_AVZ1_FM4,	$00, $00
	smpsHeaderFM        BGM_AVZ1_FM5,	$00, $00
	smpsHeaderPSG       BGM_AVZ1_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_AVZ1_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_AVZ1_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_AVZ1_FM1:
	smpsPan             panCenter, $00
	dc.b	nRst, $18
	smpsSetvoice        $00
	smpsAlterVol        $0A
	dc.b	nC2, $08, nD2, nE2

BGM_AVZ1_Loop1B:
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10, nE2, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08, smpsNoAttack, nF2, $03, nRst, $05, nF3, $08, nRst, nF2
	smpsAlterNote       $00
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10
	smpsAlterNote       $EC
	dc.b	nG2, $03, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, $0C, nRst, $08, nGs3, $03, nRst, $05
	smpsAlterNote       $F2
	dc.b	nF3, $0B, nRst, $05
	smpsAlterNote       $00
	dc.b	nD2, $08, nE2, $0B, nRst, $05, nE2, $08, nRst, $10, nE2, $03
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08, smpsNoAttack, nF2, $03, nRst, $05, nF3, $08, nRst, nF2
	smpsAlterNote       $00
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10
	smpsAlterNote       $EC
	dc.b	nG2, $03, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, $04, nGs3, $08, nE3, nD3, nC3, nA2
	smpsAlterNote       $F2
	dc.b	nF2
	smpsAlterNote       $00
	smpsLoop            $00, $04, BGM_AVZ1_Loop1B

BGM_AVZ1_Loop1C:
	dc.b	nD2, $0B, nRst, $05, nD2, $08, nRst, $10, nC2, $04, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$0A, nRst, $08, smpsNoAttack, nD2, $03, nRst, $05, nD3, $08, nRst, nD2
	dc.b	nC2, $0B, nRst, $05, nC2, $08, nRst, $10
	smpsAlterNote       $EC
	dc.b	nG2, $03, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, $0C, nRst, $08, nGs3, $03, nRst, $05
	smpsAlterNote       $F2
	dc.b	nF3, $0B, nRst, $05
	smpsAlterNote       $00
	dc.b	nD2, $08, nE2, $0B, nRst, $05, nE2, $08, nRst, $10, nE2, $03
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08, smpsNoAttack, nF2, $03, nRst, $05, nF3, $08, nRst, nF2
	smpsAlterNote       $00
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10
	smpsAlterNote       $EC
	dc.b	nG2, $03, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, $04, nGs3, $08, nE3, nD3, nC3, nA2
	smpsAlterNote       $F2
	dc.b	nF2
	smpsAlterNote       $00
	smpsLoop            $00, $02, BGM_AVZ1_Loop1C

BGM_AVZ1_Loop1D:
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10, nE2, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08, smpsNoAttack, nF2, $03, nRst, $05, nF3, $08, nRst, nF2
	smpsAlterNote       $00
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10
	smpsAlterNote       $EC
	dc.b	nG2, $03, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, $0C, nRst, $08, nGs3, $03, nRst, $05
	smpsAlterNote       $F2
	dc.b	nF3, $0B, nRst, $05
	smpsAlterNote       $00
	dc.b	nD2, $08, nE2, $0B, nRst, $05, nE2, $08, nRst, $10, nE2, $03
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08, smpsNoAttack, nF2, $03, nRst, $05, nF3, $08, nRst, nF2
	smpsAlterNote       $00
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10
	smpsAlterNote       $EC
	dc.b	nG2, $03, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, $04, nGs3, $08, nE3, nD3, nC3, nA2
	smpsAlterNote       $F2
	dc.b	nF2
	smpsAlterNote       $00
	smpsLoop            $00, $02, BGM_AVZ1_Loop1D

BGM_AVZ1_Loop1E:
	dc.b	nE2, $0B, nRst, $05, nE2, $08, nRst, $10, nE2, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08, smpsNoAttack, nF2, $03, nRst, $05, nF3, $08, nRst, nF2
	smpsAlterNote       $00
	dc.b	nD2, $0B, nRst, $05, nD2, $08, nRst, $10
	smpsAlterNote       $F2
	dc.b	nF2, $03, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$0A, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs2, $03, nRst, $05
	smpsAlterNote       $F2
	dc.b	nF2, $0B, nRst, $05
	smpsAlterNote       $00
	dc.b	nC2, $08, nE2, $0B, nRst, $05, nE2, $08, nRst, $10, nE2, $03
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08, smpsNoAttack, nF2, $03, nRst, $05, nF3, $08, nRst, nF2
	dc.b	nF2, $03, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$05, nRst, smpsNoAttack, nG2, $08, nRst, $10
	smpsAlterNote       $00
	dc.b	nE3, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$0C, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs3, $03, nRst, $05, nE3, $0B, nRst, $05, nD3, $08
	smpsLoop            $00, $04, BGM_AVZ1_Loop1E
	smpsPan             panCenter, $00
	smpsJump            BGM_AVZ1_Loop1B

; FM2 Data
BGM_AVZ1_FM2:
	smpsPan             panCenter, $00
	dc.b	nRst, $30

BGM_AVZ1_Jump03:
	dc.b	nRst, $7F, $7F, $7F, $7F, $7F, $7F, $06
	smpsSetvoice        $03
	smpsAlterVol        $08
	dc.b	nE3, $10, nB3, $03, nRst, $05, nE4, $08, nRst, nC4, $03, nRst
	dc.b	$05, nA3, $08, nRst, nB3, $03, nRst, $05, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $48
	dc.b	$03
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nE3, $08, nGs3, $03, nRst, $05, nB3, $08, nE4, nRst, nD4, $03
	dc.b	nRst, $05, nC4, $08, nRst, nE4, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$02
	smpsAlterNote       $F2
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nE3, $10, nB3, $03, nRst, $05, nE4, $08, nRst, nC4, $03, nRst
	dc.b	$05, nA3, $08, nRst, nB3, $03, nRst, $05, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $48
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nE3, $08, nGs3, $03, nRst, $05, nB3, $08, nE4, nD4, nA4, nGs4
	dc.b	nRst, nE4, nE4, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nE4, nRst, $60
	smpsAlterVol        $DB
	smpsAlterNote       $00
	dc.b	nE3, $08, nGs3, $03, nRst, $05, nB3, $08, nE4, nD4, nA4, nGs4
	dc.b	nRst, nE4, nE4, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01
	smpsSetvoice        $04
	smpsAlterVol        $02
	smpsAlterNote       $00
	dc.b	nD5, $60, nC5, $18, nB4, nGs4
	smpsAlterNote       $F2
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$1F, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nD5, $18, nC5, nD5, nD6, nC6, nA5, nGs5
	smpsAlterNote       $F2
	dc.b	nF5
	smpsAlterNote       $00
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$1F, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nD5, $08, nD5, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$1A, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$08
	smpsSetvoice        $03
	smpsAlterVol        $FE
	dc.b	nE3, $10, nB3, $03, nRst, $05, nE4, $08, nRst, nC4, $03, nRst
	dc.b	$05, nA3, $08, nRst, nB3, $03, nRst, $05, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $48
	dc.b	$03
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nE3, $08, nGs3, $03, nRst, $05, nB3, $08, nE4, nRst, nD4, $03
	dc.b	nRst, $05, nC4, $08, nRst, nE4, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$02
	smpsAlterNote       $F2
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nE3, $10, nB3, $03, nRst, $05, nE4, $08, nRst, nC4, $03, nRst
	dc.b	$05, nA3, $08, nRst, nB3, $03, nRst, $05, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $48
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nE3, $08, nGs3, $03, nRst, $05, nB3, $08, nE4, nD4, nA4, nGs4
	dc.b	nRst, nE4, nE4, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nE4, nRst, $60
	smpsAlterVol        $DB
	smpsAlterNote       $00
	dc.b	nE3, $08, nGs3, $03, nRst, $05, nB3, $08, nE4, nD4, nA4, nGs4
	dc.b	nRst, nE4, nE4, $03, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01

BGM_AVZ1_Loop1A:
	smpsAlterNote       $00
	dc.b	nE3, $10, nB3, $03, nRst, $05, nE4, $08, nRst, nC4, $03, nRst
	dc.b	$05, nA3, $08, nRst, nB3, $03, nRst, $05, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $48
	dc.b	$03
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nD3, $08, nGs3, $03, nRst, $05, nB3, $08, nD4, nRst, nD4, $03
	dc.b	nRst, $05
	smpsAlterNote       $EC
	dc.b	nG4, $08, nRst
	smpsAlterNote       $F2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$04
	smpsAlterNote       $00
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nC4, $08, nE3, $10, nB3, $03, nRst, $05, nE4, $08, nRst, nC4
	dc.b	$03, nRst, $05, nA3, $08, nRst, nB3, $03, nRst, $05, nB3, $03
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $48
	dc.b	$03
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, nG3, $08
	smpsAlterNote       $00
	dc.b	nC4, $03, nRst, $05, nE4, $08
	smpsAlterNote       $EC
	dc.b	nG4, nRst
	smpsAlterNote       $F2
	dc.b	nF4, $03, nRst, $05
	smpsAlterNote       $00
	dc.b	nB4, $08, nRst, nC5, nB4, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $48
	dc.b	$03
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01
	smpsAlterNote       $EC
	dc.b	nG4, $08
	smpsLoop            $00, $02, BGM_AVZ1_Loop1A
	dc.b	nRst, $7F, $7F, $7F, $7F, $7F, $7F, $06
	smpsAlterVol        $F8
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_AVZ1_Jump03

; FM3 Data
BGM_AVZ1_FM3:
	smpsPan             panCenter, $00
	dc.b	nRst, $30

BGM_AVZ1_Jump02:
	smpsSetvoice        $01
	smpsAlterVol        $0A
	dc.b	nB4, $03, nC5, $05, nB4, $30, nA4, $08, nGs4
	smpsAlterNote       $F2
	dc.b	nF4, $10
	smpsAlterNote       $00
	dc.b	nGs4, $08, nE4, $10
	smpsAlterNote       $F2
	dc.b	nF4, $08
	smpsAlterNote       $00
	dc.b	nD4, $10, nE4, $08, nC4, nD4, nE4, nD4, $10
	smpsAlterNote       $F2
	dc.b	nF4, $08
	smpsAlterNote       $00
	dc.b	nE4, $03
	smpsAlterNote       $F2
	dc.b	nF4, $05
	smpsAlterNote       $00
	dc.b	nE4, $39, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01
	smpsAlterNote       $00
	dc.b	nB4, $03, nC5, $05, nB4, $30, nA4, $08, nGs4
	smpsAlterNote       $F2
	dc.b	nF4, $10
	smpsAlterNote       $00
	dc.b	nGs4, $08, nE4, $10
	smpsAlterNote       $F2
	dc.b	nF4, $08
	smpsAlterNote       $00
	dc.b	nD4, $10, nE4, $08, nC4, nD4, nE4, nGs4, $10, nA4, $08, nB4
	dc.b	$03, nC5, $05, nB4, $39, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01
	smpsAlterVol        $09
	smpsAlterNote       $00
	dc.b	$03, nC5, $05, nB4, $30, nA4, $08, nGs4
	smpsAlterNote       $F2
	dc.b	nF4, $10
	smpsAlterNote       $00
	dc.b	nGs4, $08, nE4, $10
	smpsAlterNote       $F2
	dc.b	nF4, $08
	smpsAlterNote       $00
	dc.b	nD4, $10, nE4, $08, nC4, nD4, nE4, nD4, $10
	smpsAlterNote       $F2
	dc.b	nF4, $08
	smpsAlterNote       $00
	dc.b	nE4, $03
	smpsAlterNote       $F2
	dc.b	nF4, $05
	smpsAlterNote       $00
	dc.b	nE4, $39, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01
	smpsAlterVol        $F7
	smpsAlterNote       $00
	dc.b	nB4, $03, nC5, $05, nB4, $30, nA4, $08, nGs4
	smpsAlterNote       $F2
	dc.b	nF4, $10
	smpsAlterNote       $00
	dc.b	nGs4, $08, nE4, $10
	smpsAlterNote       $F2
	dc.b	nF4, $08
	smpsAlterNote       $00
	dc.b	nD4, $10, nE4, $08, nC4, nD4, nE4, nGs4, $10, nA4, $08, nB4
	dc.b	$03, nC5, $05, nB4, $39, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, nRst, $10
	smpsSetvoice        $04
	smpsAlterVol        $09
	smpsAlterNote       $FC
	dc.b	nD5, $60, nC5, $18
	smpsAlterNote       $FA
	dc.b	nB4
	smpsAlterNote       $FB
	dc.b	nGs4
	smpsAlterNote       $EE
	dc.b	nF4
	smpsAlterNote       $FC
	dc.b	nD4, $03, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$1F, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01
	smpsAlterNote       $FC
	dc.b	nD5, $18, nC5, nD5, nD6, nC6
	smpsAlterNote       $FA
	dc.b	nA5
	smpsAlterNote       $FB
	dc.b	nGs5
	smpsAlterNote       $EE
	dc.b	nF5
	smpsAlterNote       $FC
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$1F, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01
	smpsAlterNote       $FC
	dc.b	nD5, $08, nD5, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$1A, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01
	smpsSetvoice        $01
	smpsAlterNote       $FA
	dc.b	nB4, $03
	smpsAlterNote       $FC
	dc.b	nC5, $05
	smpsAlterNote       $FA
	dc.b	nB4, $30, nA4, $08
	smpsAlterNote       $FB
	dc.b	nGs4
	smpsAlterNote       $EE
	dc.b	nF4, $10
	smpsAlterNote       $FB
	dc.b	nGs4, $08
	smpsAlterNote       $FC
	dc.b	nE4, $10
	smpsAlterNote       $EE
	dc.b	nF4, $08
	smpsAlterNote       $FC
	dc.b	nD4, $10, nE4, $08, nC4, nD4, nE4, nD4, $10
	smpsAlterNote       $EE
	dc.b	nF4, $08
	smpsAlterNote       $FC
	dc.b	nE4, $03
	smpsAlterNote       $EE
	dc.b	nF4, $05
	smpsAlterNote       $FC
	dc.b	nE4, $39, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $09
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01
	smpsAlterVol        $F7
	smpsAlterNote       $FA
	dc.b	nB4, $03
	smpsAlterNote       $FC
	dc.b	nC5, $05
	smpsAlterNote       $FA
	dc.b	nB4, $30, nA4, $08
	smpsAlterNote       $FB
	dc.b	nGs4
	smpsAlterNote       $EE
	dc.b	nF4, $10
	smpsAlterNote       $FB
	dc.b	nGs4, $08
	smpsAlterNote       $FC
	dc.b	nE4, $10
	smpsAlterNote       $EE
	dc.b	nF4, $08
	smpsAlterNote       $FC
	dc.b	nD4, $10, nE4, $08, nC4, nD4, nE4
	smpsAlterNote       $FB
	dc.b	nGs4, $10
	smpsAlterNote       $FA
	dc.b	nA4, $08, nB4, $03
	smpsAlterNote       $FC
	dc.b	nC5, $05
	smpsAlterNote       $FA
	dc.b	nB4, $39, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $07
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01
	smpsSetvoice        $04
	smpsAlterVol        $09

BGM_AVZ1_Loop10:
	smpsAlterNote       $E7
	dc.b	nG5, $19, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nGs5, $19, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01
	smpsAlterNote       $FC
	dc.b	nE5, $18
	smpsAlterNote       $EE
	dc.b	nF5
	smpsAlterNote       $FC
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$13, nC5, $18
	smpsAlterNote       $FA
	dc.b	nA4, $03, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$52, nA4, $08, $03, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$2A
	smpsAlterNote       $EE
	dc.b	nF4, $18
	smpsAlterNote       $FC
	dc.b	nD4, $03
	smpsAlterVol        $01

BGM_AVZ1_Loop0F:
	dc.b	smpsNoAttack, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD4
	smpsLoop            $00, $02, BGM_AVZ1_Loop0F
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, $01
	smpsAlterVol        $FB
	smpsLoop            $01, $02, BGM_AVZ1_Loop10
	smpsAlterNote       $E7
	dc.b	nG5, $19, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $04
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nGs5, $19, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	$01
	smpsAlterNote       $FC
	dc.b	nE5, $18
	smpsAlterNote       $EE
	dc.b	nF5
	smpsAlterNote       $FC
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	$13, nC5, $18
	smpsAlterNote       $FA
	dc.b	nA4, $03, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$52, nA4, $08, $03, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	$2A
	smpsAlterNote       $EE
	dc.b	nF4, $18
	smpsAlterNote       $FC
	dc.b	nD4, $03
	smpsAlterVol        $01

BGM_AVZ1_Loop11:
	dc.b	smpsNoAttack, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD4
	smpsLoop            $00, $02, BGM_AVZ1_Loop11
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, $01, nRst, $03

BGM_AVZ1_Loop12:
	smpsAlterVol        $01
	dc.b	smpsNoAttack, $04
	smpsLoop            $00, $09, BGM_AVZ1_Loop12

BGM_AVZ1_Loop13:
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	smpsLoop            $00, $0C, BGM_AVZ1_Loop13
	dc.b	smpsNoAttack, nRst

BGM_AVZ1_Loop14:
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	smpsLoop            $00, $0B, BGM_AVZ1_Loop14

BGM_AVZ1_Loop16:
	dc.b	smpsNoAttack, nRst

BGM_AVZ1_Loop15:
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	smpsLoop            $00, $0C, BGM_AVZ1_Loop15
	smpsLoop            $01, $02, BGM_AVZ1_Loop16
	dc.b	smpsNoAttack, nRst

BGM_AVZ1_Loop17:
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	smpsLoop            $00, $0B, BGM_AVZ1_Loop17
	dc.b	smpsNoAttack, nRst

BGM_AVZ1_Loop18:
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	smpsLoop            $00, $0C, BGM_AVZ1_Loop18
	dc.b	smpsNoAttack, nRst

BGM_AVZ1_Loop19:
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	smpsLoop            $00, $0A, BGM_AVZ1_Loop19
	dc.b	smpsNoAttack, $01
	smpsAlterVol        $8F
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_AVZ1_Jump02

; FM4 Data
BGM_AVZ1_FM4:
	smpsPan             panCenter, $00
	dc.b	nRst, $30

BGM_AVZ1_Jump01:
	dc.b	nRst, $10
	smpsSetvoice        $02
	smpsAlterVol        $0D
	smpsPan             panLeft, $00

BGM_AVZ1_Loop0B:
	smpsAlterNote       $FA

BGM_AVZ1_Loop0A:
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	$01, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10, nE4, $08, nRst, $10
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD4, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10
	smpsAlterNote       $FA
	dc.b	nA3, $08, nRst, $10
	smpsLoop            $00, $03, BGM_AVZ1_Loop0A
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	$01, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $28
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $27
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $1B, nRst, $10
	smpsLoop            $01, $02, BGM_AVZ1_Loop0B
	smpsAlterNote       $FA

BGM_AVZ1_Loop0C:
	dc.b	nA3, $08, nRst, $10, nB3, $09, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	$01, nRst, $08
	smpsAlterNote       $FA
	dc.b	nB3, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $08, nRst, $10
	smpsAlterNote       $E7
	dc.b	nG3, $08, nRst, $10
	smpsAlterNote       $FA
	dc.b	nA3, $09, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA3, nRst, $08
	smpsAlterNote       $FA
	dc.b	nB3, nRst, $10
	smpsAlterNote       $FB
	dc.b	nGs3, $08, nRst, $10
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	$01, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10, nE4, $08, nRst, $10
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD4, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10
	smpsAlterNote       $FA
	dc.b	nA3, $08, nRst, $10
	smpsLoop            $00, $02, BGM_AVZ1_Loop0C

BGM_AVZ1_Loop0D:
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	$01, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10, nE4, $08, nRst, $10
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD4, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10
	smpsAlterNote       $FA
	dc.b	nA3, $08, nRst, $10
	smpsLoop            $00, $03, BGM_AVZ1_Loop0D
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	$01, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $28
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $27
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$02, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $1B, nRst, $10
	smpsAlterNote       $FA

BGM_AVZ1_Loop0E:
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	$01, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10, nE4, $08, nRst, $10
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD4, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10
	smpsAlterNote       $FA
	dc.b	nA3, $08, nRst, $10
	smpsLoop            $00, $07, BGM_AVZ1_Loop0E
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	$01, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10, nE4, $08, nRst, $10
	smpsAlterNote       $FA
	dc.b	nB3, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $16
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $21
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD4, nRst, $08
	smpsAlterNote       $FC
	dc.b	nC4, nRst, $10
	smpsAlterNote       $FA
	dc.b	nA3, $08
	smpsAlterVol        $F3
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_AVZ1_Jump01

; FM5 Data
BGM_AVZ1_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $30

BGM_AVZ1_Jump00:
	smpsSetvoice        $02
	smpsAlterVol        $0D
	dc.b	nB3, $08, nRst
	smpsPan             panRight, $00

BGM_AVZ1_Loop05:
	dc.b	nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $10, nC4, $08, nRst, $10, nGs3, $08, nRst, $10, nGs3
	dc.b	$09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs3, nRst, $18, nB3, $08, nRst
	smpsLoop            $00, $03, BGM_AVZ1_Loop05
	dc.b	nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $28, nGs3, $08, nRst, $10, nGs3, $09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $02
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA3, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nGs3
	smpsAlterNote       $00

BGM_AVZ1_Loop06:
	dc.b	nB3, $08, nRst, nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $10, nC4, $08, nRst, $10, nGs3, $08, nRst, $10, nGs3
	dc.b	$09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs3, nRst, $18
	smpsLoop            $00, $03, BGM_AVZ1_Loop06
	dc.b	nB3, $08, nRst, nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $28, nGs3, $08, nRst, $10, nGs3, $09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $02
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA3, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nGs3
	smpsAlterNote       $00

BGM_AVZ1_Loop07:
	dc.b	nB3, $08, nRst, nFs3, nRst, $10, nFs3, $09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs3, nRst, $10, nA3, $08, nRst, $10, nE3, $08, nRst, $10, nFs3
	dc.b	$09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs3, nRst, $18, nB3, $08, nRst, nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $10, nC4, $08, nRst, $10, nGs3, $08, nRst, $10, nGs3
	dc.b	$09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs3, nRst, $18
	smpsLoop            $00, $02, BGM_AVZ1_Loop07

BGM_AVZ1_Loop08:
	dc.b	nB3, $08, nRst, nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $10, nC4, $08, nRst, $10, nGs3, $08, nRst, $10, nGs3
	dc.b	$09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs3, nRst, $18
	smpsLoop            $00, $03, BGM_AVZ1_Loop08
	dc.b	nB3, $08, nRst, nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $28, nGs3, $08, nRst, $10, nGs3, $09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $02
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA3, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $03
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $10
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $01
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $14
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nGs3
	smpsAlterNote       $00

BGM_AVZ1_Loop09:
	dc.b	nB3, $08, nRst, nGs3, nRst, $10, nA3, $09, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, nRst, $08
	smpsAlterNote       $00
	dc.b	nA3, nRst, $10, nC4, $08, nRst, $10, nGs3, $08, nRst, $10, nGs3
	dc.b	$09, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	$01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	$01, nRst, $08
	smpsAlterNote       $00
	dc.b	nGs3, nRst, $18
	smpsLoop            $00, $08, BGM_AVZ1_Loop09
	smpsAlterVol        $F3
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_AVZ1_Jump00

; PSG1 Data
BGM_AVZ1_PSG1:
	dc.b	nRst, $33

BGM_AVZ1_Jump06:
	dc.b	nRst, $03
	smpsPSGAlterVol     $0E
	smpsAlterNote       $02
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nA1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nF1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nE1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F7
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $FD
	dc.b	nF1
	smpsAlterNote       $FB
	dc.b	nF1
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $04
	dc.b	nF1
	smpsAlterNote       $F9
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $01
	dc.b	nF1
	smpsAlterNote       $FC
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nF1
	smpsAlterNote       $FA
	dc.b	nE1, $02
	smpsAlterNote       $07
	dc.b	nF1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FD
	dc.b	nE1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nE1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nA1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nF1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nE1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F7
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $FD
	dc.b	nF1
	smpsAlterNote       $FB
	dc.b	nF1
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $04
	dc.b	nF1
	smpsAlterNote       $F9
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $01
	dc.b	nF1
	smpsAlterNote       $FC
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nF1
	smpsAlterNote       $FA
	dc.b	nE1, $02
	smpsAlterNote       $07
	dc.b	nF1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1, nRst, $10
	smpsPSGAlterVol     $09
	smpsAlterNote       $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FE
	dc.b	nAs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB2

BGM_AVZ1_Loop37:
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsLoop            $00, $02, BGM_AVZ1_Loop37
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2

BGM_AVZ1_Loop38:
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsLoop            $00, $02, BGM_AVZ1_Loop38
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03

BGM_AVZ1_Loop39:
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	smpsLoop            $00, $02, BGM_AVZ1_Loop39
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2

BGM_AVZ1_Loop3A:
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsLoop            $00, $02, BGM_AVZ1_Loop3A
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2, nRst, $03
	smpsPSGAlterVol     $0D
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nA1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nF1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nE1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F7
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $FD
	dc.b	nF1
	smpsAlterNote       $FB
	dc.b	nF1
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $04
	dc.b	nF1
	smpsAlterNote       $F9
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $01
	dc.b	nF1
	smpsAlterNote       $FC
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nF1
	smpsAlterNote       $FA
	dc.b	nE1, $02
	smpsAlterNote       $07
	dc.b	nF1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FD
	dc.b	nE1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nE1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nA1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nF1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nE1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F7
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $FD
	dc.b	nF1
	smpsAlterNote       $FB
	dc.b	nF1
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $04
	dc.b	nF1
	smpsAlterNote       $F9
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $01
	dc.b	nF1
	smpsAlterNote       $FC
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nF1
	smpsAlterNote       $FA
	dc.b	nE1, $02
	smpsAlterNote       $07
	dc.b	nF1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1, nRst, $10
	smpsPSGAlterVol     $09
	smpsAlterNote       $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FE
	dc.b	nAs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB2

BGM_AVZ1_Loop3B:
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsLoop            $00, $02, BGM_AVZ1_Loop3B
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2

BGM_AVZ1_Loop3C:
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsLoop            $00, $02, BGM_AVZ1_Loop3C
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03

BGM_AVZ1_Loop3D:
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	smpsLoop            $00, $02, BGM_AVZ1_Loop3D
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2

BGM_AVZ1_Loop3E:
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsLoop            $00, $02, BGM_AVZ1_Loop3E
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2, nRst, $03
	smpsPSGAlterVol     $0D

BGM_AVZ1_Loop3F:
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nD2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F9
	dc.b	nFs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F8
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FF
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FF
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nG1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FD
	dc.b	nE1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nE1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	smpsLoop            $00, $02, BGM_AVZ1_Loop3F
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nA1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nF1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nE1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F7
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $FD
	dc.b	nF1
	smpsAlterNote       $FB
	dc.b	nF1
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $04
	dc.b	nF1
	smpsAlterNote       $F9
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $01
	dc.b	nF1
	smpsAlterNote       $FC
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nF1
	smpsAlterNote       $FA
	dc.b	nE1, $02
	smpsAlterNote       $07
	dc.b	nF1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FD
	dc.b	nE1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F9
	dc.b	nDs1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F7
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $F8
	dc.b	nDs1
	smpsAlterNote       $FA
	dc.b	nDs1
	smpsAlterNote       $F6
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nE1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nC2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nC2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $FC
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $FB
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nA1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FA
	dc.b	nG1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $FB
	dc.b	nG1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FB
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F9
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $F8
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $FA
	dc.b	nG1
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nF1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $F8
	dc.b	nE1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FB
	dc.b	nE1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $F7
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $FD
	dc.b	nF1
	smpsAlterNote       $FB
	dc.b	nF1
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $04
	dc.b	nF1
	smpsAlterNote       $F9
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $01
	dc.b	nF1
	smpsAlterNote       $FC
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nF1
	smpsAlterNote       $FA
	dc.b	nE1, $02
	smpsAlterNote       $07
	dc.b	nF1, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1, nRst, $10
	smpsPSGAlterVol     $09
	smpsAlterNote       $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FE
	dc.b	nAs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB2

BGM_AVZ1_Loop40:
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsPSGAlterVol     $FF
	smpsLoop            $00, $02, BGM_AVZ1_Loop40
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2

BGM_AVZ1_Loop41:
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsLoop            $00, $02, BGM_AVZ1_Loop41
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03

BGM_AVZ1_Loop42:
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	smpsLoop            $00, $02, BGM_AVZ1_Loop42
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2

BGM_AVZ1_Loop43:
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $FD
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsLoop            $00, $02, BGM_AVZ1_Loop43
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nB2
	smpsAlterNote       $FE
	dc.b	nAs2, $02
	smpsAlterNote       $03
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2, nRst, $03
	smpsPSGAlterVol     $0D

BGM_AVZ1_Loop45:
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nGs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nG2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FC
	dc.b	nG2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $FC
	dc.b	nG2
	smpsAlterNote       $FD
	dc.b	nG2
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $FD
	dc.b	nG2, $02
	smpsAlterNote       $03
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $02

BGM_AVZ1_Loop44:
	dc.b	nGs2
	smpsAlterNote       $FD
	dc.b	nG2, $02
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $03
	smpsLoop            $00, $02, BGM_AVZ1_Loop44
	dc.b	nGs2
	smpsAlterNote       $FD
	dc.b	nG2
	smpsAlterNote       $FC
	dc.b	nG2
	smpsAlterNote       $01
	dc.b	nGs2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nD2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $02
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nE2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nF2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nE2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FE
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FC
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $FD
	dc.b	nE2
	smpsAlterNote       $FE
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nF2, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $02
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $FB
	dc.b	$01
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $02
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nE2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	smpsLoop            $01, $03, BGM_AVZ1_Loop45
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nGs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nG2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nG2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FC
	dc.b	nG2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $FC
	dc.b	nG2
	smpsAlterNote       $FD
	dc.b	nG2
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $FD
	dc.b	nG2, $02
	smpsAlterNote       $03
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $FF
	dc.b	$01
	smpsAlterNote       $02

BGM_AVZ1_Loop46:
	dc.b	nGs2
	smpsAlterNote       $FD
	dc.b	nG2, $02
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $03
	smpsLoop            $00, $02, BGM_AVZ1_Loop46
	dc.b	nGs2
	smpsAlterNote       $FD
	dc.b	nG2
	smpsAlterNote       $FC
	dc.b	nG2
	smpsAlterNote       $01
	dc.b	nGs2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2, $02
	smpsAlterNote       $04
	dc.b	nD2, $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $00
	dc.b	nD2
	smpsAlterNote       $05
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nD2
	smpsAlterNote       $FF
	dc.b	nD2
	smpsAlterNote       $FD
	dc.b	nD2
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterNote       $01
	dc.b	nD2
	smpsAlterNote       $FB
	dc.b	nCs2
	smpsAlterNote       $FD
	dc.b	nCs2
	smpsAlterNote       $FC
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nD2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $02
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nE2, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FB
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $FC
	dc.b	nAs1
	smpsAlterNote       $FD
	dc.b	nAs1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nB1, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $FF
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nF2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nE2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FE
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FC
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $FD
	dc.b	nE2
	smpsAlterNote       $FE
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nF2, $01, nRst, $03
	smpsPSGAlterVol     $09
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nE2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $02
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $FC
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $00
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $FB
	dc.b	$01
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $01
	dc.b	$01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	$02
	smpsAlterNote       $02
	dc.b	$01
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	$02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nE2
	smpsPSGAlterVol     $FB
	smpsJump            BGM_AVZ1_Jump06

; PSG2 Data
BGM_AVZ1_PSG2:
	dc.b	nRst, $30

BGM_AVZ1_Jump05:
	smpsPSGAlterVol     $03
	dc.b	nGs2

BGM_AVZ1_Loop29:
	dc.b	$03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $F7
	smpsLoop            $00, $07, BGM_AVZ1_Loop29
	dc.b	nA2

BGM_AVZ1_Loop2A:
	dc.b	$03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $F7
	smpsLoop            $00, $04, BGM_AVZ1_Loop2A

BGM_AVZ1_Loop2F:
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2

BGM_AVZ1_Loop2B:
	smpsPSGAlterVol     $F7
	dc.b	nGs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsLoop            $00, $07, BGM_AVZ1_Loop2B
	smpsPSGAlterVol     $F7
	dc.b	nA2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2

BGM_AVZ1_Loop2C:
	smpsPSGAlterVol     $F7
	dc.b	nB2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsLoop            $00, $03, BGM_AVZ1_Loop2C
	smpsPSGAlterVol     $F7
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2

BGM_AVZ1_Loop2D:
	smpsPSGAlterVol     $F7
	dc.b	nGs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsLoop            $00, $07, BGM_AVZ1_Loop2D

BGM_AVZ1_Loop2E:
	smpsPSGAlterVol     $F7
	dc.b	nA2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsLoop            $00, $04, BGM_AVZ1_Loop2E
	smpsPSGAlterVol     $F7
	smpsLoop            $01, $0C, BGM_AVZ1_Loop2F
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2

BGM_AVZ1_Loop30:
	smpsPSGAlterVol     $F7
	dc.b	nGs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsLoop            $00, $04, BGM_AVZ1_Loop30
	smpsPSGAlterVol     $F7
	dc.b	$0B
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $F7
	dc.b	$03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2

BGM_AVZ1_Loop35:
	smpsPSGAlterVol     $F7
	dc.b	nA2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2

BGM_AVZ1_Loop31:
	smpsPSGAlterVol     $F7
	dc.b	nB2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsLoop            $00, $03, BGM_AVZ1_Loop31
	smpsPSGAlterVol     $F7
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2

BGM_AVZ1_Loop32:
	smpsPSGAlterVol     $F7
	dc.b	nGs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsLoop            $00, $07, BGM_AVZ1_Loop32

BGM_AVZ1_Loop33:
	smpsPSGAlterVol     $F7
	dc.b	nA2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsLoop            $00, $04, BGM_AVZ1_Loop33
	smpsPSGAlterVol     $F7
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2

BGM_AVZ1_Loop34:
	smpsPSGAlterVol     $F7
	dc.b	nGs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsPSGAlterVol     $02
	dc.b	nGs2
	smpsLoop            $00, $07, BGM_AVZ1_Loop34
	smpsLoop            $01, $0B, BGM_AVZ1_Loop35
	smpsPSGAlterVol     $F7
	dc.b	nA2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	dc.b	nA2

BGM_AVZ1_Loop36:
	smpsPSGAlterVol     $F7
	dc.b	nB2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsLoop            $00, $03, BGM_AVZ1_Loop36
	smpsPSGAlterVol     $F7
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	$01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $F4
	smpsJump            BGM_AVZ1_Jump05

; PSG3 Data
BGM_AVZ1_PSG3:
	dc.b	nRst, $40

BGM_AVZ1_Jump04:
	dc.b	nRst, $10
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	$02

BGM_AVZ1_Loop1F:
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$01
	smpsLoop            $00, $03, BGM_AVZ1_Loop1F
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$02, nRst, $10
	smpsPSGAlterVol     $F2
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	$02

BGM_AVZ1_Loop20:
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$01
	smpsLoop            $00, $03, BGM_AVZ1_Loop20
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$02

BGM_AVZ1_Loop25:
	dc.b	nRst, $08

BGM_AVZ1_Loop22:
	smpsPSGAlterVol     $F2
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	$02

BGM_AVZ1_Loop21:
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$01
	smpsLoop            $00, $03, BGM_AVZ1_Loop21
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$02
	smpsLoop            $01, $02, BGM_AVZ1_Loop22

BGM_AVZ1_Loop24:
	dc.b	nRst, $10
	smpsPSGAlterVol     $F2
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	$02

BGM_AVZ1_Loop23:
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$01
	smpsLoop            $00, $03, BGM_AVZ1_Loop23
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$02
	smpsLoop            $01, $03, BGM_AVZ1_Loop24
	smpsLoop            $02, $2F, BGM_AVZ1_Loop25
	dc.b	nRst, $08

BGM_AVZ1_Loop27:
	smpsPSGAlterVol     $F2
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	$02

BGM_AVZ1_Loop26:
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$01
	smpsLoop            $00, $03, BGM_AVZ1_Loop26
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$02
	smpsLoop            $01, $02, BGM_AVZ1_Loop27
	dc.b	nRst, $10
	smpsPSGAlterVol     $F2
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	$02

BGM_AVZ1_Loop28:
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$01
	smpsLoop            $00, $03, BGM_AVZ1_Loop28
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	$02
	smpsPSGAlterVol     $F2
	smpsJump            BGM_AVZ1_Jump04

; DAC Data
BGM_AVZ1_DAC:
	dc.b	dDanceKick, $08, dDanceHiTom, dDanceMidTom, dDanceSnare, dDanceSnare, dDanceSnare

BGM_AVZ1_Loop02:
	dc.b	dDanceCrash, $18

BGM_AVZ1_Loop00:
	dc.b	dDanceSnare, $10, dDanceKick, $18, $08, dDanceSnare, $18, dDanceKick
	smpsLoop            $00, $03, BGM_AVZ1_Loop00
	dc.b	dDanceSnare, $10, dDanceKick, $18, $08, dDanceSnare, $10, $08

BGM_AVZ1_Loop01:
	dc.b	dDanceKick, $18, dDanceSnare, $10, dDanceKick, $18, $08, dDanceSnare, $18
	smpsLoop            $00, $03, BGM_AVZ1_Loop01
	dc.b	dDanceKick, dDanceSnare, $10, dDanceKick, $18, $08, dDanceSnare, dDanceHiTom, dDanceMidTom
	smpsLoop            $01, $05, BGM_AVZ1_Loop02
	dc.b	dDanceCrash, $18

BGM_AVZ1_Loop03:
	dc.b	dDanceSnare, $10, dDanceKick, $18, $08, dDanceSnare, $18, dDanceKick
	smpsLoop            $00, $03, BGM_AVZ1_Loop03
	dc.b	dDanceSnare, $10, dDanceKick, $18, $08, dDanceSnare, $10, $08

BGM_AVZ1_Loop04:
	dc.b	dDanceKick, $18, dDanceSnare, $10, dDanceKick, $18, $08, dDanceSnare, $18
	smpsLoop            $00, $02, BGM_AVZ1_Loop04
	dc.b	dDanceCrash, dDanceSnare, $10, dDanceKick, $08, dDanceCrash, $10, dDanceKick, $08, dDanceSnare, $18, dDanceCrash
	dc.b	dDanceSnare, $10, dDanceCrash, $18, dDanceKick, $08, dDanceSnare, dDanceHiTom, dDanceMidTom
	smpsJump            BGM_AVZ1_Loop02

BGM_AVZ1_Voices:
;	Voice $00
;	$20
;	$36, $35, $30, $31, 	$DF, $DF, $9F, $9F, 	$07, $06, $09, $06
;	$07, $06, $06, $08, 	$2F, $1F, $1F, $FF, 	$19, $37, $13, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $04
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $03
	smpsVcCoarseFreq    $01, $00, $05, $06
	smpsVcRateScale     $02, $02, $03, $03
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $06, $09, $06, $07
	smpsVcDecayRate2    $08, $06, $06, $07
	smpsVcDecayLevel    $0F, $01, $01, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $13, $37, $19

;	Voice $01
;	$03
;	$06, $32, $04, $02, 	$14, $0E, $12, $0E, 	$00, $10, $12, $0C
;	$00, $00, $00, $00, 	$0A, $5A, $3A, $1A, 	$26, $24, $28, $00
	smpsVcAlgorithm     $03
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $03, $00
	smpsVcCoarseFreq    $02, $04, $02, $06
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $0E, $12, $0E, $14
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0C, $12, $10, $00
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $01, $03, $05, $00
	smpsVcReleaseRate   $0A, $0A, $0A, $0A
	smpsVcTotalLevel    $00, $28, $24, $26

;	Voice $02
;	$02
;	$31, $26, $12, $02, 	$17, $17, $10, $1F, 	$05, $08, $02, $08
;	$00, $00, $00, $00, 	$9F, $0F, $0F, $1F, 	$2B, $26, $16, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $01, $02, $03
	smpsVcCoarseFreq    $02, $02, $06, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $10, $17, $17
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $02, $08, $05
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $01, $00, $00, $09
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $16, $26, $2B

;	Voice $03
;	$3A
;	$51, $08, $51, $02, 	$1E, $1E, $1E, $10, 	$1F, $1F, $1F, $0F
;	$00, $00, $00, $02, 	$0F, $0F, $0F, $1F, 	$18, $24, $22, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $05, $00, $05
	smpsVcCoarseFreq    $02, $01, $08, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $10, $1E, $1E, $1E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0F, $1F, $1F, $1F
	smpsVcDecayRate2    $02, $00, $00, $00
	smpsVcDecayLevel    $01, $00, $00, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $22, $24, $18

;	Voice $04
;	$34
;	$33, $01, $7E, $74, 	$5B, $9F, $5F, $1F, 	$08, $07, $07, $08
;	$00, $00, $00, $00, 	$F6, $F7, $E4, $F7, 	$23, $00, $29, $07
	smpsVcAlgorithm     $04
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $00, $03
	smpsVcCoarseFreq    $04, $0E, $01, $03
	smpsVcRateScale     $00, $01, $02, $01
	smpsVcAttackRate    $1F, $1F, $1F, $1B
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $07, $07, $08
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $0E, $0F, $0F
	smpsVcReleaseRate   $07, $04, $07, $06
	smpsVcTotalLevel    $07, $29, $00, $23

