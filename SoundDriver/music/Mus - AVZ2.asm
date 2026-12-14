; -----------------------------------------------------------------------------
; Arid Valley Zone (Act 2)
; - Composed by Chron D
; - Programmed by DaxKatter
; -----------------------------------------------------------------------------

BGM_AVZ2_Header:
	smpsHeaderStartSong	1
	smpsHeaderVoice		BGM_AVZ2_Voices
	smpsHeaderChan		$06, $03
	smpsHeaderTempo		$02, $0C

	smpsHeaderDAC		BGM_AVZ2_DAC
	smpsHeaderFM		BGM_AVZ2_FM1,	$00, $0C
	smpsHeaderFM		BGM_AVZ2_FM2,	$00, $12
	smpsHeaderFM		BGM_AVZ2_FM3,	$00, $12
	smpsHeaderFM		BGM_AVZ2_FM4,	$00, $0E
	smpsHeaderFM		BGM_AVZ2_FM5,	$00, $11
	smpsHeaderPSG		BGM_AVZ2_PSG1,	$E8, $05, $00, secTone_03
	smpsHeaderPSG		BGM_AVZ2_PSG2,	$F4, $03, $00, secTone_02
	smpsHeaderPSG		BGM_AVZ2_PSG3,	$00, $00, $00, fTone_01

BGM_AVZ2_FM1:
	smpsSetvoice	$01
	smpsModSet	$02, $01, $1C, $80
	smpsModOff

BGM_AVZ2_FM1_Jump:
	smpsCall	BGM_AVZ2_Call07
	smpsLoop	$00, $04, BGM_AVZ2_FM1_Jump

BGM_AVZ2_FM1_Loop00:
	dc.b	nD2, $06, nRst, $02, nD2, $04, nRst, $08
	smpsModOn
	dc.b	nC2, $03
	smpsModOff
	dc.b	smpsNoAttack, nD2, $05, nRst, $04, nD2, $02, nRst, nD3, $04, nRst, nD2
	dc.b	nC2, $06, nRst, $02, nC2, $04, nRst, $08
	smpsModOn
	dc.b	nG2, $03
	smpsModOff
	dc.b	smpsNoAttack, nGs2, $05, nRst, $04, nGs3, $02, nRst, nF3, $06, nRst, $02, nD2, $04
	smpsCall	BGM_AVZ2_Call08
	smpsCall	BGM_AVZ2_Call09
	smpsLoop	$00, $02, BGM_AVZ2_FM1_Loop00
	smpsCall	BGM_AVZ2_Call07
	smpsCall	BGM_AVZ2_Call07

BGM_AVZ2_FM1_Loop01:
	smpsCall	BGM_AVZ2_Call08
	dc.b	nD1, $06, nRst, $02, nD1, $04, nRst, $08
	smpsModOn
	dc.b	nF1, $03
	smpsModOff
	dc.b	smpsNoAttack, nG1, $05, nRst, $04, nGs1, $02, nRst, nF1, $06, nRst, $02, nC1, $04
	smpsCall	BGM_AVZ2_Call08
	smpsModOn
	dc.b	nF1, $03
	smpsModOff
	dc.b	smpsNoAttack, nG1, $03, nRst, $02, nG1, $04, nRst, $08
	smpsModOn
	dc.b	nE2, $03
	smpsModOff
	dc.b	smpsNoAttack, nF2, $05, nRst, $04, nGs2, $02, nRst, nF2, $06, nRst, $02, nD2, $04
	smpsLoop	$00, $04, BGM_AVZ2_FM1_Loop01
	smpsJump	BGM_AVZ2_FM1_Jump

BGM_AVZ2_Call07:
	smpsCall	BGM_AVZ2_Call08
	dc.b	nE1, $06, nRst, $02, nE1, $04, nRst, $08
	smpsModOn
	dc.b	nG1, $03
	smpsModOff
	dc.b	smpsNoAttack, nGs1, $05, nRst, $04, nGs2, $02, nRst, nF2, $06, nRst, $02, nD1, $04
	smpsCall	BGM_AVZ2_Call08
	smpsCall	BGM_AVZ2_Call09
	smpsReturn

