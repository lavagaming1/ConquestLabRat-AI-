BGM_SCZ3_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_SCZ3_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_SCZ3_DAC
	smpsHeaderFM        BGM_SCZ3_FM1,	$00, $00
	smpsHeaderFM        BGM_SCZ3_FM2,	$00, $00
	smpsHeaderFM        BGM_SCZ3_FM3,	$00, $00
	smpsHeaderFM        BGM_SCZ3_FM4,	$00, $00
	smpsHeaderFM        BGM_SCZ3_FM5,	$00, $00
	smpsHeaderPSG       BGM_SCZ3_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_SCZ3_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_SCZ3_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_SCZ3_FM1:
	smpsSetvoice        $00
	smpsAlterVol        $0B
	smpsPan             panCenter, $00
	dc.b	nCs3, $0D, nRst, $07, nCs3, nCs3, nGs2, $06, nRst, $07, nCs3, $12
	dc.b	nRst, $03, nB2, $06, nCs3, $07, nGs2, nB2, nCs3, nE3

BGM_SCZ3_Jump05:
	dc.b	nB2, $0D, nRst, $07, nB2, nB2, nGs2, $06, nB2, $19, nRst, $03
	dc.b	nFs3, $07, nB3, $06, nE4, $07, nDs4, nB3, nFs3, nA2, $0D, nRst
	dc.b	$07, nA2, nA2, nE2, nRst, $06, nA2, $12, nRst, $03, nGs2, $07
	dc.b	nA2, $06, nE2, $07, nGs2, nA2, nCs3, nB2, $0D, nRst, $07, nB2
	dc.b	nB2, nGs2, nB2, $18, nRst, $03, nDs3, $07, nFs3, $06, nB3, $07
	dc.b	nFs3, nDs3, nB2, nCs3, $0D, nRst, $07, nCs3, nCs3, nGs2, nRst, $06
	dc.b	nCs3, $12, nRst, $03, nB2, $07, nCs3, nGs2, $06, nB2, $07, nCs3
	dc.b	nE3, nB2, $0D, nRst, $07, nB2, nB2, nGs2, nB2, $18, nRst, $03
	dc.b	nFs3, $07, nB3, nE4, $06, nDs4, $07, nB3, nFs3, nA2, $0E, nRst
	dc.b	$06, nA2, $07, nA2, nE2, nRst, nA2, $11, nRst, $03, nGs2, $07
	dc.b	nA2, nE2, $06, nGs2, $07, nA2, nCs3, nB2, $0E, nRst, $06, nB2
	dc.b	$07, nB2, nGs2, nB2, $18, nRst, $03, nDs3, $07, nFs3, nB3, nFs3
	dc.b	$06, nDs3, $07, nB2, nCs3, $0B, nRst, $09, nCs3, $07, nGs2, $0B
	dc.b	nRst, $0A, nB2, $07, nRst, $06, nCs3, $07, nRst, nCs3, nE3, nDs3
	dc.b	$06, nCs3, $07, nDs3, nB2, $0E, nRst, $07, nB2, $06, nDs3, $0E
	dc.b	nRst, $07, nDs3, nGs3, $0D, nRst, $07, nGs3, nB3, nDs4, $06, nB3
	dc.b	$07, nGs3, nA3, $0E, nRst, $07, nA3, $06, nE3, $0E, nRst, $07
	dc.b	nE3, nRst, $06, nCs3, $07, nRst, nA3, nB3, nCs4, nB3, $06, nA3
	dc.b	$07, nB3, $0E, nRst, $07, nB3, $06, nGs3, $0E, nDs3, $07, nGs3
	dc.b	nDs3, $0B, nRst, $02, nB2, $07, nGs2, nB2, nDs3, nGs3, $06, nB3
	dc.b	$07, nCs3, $0B, nRst, $0A, nCs3, $07, nGs2, $0A, nRst, nB2, $07
	dc.b	nRst, nCs3, $06, nRst, $07, nCs3, nE3, nDs3, nCs3, $06, nDs3, $07
	dc.b	nB2, $0E, nRst, $07, nB2, nDs3, $0D, nRst, $07, nDs3, nGs3, $0D
	dc.b	nRst, $07, nGs3, nB3, nDs4, nB3, nGs3, $06, nA3, $0E, nRst, $07
	dc.b	nA3, nE3, $0D, nRst, $07, nE3, nRst, nCs3, nRst, $06, nA3, $07
	dc.b	nB3, nCs4, nB3, nA3, $06, nB3, $0E, nRst, $07, nB3, nGs3, $0D
	dc.b	nDs3, $07, nGs3, nDs3, $0B, nRst, $03, nB2, $06, nGs2, $07, nB2
	dc.b	nDs3, nGs3, nB3, $06, nCs3, $0E, nRst, $07, nCs3, nCs3, nGs2, $06
	dc.b	nRst, $07, nCs3, $12, nRst, $03, nB2, $06, nCs3, $07, nGs2, nB2
	dc.b	nCs3, nE3
	smpsPan             panCenter, $00
	smpsJump            BGM_SCZ3_Jump05