BGM_AVZ2_Call08:
	dc.b	nE1, $06, nRst, $02, nE1, $04, nRst, $08
	smpsModOn
	dc.b	nE1, $03
	smpsModOff
	dc.b	smpsNoAttack, nF1, $05, nRst, $04, nF1, $02, nRst, nF2, $04, nRst, nF1
	smpsReturn

BGM_AVZ2_Call09:
	dc.b	nE1, $06, nRst, $02, nE1, $04, nRst, $08
	smpsModOn
	dc.b	nG1, $03
	smpsModOff
	dc.b	smpsNoAttack, nGs1, $01, nGs2, $04, nE2, nC2, nD2, nC2, nF1
	smpsReturn

BGM_AVZ2_FM2:
	smpsSetvoice	$02
	smpsPan		panLeft, $00

BGM_AVZ2_FM2_Loop00:
	dc.b	nE1, $0C, nE2, $08, nE3, $02, nRst, nC2, $0C, nF1, nE1, nE2, $08, nG2
	dc.b	$02, nRst, nGs2, $08
	smpsModSet	$02, $01, $1C, $80
	dc.b	nG2, $02
	smpsModSet	$02, $01, $C8, $80
	dc.b	smpsNoAttack, nGs2
	smpsModOff
	dc.b	smpsNoAttack, nF2, $0C, nE1, $06, nRst, $02, nE1, $04, nRst, $08
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nE2, $03
	smpsModOff
	dc.b	smpsNoAttack, nF2, $05, nRst, $04, nF2, nRst, $08, nF2, $04, nE1, $06
	dc.b	nRst, $02, nE1, $04, nRst, $08
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nG2, $03
	smpsModOff
	dc.b	smpsNoAttack, nGs2, $05, nRst, $04, nGs2, nRst, $08, nF2, $04
	smpsLoop	$00, $02, BGM_AVZ2_FM2_Loop00
	smpsAlterVol	$FE
	smpsPan		panCentre, $00
	smpsCall	BGM_AVZ2_Call0A
	smpsCall	BGM_AVZ2_Call0B
	smpsModOff
	smpsAlterVol	$FF
	smpsCall	BGM_AVZ2_Call0E
	smpsAlterVol	$01
	smpsCall	BGM_AVZ2_Call10
	dc.b	smpsNoAttack, nE5, $2C
	smpsModOff
	smpsCall	BGM_AVZ2_Call0A
	smpsCall	BGM_AVZ2_Call0B
	dc.b	smpsNoAttack, $0C

BGM_AVZ2_FM2_Loop01:
	smpsAlterVol	$01
	dc.b	smpsNoAttack, $02
	smpsLoop	$00, $28, BGM_AVZ2_FM2_Loop01
	dc.b	smpsNoAttack, $04, nRst, $30
	smpsAlterVol	$D8
	smpsCall	BGM_AVZ2_Call0D

BGM_AVZ2_FM2_Loop02:
	smpsCall	BGM_AVZ2_Call0C
	dc.b	nD3, $04, nGs3, $02, nRst, nB3, $04, nD4, nRst, nD4, $02, nRst, nG4, $04, nRst
	smpsModSet	$07, $01, $1C, $80
	smpsModOn
	dc.b	nF4
	smpsModSet	$02, $01, $1C, $80
	dc.b	smpsNoAttack, nE4, $02
	smpsModOff
	dc.b	smpsNoAttack, nF4
	smpsModSet	$01, $01, $08, $04
	smpsModOn
	dc.b	nE4, $04
	smpsModOff
	dc.b	nC4
	smpsCall	BGM_AVZ2_Call0C
	dc.b	nG3, $04, nC4, $02, nRst, nE4, $04, nG4, nRst, nF4, $02, nRst, nB4, $04, nRst
	dc.b	nC5
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	smpsNoAttack, nB4, $02
	smpsModOff
	dc.b	smpsNoAttack, nC5
	smpsModSet	$01, $01, $08, $04
	smpsModOn
	dc.b	nB4, $04
	smpsModOff
	dc.b	nG4
	smpsLoop	$00, $02, BGM_AVZ2_FM2_Loop02
	dc.b	nRst, $60, $60
	smpsAlterVol	$FF
	smpsCall	BGM_AVZ2_Call0E
	smpsAlterVol	$03
	smpsJump	BGM_AVZ2_FM2

BGM_AVZ2_Call0A:
	smpsSetvoice	$03
	smpsCall	BGM_AVZ2_Call0C
	dc.b	nE3, $04, nGs3, $02, nRst, nB3, $04, nE4, nRst, nD4, $02, nRst, nC4, $04, nRst
	smpsModSet	$07, $01, $1C, $80
	smpsModOn
	dc.b	nE4
	smpsModSet	$02, $01, $1C, $80
	dc.b	smpsNoAttack, nF4, $02
	smpsModOff
	dc.b	smpsNoAttack, nG4
	smpsModSet	$01, $01, $08, $04
	smpsModOn
	dc.b	nF4, $08
	smpsModOff
	smpsReturn

BGM_AVZ2_Call0B:
	smpsCall	BGM_AVZ2_Call0C
	smpsCall	BGM_AVZ2_Call0D
	smpsReturn

BGM_AVZ2_Call0C:
	dc.b	nE3, $08, nB3, $02, nRst, nE4, $04, nRst, nC4, $02, nRst, nA3, $04, nRst
	dc.b	nB3, $02, nRst
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nB3, $02
	smpsModOff
	dc.b	smpsNoAttack, nC4
	smpsModSet	$01, $01, $08, $04
	smpsModOn
	dc.b	nB3, $08
	smpsModOff
	smpsReturn

BGM_AVZ2_Call0D:
	dc.b	nE3, $04, nGs3, $02, nRst, nB3, $04, nE4, nD4, nA4, nGs4, nRst, nE4
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nE4, $02
	smpsModSet	$02, $01, $E4, $80
	dc.b	smpsNoAttack, nF4, $02
	smpsModSet	$01, $01, $08, $04
	dc.b	smpsNoAttack, nE4, $08
	smpsReturn

BGM_AVZ2_Call0E:
	smpsCall	BGM_AVZ2_Call0F
	dc.b	smpsNoAttack, nE4, $28, nD4, $04
	smpsReturn

BGM_AVZ2_Call0F:
	smpsSetvoice	$04
	dc.b	nA3, $18, nGs3, $0C, nF3
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nE3, $02
	smpsModSet	$01, $01, $EC, $80
	dc.b	smpsNoAttack, nF3, $02
	smpsModOff
	dc.b	smpsNoAttack, nE3, $2C, nA3, $24, nF4, $0C
	smpsModSet	$02, $01, $14, $80
	smpsModOn
	dc.b	nE4, $02
	smpsModSet	$01, $01, $EC, $80
	dc.b	smpsNoAttack, nF4, $02
	smpsModOff
	smpsReturn

BGM_AVZ2_Call10:
	smpsSetvoice	$05
	dc.b	nD5, $30, nC5, $0C, nB4, nGs4, nF4
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nD4, $03
	smpsModSet	$09, $01, $08, $04
	dc.b	smpsNoAttack, nE4, $5D
	smpsModOff
	dc.b	nD5, $0C, nC5, nD5, nD6, nC6, nA5, nGs5, nF5
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nD5, $03
	smpsModSet	$09, $01, $08, $04
	dc.b	smpsNoAttack, nE5, $29
	smpsModOff
	dc.b	nD5, $04
	smpsModSet	$06, $01, $1C, $80
	smpsModOn
	dc.b	nD5, $04
	smpsModSet	$09, $01, $08, $04
	smpsReturn