; FM2 Data
BGM_SCZ3_FM2:
	smpsSetvoice        $01
	smpsAlterVol        $0F
	smpsPan             panCenter, $00
	dc.b	nCs3, $0A, nRst, $03, nCs3, $04, nRst, $03, nGs2, $04, nRst, $03
	dc.b	nB2, $04, nRst, $03, nCs3, $04, nRst, $09, nCs3, $30, nRst, $0E

BGM_SCZ3_Jump04:
	dc.b	nE3, $11, nRst, $03, nDs3, $12, nRst, $02, nB2, $3E, nRst, $07
	dc.b	nCs3, $0B, nRst, $02, nCs3, $04, nRst, $03, nGs2, $04, nRst, $03
	dc.b	nB2, $04, nRst, $03, nCs3, $04, nRst, $09, nCs3, $20, nRst, $02
	dc.b	nE3, $1C, nDs3, $66, nRst, $07, nCs3, $0B, nRst, $02, nCs3, $04
	dc.b	nRst, $03, nGs2, $04, nRst, $03, nB2, $04, nRst, $03, nCs3, $04
	dc.b	nRst, $09, nCs3, $30, nRst, $0E, nE3, $12, nRst, $02, nDs3, $12
	dc.b	nRst, $03, nB2, $3D, nRst, $07, nCs3, $0B, nRst, $03, nCs3, $04
	dc.b	nRst, $02, nGs2, $04, nRst, $03, nB2, $04, nRst, $03, nCs3, $04
	dc.b	nRst, $0A, nCs3, $1F, nRst, $03, nE3, $1B, nDs3, $66, nRst, $15
	smpsSetvoice        $03
	smpsAlterVol        $FB
	dc.b	nCs5, $06, nRst, $07, nG5, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nGs5, $15, nRst, $03
	smpsAlterNote       $00
	dc.b	nCs5, $11, nRst, $03, nGs5, $0B, nRst, $09, nCs5, $0E, nE5, $12
	dc.b	nRst, $03, nDs5, $11, nRst, $03, nB4, $30, nRst, $06, nB4, $0E
	dc.b	nA4, $19, nRst, $02, nB4, $1C, nCs5, $18, nRst, $03, nE5, $1B
	dc.b	nB4, $34, nRst, $03, nGs4, $34, nRst, $10, nCs5, $07, nRst
	smpsAlterNote       $0C
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nGs5, $15, nRst, $03
	smpsAlterNote       $00
	dc.b	nCs5, $11, nRst, $03, nGs5, $0B, nRst, $0A, nCs5, $0D, nE5, $12
	dc.b	nRst, $03, nDs5, $11, nRst, $03, nB4, $30, nRst, $07, nB4, $0D
	dc.b	nA4, $19, nRst, $03, nB4, $1B, nCs5, $18, nRst, $03, nE5, $1B
	dc.b	nDs5, $34, nRst, $03, nB4, $34, nRst, $02
	smpsSetvoice        $01
	smpsAlterVol        $05
	dc.b	nCs3, $0B, nRst, $03, nCs3, $04, nRst, $03, nGs2, $04, nRst, $03
	dc.b	nB2, $04, nRst, $03, nCs3, $04, nRst, $09, nCs3, $30, nRst, $0E
	smpsPan             panCenter, $00
	smpsJump            BGM_SCZ3_Jump04

; FM3 Data
BGM_SCZ3_FM3:
	smpsSetvoice        $01
	smpsAlterVol        $0F
	smpsPan             panLeft, $00
	dc.b	nGs2, $0A, nRst, $03, nGs2, $04, nRst, $03, nCs2, $04, nRst, $03
	dc.b	nFs2, $04, nRst, $03, nGs2, $04, nRst, $09, nGs2, $30, nRst, $0E