BGM_AVZ2_FM3:
	smpsSetvoice	$02
	smpsAlterNote	$01
	smpsCall	BGM_AVZ2_Call11
	smpsCall	BGM_AVZ2_Call12
	smpsCall	BGM_AVZ2_Call11
	smpsCall	BGM_AVZ2_Call13
	smpsAlterVol	$08
	smpsCall	BGM_AVZ2_Call14
	dc.b	nRst, $08
	smpsAlterVol	$06
	smpsAlterNote	$06
	smpsPan		panLeft, $00
	smpsModOff
	smpsCall	BGM_AVZ2_Call10
	dc.b	smpsNoAttack, nE5, $24
	smpsAlterVol	$02
	smpsPan		panCentre, $00
	smpsCall	BGM_AVZ2_Call14
	smpsAlterVol	$06
	smpsSetvoice	$04

BGM_AVZ2_FM3_Loop00:
	smpsModSet	$0D, $01, $08, $04
	smpsModOn
	dc.b	nG5, $18, nGs5
	smpsModOff
	dc.b	nE5, $0C, nF5
	smpsModSet	$02, $01, $1C, $80
	smpsModOn
	dc.b	nD5, $03
	smpsModOff
	dc.b	smpsNoAttack, nE5, $09, nC5, $0C
	smpsModOn
	dc.b	nA4, $03
	smpsModOff
	dc.b	smpsNoAttack, nB4, $29, nA4, $04
	smpsModOn
	dc.b	nA4, $03
	smpsModOff
	dc.b	smpsNoAttack, nB4, $15, nF4, $0C, nD4, $02

BGM_AVZ2_FM3_Loop01:
	smpsCall	BGM_AVZ2_Call15
	smpsLoop	$00, $05, BGM_AVZ2_FM3_Loop01
	smpsAlterVol	$FB
	smpsLoop	$01, $03, BGM_AVZ2_FM3_Loop00
	smpsAlterVol	$05
	smpsCall	BGM_AVZ2_Call15
	smpsCall	BGM_AVZ2_Call15
	smpsCall	BGM_AVZ2_Call15
	smpsAlterVol	$F8
	smpsPan		panRight, $00
	smpsCall	BGM_AVZ2_Call0F
	dc.b	smpsNoAttack, nE4, $26
	smpsAlterVol	$FA
	smpsPan		panCentre, $00
	smpsJump	BGM_AVZ2_FM3

BGM_AVZ2_Call14:
	smpsSetvoice	$02
	smpsCall	BGM_AVZ2_Call11
	smpsCall	BGM_AVZ2_Call12
	smpsAlterVol	$F8
	smpsCall	BGM_AVZ2_Call11
	smpsCall	BGM_AVZ2_Call13
	smpsReturn

BGM_AVZ2_Call11:
	smpsModSet	$1C, $01, $08, $04
	dc.b	nB4, $02, nC5, nB4, $18, nA4, $04, nGs4, nF4, $08, nGs4, $04, nE4, $08
	dc.b	nF4, $04, nD4, $08, nE4, $04, nC4, nD4, nE4
	smpsReturn

BGM_AVZ2_Call12:
	dc.b	nD4, $08, nF4, $04, nE4, $02, nF4, nE4, $5C
	smpsReturn

BGM_AVZ2_Call13:
	dc.b	nGs4, $08, nA4, $04, nB4, $02, nC5, nB4, $5C
	smpsReturn

BGM_AVZ2_Call15:
	smpsAlterVol	$01
	dc.b	smpsNoAttack, $02
	smpsReturn

BGM_AVZ2_FM4:
	smpsAlterNote	$03

BGM_AVZ2_FM4_Jump:
	smpsCall	BGM_AVZ2_Call18
	dc.b	smpsNoAttack, $04
	smpsPan		panRight, $00
	smpsAlterVol	$10
	smpsCall	BGM_AVZ2_Call0A
	dc.b	nRst, $60, $64
	smpsAlterVol	$F0
	smpsCall	BGM_AVZ2_Call16

BGM_AVZ2_FM4_Loop00:
	dc.b	nRst, $08, nA3, $04, nRst, $08
	smpsModSet	$06, $01, $08, $04
	smpsModOn
	dc.b	nB3, $08, nRst, $04, nB3, nRst, $08, nD4, $04, nRst, $08, nG3
	dc.b	$04, nRst, $08, nA3, $08, nRst, $04, nB3, nRst, $08, nGs3, $04
	smpsModOff
	smpsCall	BGM_AVZ2_Call17
	smpsSetvoice	$00
	smpsPan		panLeft, $00
	smpsLoop	$00, $02, BGM_AVZ2_FM4_Loop00
	smpsCall	BGM_AVZ2_Call18
	smpsAlterVol	$06

BGM_AVZ2_FM4_Loop01:
	dc.b	nC4, $18, nE3, nD4, $06, nRst, $02, nD4, $0C, $0C, $10
	smpsAlterVol	$FA
	smpsCall	BGM_AVZ2_Call17
	smpsAlterVol	$06
	smpsSetvoice	$00
	smpsPan		panLeft, $00
	smpsLoop	$00, $03, BGM_AVZ2_FM4_Loop01
	dc.b	nRst, $60, $60
	smpsAlterVol	$FA
	smpsJump	BGM_AVZ2_FM4_Jump

BGM_AVZ2_Call18:
	dc.b	nRst, $60, $60, $68

BGM_AVZ2_Call16:
	smpsSetvoice	$00
	smpsPan		panLeft, $00
	dc.b	nB3, $04, nRst, $08
	smpsModSet	$06, $01, $06, $03
	smpsModOn
	dc.b	nC4, $08, nRst, $04
	smpsModOff
	dc.b	nC4, nRst, $14, nB3, $04, nRst, $08
	smpsModOn
	dc.b	nD4, $0C
	smpsModSet	$01, $01, $F2, $80
	dc.b	smpsNoAttack, $04
	smpsModOff
	dc.b	smpsNoAttack, nC4, $0C
	smpsReturn

BGM_AVZ2_Call17:
	smpsSetvoice	$06
	smpsPan		panCentre, $00
	smpsCall	BGM_AVZ2_Call19
	dc.b	nF3, nG3, nB3, $08, nG3, $04
	smpsCall	BGM_AVZ2_Call19
	dc.b	nE4, nG4, nA4, $02, nGs4, $06, nG3, $04
	smpsReturn

BGM_AVZ2_Call19:
	dc.b	nE4, $04, nC4, nA3, nB3, $02, nC4, $06, nB3, $04, nRst
	smpsReturn

BGM_AVZ2_FM5:
	smpsPan		panRight, $00

BGM_AVZ2_FM5_Jump:
	smpsCall	BGM_AVZ2_Call1A
	smpsCall	BGM_AVZ2_Call1B
	smpsCall	BGM_AVZ2_Call1A
	smpsAlterVol	$FD
	smpsCall	BGM_AVZ2_Call1C
	smpsAlterVol	$03
	smpsCall	BGM_AVZ2_Call1A
	dc.b	nRst, $60
	smpsCall	BGM_AVZ2_Call1A
	smpsAlterVol	$FD
	smpsCall	BGM_AVZ2_Call1C
	smpsCall	BGM_AVZ2_Call1D
	smpsAlterVol	$03
	smpsCall	BGM_AVZ2_Call1A
	smpsAlterVol	$FD
	smpsCall	BGM_AVZ2_Call1D
	smpsAlterVol	$03
	smpsCall	BGM_AVZ2_Call1B
	dc.b	nRst, $60, $60, $60
	smpsAlterVol	$FD
	smpsCall	BGM_AVZ2_Call1C
	smpsAlterVol	$06