BGM_SCZ3_Jump03:
	dc.b	nCs3, $11, nRst, $03, nB2, $12, nRst, $02, nFs2, $3E, nRst, $07
	dc.b	nA2, $0B, nRst, $02, nA2, $04, nRst, $03, nE2, $04, nRst, $03
	dc.b	nGs2, $04, nRst, $03, nA2, $04, nRst, $09, nA2, $20, nRst, $02
	dc.b	nCs3, $1C, nB2, $66, nRst, $07, nGs2, $0B, nRst, $02, nGs2, $04
	dc.b	nRst, $03, nCs2, $04, nRst, $03, nFs2, $04, nRst, $03, nGs2, $04
	dc.b	nRst, $09, nGs2, $30, nRst, $0E, nCs3, $12, nRst, $02, nB2, $12
	dc.b	nRst, $03, nFs2, $3D, nRst, $07, nA2, $0B, nRst, $03, nA2, $04
	dc.b	nRst, $02, nE2, $04, nRst, $03, nGs2, $04, nRst, $03, nA2, $04
	dc.b	nRst, $0A, nA2, $1F, nRst, $03, nCs3, $1B, nB2, $66, nRst, $15
	smpsSetvoice        $03
	smpsAlterVol        $FB
	smpsPan             panRight, $00
	dc.b	nGs4, $06, nRst, $07, nCs5, $19, nRst, $03, nGs4, $11, nRst, $03
	dc.b	nCs5, $0B, nRst, $09, nGs4, $0E, nCs5, $12, nRst, $03, nB4, $11
	dc.b	nRst, $03, nFs4, $30, nRst, $06, nFs4, $0E, nE4, $19, nRst, $02
	dc.b	nGs4, $1C, nA4, $18, nRst, $03, nCs5, $1B, nFs4, $34, nRst, $03
	dc.b	nDs4, $34, nRst, $10, nGs4, $07, nRst, nCs5, $18, nRst, $03, nGs4
	dc.b	$11, nRst, $03, nCs5, $0B, nRst, $0A, nGs4, $0D, nCs5, $12, nRst
	dc.b	$03, nB4, $11, nRst, $03, nFs4, $30, nRst, $07, nFs4, $0D, nE4
	dc.b	$19, nRst, $03, nGs4, $1B, nA4, $18, nRst, $03, nCs5, $1B, nGs4
	dc.b	$34, nRst, $03, nFs4, $34, nRst, $02
	smpsSetvoice        $01
	smpsAlterVol        $05
	smpsPan             panLeft, $00
	dc.b	nGs2, $0B, nRst, $03, nGs2, $04, nRst, $03, nCs2, $04, nRst, $03
	dc.b	nFs2, $04, nRst, $03, nGs2, $04, nRst, $09, nGs2, $30, nRst, $0E
	smpsPan             panLeft, $00
	smpsJump            BGM_SCZ3_Jump03

; FM4 Data
BGM_SCZ3_FM4:
	smpsSetvoice        $02
	smpsAlterVol        $0E
	smpsPan             panLeft, $00
	dc.b	nCs4, $36, nGs4, $37

BGM_SCZ3_Jump02:
	dc.b	nFs4, $36, nDs4, $37, nA3, $36, nE4, $37, nB3, $36, nGs4, $1B
	dc.b	nB4, $1C, nCs4, $36, nGs4, $37, nFs4, $36, nDs4, $37, nA3, $36
	dc.b	nE4, $37, nB3, $36, nGs4, $1C, nB4, $1B, nGs3, $37, nE5, $14
	dc.b	nDs5, nCs5, $0E, nB4, nDs5, $0D, nB4, $0E, nFs4, $1B, nFs3, $29
	dc.b	nA3, nCs4, $37, nRst, $0D, nE5, $1B, nDs5, $1C, nRst, $1B, nA4
	dc.b	$07, nGs4, nB4, $06, nDs5, $07, nGs3, $37, nE5, $14, nDs5, $15
	dc.b	nCs5, $0D, nB4, $0E, nDs5, nB4, $0D, nFs4, $1B, nFs3, $29, nA3
	dc.b	nCs4, $37, nRst, $29, nFs4, $1B, nB4, $36, nCs4, $37, nGs4
	smpsPan             panLeft, $00
	smpsJump            BGM_SCZ3_Jump02

; FM5 Data
BGM_SCZ3_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $1B
	smpsSetvoice        $02
	smpsAlterVol        $0E
	smpsPan             panRight, $00
	dc.b	nE4, $36, nCs5, $1C