BGM_AVZ2_FM5_Loop:
	dc.b	nGs3, $18, nF3, nGs4, $04, nRst, nGs4, $0C, nF4, nF4, $10
	smpsAlterVol	$FD
	smpsCall	BGM_AVZ2_Call1A
	smpsSetvoice	$00
	smpsAlterVol	$03
	smpsLoop	$00, $03, BGM_AVZ2_FM5_Loop
	dc.b	nRst, $60, $60
	smpsAlterVol	$FD
	smpsJump	BGM_AVZ2_FM5_Jump

BGM_AVZ2_Call1A:
	smpsSetvoice	$05
	smpsModSet	$01, $01, $06, $03
	dc.b	nE6, $1C, nF6, $08, nG6, nDs6, $04, nE6, $18, nC6, $0C, nD6, $08
	dc.b	nF5, $04
	smpsReturn

BGM_AVZ2_Call1B:
	smpsSetvoice	$05
	smpsModSet	$01, $01, $06, $03
	dc.b	nE5, $0C, nE6, nD6, nF6, nE6, nGs6, nD6, nC6
	smpsReturn

BGM_AVZ2_Call1C:
	smpsSetvoice	$00
	smpsModSet	$06, $01, $06, $03
	dc.b	nB3, $04, nRst, nGs3, nRst, $08, nA3, $08, nRst, $04, nA3, nRst
	dc.b	$14, nGs3, $04, nRst, $08, nGs3, $1C
	smpsReturn

BGM_AVZ2_Call1D:
	smpsSetvoice	$00
	smpsModSet	$06, $01, $08, $04
	dc.b	nB3, $04, nRst, nFs3, nRst, $08, nFs3, $08, nRst, $04, nFs3
	dc.b	nRst, $08, nA3, $04, nRst, $08, nE3, $04, nRst, $08, nFs3, $08
	dc.b	nRst, $04, nGs3, nRst, $0C
	smpsReturn

BGM_AVZ2_PSG1:
	smpsAlterNote	$02
	smpsModSet	$01, $01, $04, $02

BGM_AVZ2_PSG1_Jump:
	smpsCall	BGM_AVZ2_Call04
	smpsCall	BGM_AVZ2_Call04

BGM_AVZ2_PSG1_Loop00:
	dc.b	nD4, $18, nC4, nB3, $0C, nC4, nB3, nG3
	smpsCall	BGM_AVZ2_Call06
	smpsLoop	$00, $02, BGM_AVZ2_PSG1_Loop00
	smpsCall	BGM_AVZ2_Call04

BGM_AVZ2_PSG1_Loop01:
	dc.b	nB3, $18, nGs4, nD4, nE4, nB3, $24, nF4, $0C, nE4, $30
	smpsLoop	$00, $04, BGM_AVZ2_PSG1_Loop01
	smpsJump	BGM_AVZ2_PSG1_Jump

BGM_AVZ2_Call04:
	smpsCall	BGM_AVZ2_Call05
	smpsCall	BGM_AVZ2_Call06
	smpsCall	BGM_AVZ2_Call05
	dc.b	nB3, $14
	smpsPSGvoice	secTone_01
	smpsPSGAlterVol	$04
	dc.b	nB4, $08

BGM_AVZ2_Loop02:
	smpsPSGAlterVol	$FF
	dc.b	smpsNoAttack, $04
	smpsLoop	$00, $08, BGM_AVZ2_Loop02
	dc.b	smpsNoAttack, $24
	smpsPSGvoice	secTone_03
	smpsPSGAlterVol	$04
	smpsReturn

BGM_AVZ2_Call05:
	dc.b	nB3, $24, nA3, $0C, nGs3, $24, nF3, $0C
	smpsReturn

BGM_AVZ2_Call06:
	dc.b	nE3, $20, nC4, $10, nB3, $0C, nGs3, nD4, nC4
	smpsReturn

BGM_AVZ2_PSG2:
	smpsCall	BGM_AVZ2_Call03
	dc.b	nA3, nA3, nA3, nFs3
	smpsCall	BGM_AVZ2_Call03
	dc.b	nB3, nB3, nB3, nFs3
	smpsJump	BGM_AVZ2_PSG2

BGM_AVZ2_Call03:
	dc.b	nGs3, $04
	smpsLoop	$00, $07, BGM_AVZ2_Call03
	dc.b	nA3
	smpsReturn

BGM_AVZ2_PSG3:
	smpsPSGform	$E7

BGM_AVZ2_PSG3_Jump:
	dc.b	nMaxPSG, $08
	smpsPSGvoice	fTone_02
	dc.b	$0C, $08, $04, $0C, $0C, $0C, $08, $04, $0C, $04
	smpsPSGvoice	fTone_01
	smpsJump	BGM_AVZ2_PSG3_Jump

BGM_AVZ2_DAC:
	smpsCall	BGM_AVZ2_Call00
	smpsCall	BGM_AVZ2_Call02
	dc.b	nRst, $08
	smpsCall	BGM_AVZ2_Call02
	smpsPan		panLeft, $00
	dc.b	dDanceMidTom
	smpsPan		panRight, $00
	dc.b	dDanceLowTom
	smpsPan		panCentre, $00
	smpsLoop	$01, $05, BGM_AVZ2_DAC
	smpsCall	BGM_AVZ2_Call00
	dc.b	dDanceCrash, $0C, dDanceSnare, $08, dDanceKick, $04, dDanceCrash, $08
	dc.b	dDanceKick, $04, dDanceSnare, $0C, dDanceCrash, dDanceSnare, $08, dDanceCrash, $0C
	dc.b	dDanceKick, $04, dDanceSnare
	smpsPan		panLeft, $00
	dc.b	dDanceMidTom
	smpsPan		panRight, $00
	dc.b	dDanceLowTom
	smpsPan		panCentre, $00
	smpsJump	BGM_AVZ2_DAC

BGM_AVZ2_Call00:
	dc.b	dDanceCrash, $0C
	smpsCall	BGM_AVZ2_Call01
BGM_AVZ2_Loop00:
	dc.b	nRst, $08
	smpsCall	BGM_AVZ2_Call02
	smpsLoop	$00, $03, BGM_AVZ2_Loop00
	dc.b	nRst, dDanceSnare
BGM_AVZ2_Loop01:
	smpsCall	BGM_AVZ2_Call02
	dc.b	nRst, $08
	smpsLoop	$00, $02, BGM_AVZ2_Loop01
	smpsReturn

BGM_AVZ2_Call02:
	dc.b	dDanceKick, $0C
BGM_AVZ2_Call01:
	dc.b	dDanceSnare, $08, dDanceKick, $0C, $04, dDanceSnare
	smpsReturn