BGM_SCZ3_Jump01:
	dc.b	nB4, $36, nE5, $15, nDs5, $14, nB4, $0E, nRst, $1B, nCs4, $36
	dc.b	nGs4, $1C, nFs4, $36, nE5, $1B, nDs5, $1C, nRst, $1B, nE4, $37
	dc.b	nCs5, $1B, nB4, $36, nE5, $15, nDs5, $14, nB4, $0E, nRst, $1B
	dc.b	nCs4, $37, nGs4, $1B, nFs4, $36, nE5, $1C, nDs5, $1B, nRst, $0E
	dc.b	nCs5, $0D, nB4, $0E, nCs5, nGs3, $14, nCs4, nE4, $0E, nDs4, $29
	dc.b	nGs4, $1B, nB4, $0E, nFs4, $1B, nE5, $29, nDs5, nCs5, $1B, nGs4
	dc.b	$37, nGs5, $07, nFs5, $06, nE5, $07, nCs5, nRst, $29, nCs5, $0E
	dc.b	nB4, $0D, nCs5, $0E, nGs3, $14, nCs4, $15, nE4, $0D, nDs4, $29
	dc.b	nGs4, $1B, nB4, $0E, nFs4, $1B, nE5, $29, nDs5, nCs5, $1B, nDs4
	dc.b	$52, nDs5, $1B, nRst, $1C, nE4, $36, nCs5, $1C
	smpsPan             panRight, $00
	smpsJump            BGM_SCZ3_Jump01

; PSG1 Data
BGM_SCZ3_PSG1:
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nCs2, $0A, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $04, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $04, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $04, nRst, $03, nCs2, $04, nRst, $09, nCs2, $3B, nRst, $03

BGM_SCZ3_Jump08:
	dc.b	nE2, $11, nRst, $03
	smpsAlterNote       $00
	dc.b	nDs2, $12, nRst, $02
	smpsAlterNote       $01
	dc.b	nB1, $42, nRst, $03, nCs2, $0B, nRst, $02, nCs2, $04, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $04, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $04, nRst, $03, nCs2, $04, nRst, $09, nCs2, $20, nRst, $02
	dc.b	nE2, $1C
	smpsAlterNote       $00
	dc.b	nDs2, $6A, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $0B, nRst, $02
	smpsAlterNote       $01
	dc.b	nCs2, $04, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $04, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $04, nRst, $03, nCs2, $04, nRst, $09, nCs2, $3B, nRst, $03
	dc.b	nE2, $12, nRst, $02
	smpsAlterNote       $00
	dc.b	nDs2, $12, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $41, nRst, $03, nCs2, $0B, nRst, $03, nCs2, $04, nRst, $02
	smpsAlterNote       $00
	dc.b	nGs1, $04, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $04, nRst, $03, nCs2, $04, nRst, $0A, nCs2, $1F, nRst, $03
	dc.b	nE2, $1B
	smpsAlterNote       $00
	dc.b	nDs2, $6A, nRst, $11
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01, nRst, $07
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsAlterNote       $FF
	dc.b	nGs2, $01
	smpsAlterNote       $FE
	dc.b	nGs2, $02
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $FC
	dc.b	nG2, $02
	smpsAlterNote       $03
	dc.b	nGs2, $01
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	nGs2, $03
	smpsAlterNote       $FF
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $FC
	dc.b	nG2, nRst, $03
	smpsAlterNote       $00
	dc.b	nCs2, $01
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $00
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	nGs2, $03
	smpsAlterNote       $FF
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $FC
	dc.b	nG2, nRst, $09
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, $04
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $FB
	dc.b	nDs2, $01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, $02, nRst, $03, nDs2, $01
	smpsAlterNote       $FE
	dc.b	nDs2, $02
	smpsAlterNote       $FD
	dc.b	nDs2, $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nD2, $02
	smpsAlterNote       $04
	dc.b	nDs2, $01
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2, $02, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, nRst, $06
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1, $02
	smpsAlterNote       $FD
	dc.b	nA1, $01
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1, $02
	smpsAlterNote       $05
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1, $02
	smpsAlterNote       $FD
	dc.b	nA1, $01
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $03
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, $04
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FB
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, $04
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $FB
	dc.b	nDs2, $02
	smpsAlterNote       $05
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $04
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $03
	smpsAlterNote       $04
	dc.b	nB1, $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $05
	dc.b	nGs1, $01
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1, nRst, $10
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2, nRst, $07, nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	nGs2, $02
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $FC
	dc.b	nG2, $02
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	nGs2, $03
	smpsAlterNote       $FF
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsAlterNote       $FE
	dc.b	nGs2, $03
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $01
	dc.b	nGs2, $01
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2
	smpsAlterNote       $FC
	dc.b	nG2, nRst, $0A
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, $04
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $FB
	dc.b	nDs2, $01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, nRst, $03
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2, $02
	smpsAlterNote       $FF
	dc.b	nDs2, $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nD2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $04
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $03
	smpsAlterNote       $04
	dc.b	nB1, $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03, nRst, $07
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1, $02
	smpsAlterNote       $FD
	dc.b	nA1, $01
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1, $02
	smpsAlterNote       $06
	dc.b	nA1, $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, $04
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $FB
	dc.b	nDs2, $01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $FF
	dc.b	nE2, $03
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $FB
	dc.b	nDs2
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2, $02
	smpsAlterNote       $FD
	dc.b	nDs2, $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nD2, $02
	smpsAlterNote       $04
	dc.b	nDs2, $01
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2, $02
	smpsAlterNote       $FD
	dc.b	nDs2, $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $01
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nD2, $02
	smpsAlterNote       $04
	dc.b	nDs2, $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $FE
	dc.b	nDs2, $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterNote       $01
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2
	smpsAlterNote       $FB
	dc.b	nD2, $02
	smpsAlterNote       $04
	dc.b	nDs2, $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $01
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FD
	dc.b	nDs2, $02
	smpsAlterNote       $FE
	dc.b	nDs2, $01
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $01
	dc.b	nDs2
	smpsAlterNote       $02
	dc.b	nDs2, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, $03
	smpsAlterNote       $FF
	dc.b	nB1, $01
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $04
	dc.b	nB1
	smpsAlterNote       $02
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1, nRst, $02
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1, nRst, $03
	smpsAlterNote       $00
	dc.b	nCs2, $01
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02, nRst, $09
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $02
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $04
	dc.b	nCs2, $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $04
	smpsAlterNote       $04
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2, nRst, $03
	smpsJump            BGM_SCZ3_Jump08

; PSG2 Data
BGM_SCZ3_PSG2:
	smpsPSGAlterVol     $07
	dc.b	nGs1, $0A, nRst, $03, nGs1, $04, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs1, $04, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs1, $04, nRst, $03, nGs1, $04, nRst, $09, nGs1, $3B, nRst, $03

BGM_SCZ3_Jump07:
	smpsAlterNote       $01
	dc.b	nCs2, $11, nRst, $03, nB1, $12, nRst, $02
	smpsAlterNote       $00
	dc.b	nFs1, $42, nRst, $03, nA1, $0B, nRst, $02, nA1, $04, nRst, $03
	dc.b	nE1, $04, nRst, $03, nGs1, $04, nRst, $03, nA1, $04, nRst, $09
	dc.b	nA1, $20, nRst, $02
	smpsAlterNote       $01
	dc.b	nCs2, $1C, nB1, $6A, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $0B, nRst, $02
	smpsAlterNote       $00
	dc.b	nGs1, $04, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs1, $04, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs1, $04, nRst, $03, nGs1, $04, nRst, $09, nGs1, $3B, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $12, nRst, $02, nB1, $12, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs1, $41, nRst, $03, nA1, $0B, nRst, $03, nA1, $04, nRst, $02
	dc.b	nE1, $04, nRst, $03, nGs1, $04, nRst, $03, nA1, $04, nRst, $0A
	dc.b	nA1, $1F, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $1B, nB1, $6A, nRst, $11
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01, nRst, $07
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $04
	dc.b	nCs2, $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $FF
	dc.b	nGs1, $01
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, nRst, $09
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $02
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $00
	dc.b	nB1, $01
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $06
	dc.b	nB1, $01
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, nRst, $03
	smpsAlterNote       $FF
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $06
	dc.b	nFs1, $01
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1, $02
	smpsAlterNote       $FD
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $03
	dc.b	nFs1
	smpsAlterNote       $06
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $07
	dc.b	nFs1, $01
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $03
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $07
	dc.b	nFs1, $01
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1, $02
	smpsAlterNote       $FC
	dc.b	nE1, $01
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1, $02
	smpsAlterNote       $07
	dc.b	nE1, $01
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1, $03
	smpsAlterNote       $FD
	dc.b	nE1, $01
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $03
	smpsAlterNote       $05
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1, $03
	smpsAlterNote       $FE
	dc.b	nA1, $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1, $02
	smpsAlterNote       $FD
	dc.b	nA1, $01
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1, $02
	smpsAlterNote       $05
	dc.b	nA1, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1, $02
	smpsAlterNote       $FC
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $06
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $06
	dc.b	nFs1, $01
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1, $02
	smpsAlterNote       $FC
	dc.b	nFs1, $01
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $03
	dc.b	nFs1
	smpsAlterNote       $06
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $06
	dc.b	nFs1, $01
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $04
	dc.b	nFs1, nRst, $03
	smpsAlterNote       $00
	dc.b	nDs1, $01
	smpsAlterNote       $FE
	dc.b	nDs1
	smpsAlterNote       $FC
	dc.b	nDs1
	smpsAlterNote       $FB
	dc.b	nDs1
	smpsAlterNote       $FC
	dc.b	nDs1
	smpsAlterNote       $FD
	dc.b	nDs1
	smpsAlterNote       $FF
	dc.b	nDs1
	smpsAlterNote       $04
	dc.b	nDs1
	smpsAlterNote       $07
	dc.b	nDs1
	smpsAlterNote       $09
	dc.b	nDs1
	smpsAlterNote       $0A
	dc.b	nDs1, $02
	smpsAlterNote       $07
	dc.b	nDs1, $01
	smpsAlterNote       $04
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nDs1
	smpsAlterNote       $FE
	dc.b	nDs1
	smpsAlterNote       $FC
	dc.b	nDs1
	smpsAlterNote       $FB
	dc.b	nDs1
	smpsAlterNote       $FC
	dc.b	nDs1
	smpsAlterNote       $FD
	dc.b	nDs1
	smpsAlterNote       $FF
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nDs1
	smpsAlterNote       $06
	dc.b	nDs1
	smpsAlterNote       $09
	dc.b	nDs1
	smpsAlterNote       $0A
	dc.b	nDs1, $02
	smpsAlterNote       $09
	dc.b	nDs1, $01
	smpsAlterNote       $05
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nDs1
	smpsAlterNote       $FF
	dc.b	nDs1
	smpsAlterNote       $FD
	dc.b	nDs1
	smpsAlterNote       $FB
	dc.b	nDs1, $02
	smpsAlterNote       $FC
	dc.b	nDs1, $01
	smpsAlterNote       $FE
	dc.b	nDs1
	smpsAlterNote       $01
	dc.b	nDs1
	smpsAlterNote       $04
	dc.b	nDs1
	smpsAlterNote       $08
	dc.b	nDs1
	smpsAlterNote       $0A
	dc.b	nDs1, $02
	smpsAlterNote       $09
	dc.b	nDs1, $01
	smpsAlterNote       $07
	dc.b	nDs1
	smpsAlterNote       $02
	dc.b	nDs1
	smpsAlterNote       $FF
	dc.b	nDs1
	smpsAlterNote       $FD
	dc.b	nDs1
	smpsAlterNote       $FC
	dc.b	nDs1
	smpsAlterNote       $FB
	dc.b	nDs1
	smpsAlterNote       $FC
	dc.b	nDs1
	smpsAlterNote       $FE
	dc.b	nDs1
	smpsAlterNote       $00
	dc.b	nDs1
	smpsAlterNote       $03
	dc.b	nDs1
	smpsAlterNote       $07
	dc.b	nDs1, nRst, $10
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1, nRst, $07
	smpsAlterNote       $00
	dc.b	nCs2, $01
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $05
	dc.b	nGs1, $01
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1, nRst, $03
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, nRst, $0A
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $04
	dc.b	nCs2, $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, nRst, $03
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FD
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1
	smpsAlterNote       $FF
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nB1
	smpsAlterNote       $06
	dc.b	nB1
	smpsAlterNote       $FA
	dc.b	nAs1, $02
	smpsAlterNote       $05
	dc.b	nB1, $01
	smpsAlterNote       $03
	dc.b	nB1
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB1
	smpsAlterNote       $FE
	dc.b	nB1, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1, $02
	smpsAlterNote       $FC
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $06
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $06
	dc.b	nFs1, $01
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1, $02
	smpsAlterNote       $FC
	dc.b	nFs1, $01
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $03
	dc.b	nFs1
	smpsAlterNote       $06
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $06
	dc.b	nFs1, $01
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1, nRst, $07
	smpsAlterNote       $FF
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $05
	dc.b	nFs1, $01
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $FC
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1, $02
	smpsAlterNote       $FC
	dc.b	nE1, $01
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1, $02
	smpsAlterNote       $08
	dc.b	nE1, $01
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FB
	dc.b	nE1, $03
	smpsAlterNote       $FD
	dc.b	nE1, $01
	smpsAlterNote       $FF
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nE1
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $05
	dc.b	nGs1, $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1, $02
	smpsAlterNote       $FE
	dc.b	nA1, $01
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1, $02
	smpsAlterNote       $05
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FC
	dc.b	nA1, $02
	smpsAlterNote       $FD
	dc.b	nA1, $01
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1, $02
	smpsAlterNote       $06
	dc.b	nA1, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $02
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $02
	smpsAlterNote       $05
	dc.b	nCs2, $01
	smpsAlterNote       $04
	dc.b	nCs2
	smpsAlterNote       $02
	dc.b	nCs2
	smpsAlterNote       $00
	dc.b	nCs2
	smpsAlterNote       $FF
	dc.b	nCs2
	smpsAlterNote       $FE
	dc.b	nCs2, $03
	smpsAlterNote       $FF
	dc.b	nCs2, $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsAlterNote       $03
	dc.b	nCs2
	smpsAlterNote       $05
	dc.b	nCs2
	smpsAlterNote       $06
	dc.b	nCs2, $03
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $05
	dc.b	nGs1, $01
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1, nRst, $03
	smpsAlterNote       $FF
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $01
	dc.b	nFs1
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $06
	dc.b	nFs1, $01
	smpsAlterNote       $04
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1, $02
	smpsAlterNote       $FD
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $03
	dc.b	nFs1
	smpsAlterNote       $06
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1, $02
	smpsAlterNote       $07
	dc.b	nFs1, $01
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $03
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $08
	dc.b	nFs1
	smpsAlterNote       $07
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $00
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FD
	dc.b	nFs1
	smpsAlterNote       $FF
	dc.b	nFs1
	smpsAlterNote       $02
	dc.b	nFs1
	smpsAlterNote       $05
	dc.b	nFs1, nRst, $02
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, nRst, $03
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, nRst, $03
	smpsAlterNote       $00
	dc.b	nCs1, $01
	smpsAlterNote       $FD
	dc.b	nCs1
	smpsAlterNote       $FB
	dc.b	nCs1
	smpsAlterNote       $FA
	dc.b	nCs1, nRst, $03
	smpsAlterNote       $FF
	dc.b	nFs1, $01
	smpsAlterNote       $FE
	dc.b	nFs1
	smpsAlterNote       $FC
	dc.b	nFs1
	smpsAlterNote       $FB
	dc.b	nFs1, nRst, $03
	smpsAlterNote       $FF
	dc.b	nGs1, $01
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02, nRst, $09
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FE
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $03
	smpsAlterNote       $04
	dc.b	nGs1, $01
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $03
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $05
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $02
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1
	smpsAlterNote       $FD
	dc.b	nGs1
	smpsAlterNote       $FC
	dc.b	nGs1, $02
	smpsAlterNote       $FD
	dc.b	nGs1, $01
	smpsAlterNote       $FF
	dc.b	nGs1
	smpsAlterNote       $01
	dc.b	nGs1
	smpsAlterNote       $03
	dc.b	nGs1
	smpsAlterNote       $06
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nGs1, $02
	smpsAlterNote       $06
	dc.b	nGs1, $01
	smpsAlterNote       $04
	dc.b	nGs1
	smpsAlterNote       $00
	dc.b	nGs1
	smpsAlterNote       $FE
	dc.b	nGs1, nRst, $03
	smpsJump            BGM_SCZ3_Jump07