BGM_AVZ2_Voices:
	; Voice $00
	smpsVcAlgorithm		$02
	smpsVcFeedback		$00
	smpsVcUnusedBits	$00
	smpsVcDetune		$00, $01, $02, $03
	smpsVcCoarseFreq	$02, $02, $06, $01
	smpsVcRateScale		$00, $00, $00, $00
	smpsVcAttackRate	$1F, $10, $17, $17
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$08, $02, $08, $05
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcDecayLevel	$01, $00, $00, $09
	smpsVcReleaseRate	$0F, $0F, $0F, $0F
	smpsVcTotalLevel	$00, $16, $26, $2B
	; TL OP4: $0D

	; Voice $01
	smpsVcAlgorithm		$00
	smpsVcFeedback		$07
	smpsVcUnusedBits	$00
	smpsVcDetune		$01, $07, $01, $07
	smpsVcCoarseFreq	$01, $01, $02, $05
	smpsVcRateScale		$00, $00, $01, $03
	smpsVcAttackRate	$1F, $1F, $1F, $1F
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$00, $0B, $0D, $0E
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcDecayLevel	$0F, $0F, $0F, $0F
	smpsVcReleaseRate	$0F, $0F, $0F, $0F
	smpsVcTotalLevel	$00, $1E, $1A, $19
	; TL OP4: $0C

	; Voice $02
	smpsVcAlgorithm		$00
	smpsVcFeedback		$02
	smpsVcUnusedBits	$00
	smpsVcDetune		$00, $07, $00, $04
	smpsVcCoarseFreq	$01, $06, $0B, $07
	smpsVcRateScale		$00, $01, $00, $00
	smpsVcAttackRate	$1F, $1F, $12, $19
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$01, $05, $06, $02
	smpsVcDecayRate2	$00, $00, $0F, $00
	smpsVcDecayLevel	$01, $05, $03, $01
	smpsVcReleaseRate	$08, $08, $08, $08
	smpsVcTotalLevel	$00, $1C, $1F, $26
	; TL OP4: $12

	; Voice $03
	smpsVcAlgorithm		$05
	smpsVcFeedback		$07
	smpsVcUnusedBits	$00
	smpsVcDetune		$00, $00, $00, $00
	smpsVcCoarseFreq	$01, $01, $01, $01
	smpsVcRateScale		$01, $01, $01, $00
	smpsVcAttackRate	$10, $10, $10, $10
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$08, $08, $08, $07
	smpsVcDecayRate2	$00, $00, $00, $01
	smpsVcDecayLevel	$01, $01, $01, $02
	smpsVcReleaseRate	$0A, $0A, $0A, $00
	smpsVcTotalLevel	$00, $00, $00, $19
	; TL OP4: $10 | OP3: $10 | OP2: $10

	; Voice $04
	smpsVcAlgorithm		$04
	smpsVcFeedback		$06
	smpsVcUnusedBits	$00
	smpsVcDetune		$07, $07, $00, $03
	smpsVcCoarseFreq	$04, $0E, $01, $03
	smpsVcRateScale		$00, $01, $02, $01
	smpsVcAttackRate	$1F, $1F, $1F, $1B
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$08, $07, $07, $08
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcDecayLevel	$0F, $0E, $0F, $0F
	smpsVcReleaseRate	$07, $04, $07, $06
	smpsVcTotalLevel	$05, $29, $00, $23
	; TL OP4: $14 | OP2: $0F

	; Voice $05
	smpsVcAlgorithm		$04
	smpsVcFeedback		$00
	smpsVcUnusedBits	$00
	smpsVcDetune		$05, $07, $00, $05
	smpsVcCoarseFreq	$00, $00, $02, $07
	smpsVcRateScale		$00, $00, $00, $00
	smpsVcAttackRate	$1F, $1F, $1F, $1F
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$00, $00, $00, $00
	smpsVcDecayRate2	$0A, $00, $0A, $06
	smpsVcDecayLevel	$00, $00, $00, $00
	smpsVcReleaseRate	$0F, $00, $0F, $00
	smpsVcTotalLevel	$00, $10, $02, $1A
	; TL OP4: $10 | OP2: $12

	; Voice $06
	smpsVcAlgorithm		$00
	smpsVcFeedback		$05
	smpsVcUnusedBits	$00
	smpsVcDetune		$03, $03, $03, $03
	smpsVcCoarseFreq	$01, $03, $03, $08
	smpsVcRateScale		$02, $03, $03, $03
	smpsVcAttackRate	$1F, $1F, $1F, $1F
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$08, $06, $10, $0D
	smpsVcDecayRate2	$03, $02, $03, $02
	smpsVcDecayLevel	$04, $04, $02, $04
	smpsVcReleaseRate	$0F, $0F, $0F, $05
	smpsVcTotalLevel	$00, $25, $1B, $1A
	; TL OP4: $0E