; PSG3 Data
BGM_SCZ3_PSG3:
	smpsPSGAlterVol     $03
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04

BGM_SCZ3_Jump06:
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $19
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $12
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $07
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0B
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsJump            BGM_SCZ3_Jump06

; DAC Data
BGM_SCZ3_DAC:
	dc.b	dDanceCrash, $14, dDanceKick, dDanceKick, $1C, dDanceKick, $06, dDanceKick, $07, dDanceSnare, dDanceKick, $15

BGM_SCZ3_Jump00:
	dc.b	dDanceKick, $14, dDanceKick, dDanceKick, $1C, dDanceKick, $07, dDanceKick, $06, dDanceSnare, $07, dDanceKick
	dc.b	$15, dDanceKick, $14, dDanceKick, $15, dDanceKick, $1B, dDanceKick, $07, dDanceKick, $06, dDanceSnare
	dc.b	$07, dDanceKick, $15, dDanceKick, $14, dDanceKick, $15, dDanceKick, $0D, dDanceSnare, $07, dDanceKick
	dc.b	$0E, dDanceKick, $06, dDanceSnare, $0E, dDanceSnare, $07, dDanceSnare, dDanceCrash, $14, dDanceKick, $15
	dc.b	dDanceKick, $1B, dDanceKick, $07, dDanceKick, dDanceSnare, $06, dDanceKick, $15, dDanceKick, $14, dDanceKick
	dc.b	$15, dDanceKick, $1B, dDanceKick, $07, dDanceKick, dDanceSnare, $06, dDanceKick, $15, dDanceKick, $14
	dc.b	dDanceKick, $15, dDanceKick, $1B, dDanceKick, $07, dDanceKick, dDanceSnare, $06, dDanceKick, $15, dDanceKick
	dc.b	$14, dDanceKick, $15, dDanceKick, $0D, dDanceSnare, $07, dDanceKick, $0E, dDanceKick, $07, dDanceSnare
	dc.b	dDanceSnare, $06, dDanceSnare, $0E, dDanceCrash, $1B, dDanceSnare, $15, dDanceSnare, $07, dDanceKick, $0D
	dc.b	dDanceKick, $0E, dDanceSnare, $0D, dDanceKick, $07, dDanceSnare, dDanceKick, $1B, dDanceSnare, $15, dDanceSnare
	dc.b	$07, dDanceKick, $0D, dDanceKick, $0E, dDanceSnare, $0D, dDanceKick, $07, dDanceSnare, dDanceKick, $1B
	dc.b	dDanceSnare, $15, dDanceSnare, $07, dDanceKick, $0D, dDanceKick, $0E, dDanceSnare, dDanceKick, $06, dDanceSnare
	dc.b	$07, dDanceKick, $1B, dDanceSnare, $15, dDanceSnare, $07, dDanceKick, dDanceSnare, $0D, dDanceKick, $07
	dc.b	dDanceSnare, $0E, dDanceKick, $06, dDanceSnare, $07, dDanceCrash, $1C, dDanceSnare, $14, dDanceSnare, $07
	dc.b	dDanceKick, $0D, dDanceKick, $0E, dDanceSnare, dDanceKick, $06, dDanceSnare, $07, dDanceKick, $1C, dDanceSnare
	dc.b	$14, dDanceSnare, $07, dDanceKick, $0D, dDanceKick, $0E, dDanceSnare, dDanceKick, $07, dDanceSnare, $06
	dc.b	dDanceKick, $1C, dDanceSnare, $14, dDanceSnare, $07, dDanceKick, $0E, dDanceKick, $0D, dDanceSnare, $0E
	dc.b	dDanceKick, $07, dDanceSnare, $06, dDanceKick, $1C, dDanceSnare, $14, dDanceSnare, $07, dDanceKick, dDanceSnare
	dc.b	$0D, dDanceKick, $07, dDanceSnare, $0E, dDanceKick, $07, dDanceSnare, $06, dDanceCrash, $15, dDanceKick
	dc.b	$14, dDanceKick, $1C, dDanceKick, $06, dDanceKick, $07, dDanceSnare, dDanceKick, $15
	smpsJump            BGM_SCZ3_Jump00

BGM_SCZ3_Voices:
;	Voice $00
;	$20
;	$76, $75, $70, $71, 	$DF, $DF, $9F, $9F, 	$07, $06, $09, $06
;	$07, $06, $06, $08, 	$20, $10, $10, $F8, 	$19, $37, $13, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $04
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $07, $07
	smpsVcCoarseFreq    $01, $00, $05, $06
	smpsVcRateScale     $02, $02, $03, $03
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $06, $09, $06, $07
	smpsVcDecayRate2    $08, $06, $06, $07
	smpsVcDecayLevel    $0F, $01, $01, $02
	smpsVcReleaseRate   $08, $00, $00, $00
	smpsVcTotalLevel    $00, $13, $37, $19

;	Voice $01
;	$2C
;	$74, $74, $34, $34, 	$1F, $12, $1F, $1F, 	$00, $00, $00, $00
;	$00, $01, $00, $01, 	$00, $39, $00, $38, 	$16, $00, $17, $01
	smpsVcAlgorithm     $04
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $04, $04, $04, $04
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $12, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $00, $00
	smpsVcDecayRate2    $01, $00, $01, $00
	smpsVcDecayLevel    $03, $00, $03, $00
	smpsVcReleaseRate   $08, $00, $09, $00
	smpsVcTotalLevel    $01, $17, $00, $16

;	Voice $02
;	$39
;	$3D, $32, $31, $31, 	$9F, $1F, $1F, $5F, 	$09, $09, $09, $04
;	$08, $07, $07, $07, 	$50, $21, $24, $26, 	$1D, $24, $26, $00
	smpsVcAlgorithm     $01
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $03
	smpsVcCoarseFreq    $01, $01, $02, $0D
	smpsVcRateScale     $01, $00, $00, $02
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $04, $09, $09, $09
	smpsVcDecayRate2    $07, $07, $07, $08
	smpsVcDecayLevel    $02, $02, $02, $05
	smpsVcReleaseRate   $06, $04, $01, $00
	smpsVcTotalLevel    $00, $26, $24, $1D

;	Voice $03
;	$3A
;	$01, $07, $01, $01, 	$8E, $8E, $8D, $53, 	$0E, $0E, $0E, $03
;	$00, $00, $00, $00, 	$1F, $FF, $1F, $0F, 	$18, $28, $27, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $0D, $0E, $0E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $0E
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $27, $28, $18

