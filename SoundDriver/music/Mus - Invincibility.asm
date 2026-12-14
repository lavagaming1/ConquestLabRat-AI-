BGM_Invin_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_Invin_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_Invin_DAC
	smpsHeaderFM        BGM_Invin_FM1,	$00, $00
	smpsHeaderFM        BGM_Invin_FM2,	$00, $00
	smpsHeaderFM        BGM_Invin_FM3,	$00, $00
	smpsHeaderFM        BGM_Invin_FM4,	$00, $00
	smpsHeaderFM        BGM_Invin_FM5,	$00, $00
	smpsHeaderPSG       BGM_Invin_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Invin_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Invin_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_Invin_FM1:
	smpsPan             panCenter, $00
	dc.b	nRst, $2B

BGM_Invin_Jump05:
	smpsSetvoice        $00
	smpsAlterVol        $04
	dc.b	nD2, $08, nRst, $03, nD2, $08, nRst, $03, nD3, $08, nRst, $03
	dc.b	nD2, $08, nRst, $03, nC4, smpsNoAttack, nCs4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $06, nD2, $08, nRst, $03, nA2, $0A, nG2, $16, nG2, $08
	dc.b	nRst, $03, nG2, $0B, nG2, $08, nRst, $03, nF3, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $06, nG2, $08, nRst, $03, nG2, $08, nRst, $03, nG2, $08
	dc.b	nRst, $03, nAs1, $08, nRst, $03, nAs1, $08, nRst, $02, nAs2, $09
	dc.b	nRst, $02, nAs1, $09, nRst, $02, nGs3, $03, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $05, nAs1, $08, nRst, $03, nAs2, $0B, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $0F, nC2, $03, nRst, $02, nC2, $03, nRst, nC3, $0B, nC2
	dc.b	$08, nRst, $02, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $06, nC2, $09, nRst, $02, nAs2, $0B, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $08, nD2, nRst, $03, nD2, $08, nRst, $03, nD3, $08, nRst
	dc.b	$03, nD2, $08, nRst, $03, nC4, smpsNoAttack, nCs4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $06, nD2, $08, nRst, $03, nA2, $0A, nG2, $16, nG2, $08
	dc.b	nRst, $03, nG2, $0B, nG2, $08, nRst, $03, nF3, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $06, nG2, $08, nRst, $03, nG2, $08, nRst, $03, nG2, $08
	dc.b	nRst, $03, nAs1, $08, nRst, $03, nAs1, $08, nRst, $02, nAs2, $09
	dc.b	nRst, $02, nAs1, $09, nRst, $02, nGs3, $03, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $05, nAs1, $08, nRst, $03, nAs2, $0B, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $0F, nC2, $03, nRst, $02, nC2, $03, nRst, nC3, $0B, nC2
	dc.b	$08, nRst, $02, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $06, nC2, $09, nRst, $02, nAs2, $0B, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $08, nC3, $04, smpsNoAttack, nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $05, nD4, $08, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nD3, $0B, nDs3, $03, smpsNoAttack, nE3, $10, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nE2, $0B, nE3, $0A, nE2, $0B, nE3, $03, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF3, $07, nF4, $08, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nDs4
	smpsAlterNote       $00
	dc.b	nF3, $0B, nFs3, $03, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $0F, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nFs3, $01
	smpsAlterNote       $00
	dc.b	nG2, $0B, nAs1, nC2
	smpsAlterVol        $FC
	smpsPan             panCenter, $00
	smpsJump            BGM_Invin_Jump05

; FM2 Data
BGM_Invin_FM2:
	smpsPan             panCenter, $00
	dc.b	nRst, $2B

BGM_Invin_Jump04:
	smpsSetvoice        $01
	smpsAlterVol        $13
	dc.b	nA4, $16, nF4, $0B, nD4, nD5, nF4, nA4, $0A, nC5, $14, nRst
	dc.b	$02, nC5, $06, nRst, $05, nC5, $0B, nC5, $06, nRst, $05, nD5
	dc.b	$0B, nD4, nF4, nA4, nC5, $15, nAs4, $0B, nF4, $06, nRst, $05
	dc.b	nC5, $0B, nF5, nRst, nE5, $13, nRst, $03, nE5, $05, nRst, $06
	dc.b	nE5, $0B, nE5, $05, nRst, nE4, $06, nG4, $05, nA4, $06, nB4
	dc.b	$05, nC5, $06, nD5, $05, nE5, $06, nG4, $05, nA4, $16, nF4
	dc.b	$0B, nD4, nD5, nF4, nA4, $0A, nC5, $14, nRst, $02, nC5, $06
	dc.b	nRst, $05, nC5, $0B, nC5, $06, nRst, $05, nD5, $0B, nD4, nF4
	dc.b	nA4, nC5, $15, nAs4, $0B, nF4, $06, nRst, $05, nC5, $0B, nF5
	dc.b	nRst, nE5, $13, nRst, $03, nE5, $05, nRst, $06, nE5, $0B, nE5
	dc.b	$05, nRst, nC6, $06, nAs5, $05, nA5, $06, nG5, $05, nF5, $06
	dc.b	nE5, $05, nD5, $06, nC5, $05, nD5, $21, nDs5, $03, smpsNoAttack, nE5
	dc.b	$33, nF5, $21, nFs5, $03, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $33
	smpsAlterVol        $ED
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_Invin_Jump04

; FM3 Data
BGM_Invin_FM3:
	smpsPan             panCenter, $00
	dc.b	nRst, $2B

BGM_Invin_Jump03:
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $0B
	smpsSetvoice        $01
	smpsAlterVol        $1B
	smpsAlterNote       $FA
	dc.b	nA4, $16
	smpsAlterNote       $FC
	dc.b	nF4, $0B, nD4, nD5, nF4, $0A
	smpsAlterNote       $FA
	dc.b	nA4, $0B
	smpsAlterNote       $FC
	dc.b	nC5, $13, nRst, $03, nC5, $06, nRst, $05, nC5, $0B, nC5, $05
	dc.b	nRst, $06, nD5, $0B, nD4, nF4
	smpsAlterNote       $FA
	dc.b	nA4
	smpsAlterNote       $FC
	dc.b	nC5, $15
	smpsAlterNote       $FA
	dc.b	nAs4, $0B
	smpsAlterNote       $FC
	dc.b	nF4, $06, nRst, $05, nC5, $0B, nF5, nRst, nE5, $13, nRst, $03
	dc.b	nE5, $05, nRst, $06, nE5, $0A, nE5, $06, nRst, $05, nE4, $06
	smpsAlterNote       $FB
	dc.b	nG4, $05
	smpsAlterNote       $FA
	dc.b	nA4, $06, nB4, $05
	smpsAlterNote       $FC
	dc.b	nC5, $06, nD5, $05, nE5, $06
	smpsAlterNote       $FB
	dc.b	nG4, $05
	smpsAlterNote       $FA
	dc.b	nA4, $16
	smpsAlterNote       $FC
	dc.b	nF4, $0B, nD4, nD5, nF4, $0A
	smpsAlterNote       $FA
	dc.b	nA4, $0B
	smpsAlterNote       $FC
	dc.b	nC5, $13, nRst, $03, nC5, $06, nRst, $05, nC5, $0B, nC5, $05
	dc.b	nRst, $06, nD5, $0B, nD4, nF4
	smpsAlterNote       $FA
	dc.b	nA4
	smpsAlterNote       $FC
	dc.b	nC5, $15
	smpsAlterNote       $FA
	dc.b	nAs4, $0B
	smpsAlterNote       $FC
	dc.b	nF4, $06, nRst, $05, nC5, $0B, nF5, nRst, nE5, $13, nRst, $03
	dc.b	nE5, $05, nRst, $06, nE5, $0A, nE5, $06, nRst, $05, nC6, $06
	smpsAlterNote       $FA
	dc.b	nAs5, $05, nA5, $06
	smpsAlterNote       $FB
	dc.b	nG5, $05
	smpsAlterNote       $FC
	dc.b	nF5, $06, nE5, $05, nD5, $06, nC5, $05, nD5, $21, nDs5, $02
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE5, $33, nF5, $21, nFs5, $03, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG5, $28
	smpsAlterVol        $E5
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_Invin_Jump03

; FM4 Data
BGM_Invin_FM4:
	smpsPan             panCenter, $00
	dc.b	nRst, $2B

BGM_Invin_Jump02:
	smpsSetvoice        $02
	smpsAlterVol        $0A
	smpsPan             panLeft, $00
	dc.b	nF3, $16, nF3, nF3, $05, nRst, $06, nF3, $15, nF3, $16, nF3
	dc.b	$06, nRst, $05, nF3, $16, nF3, $05, nRst, $06, nF3, $21, nC4
	dc.b	$15, nC5, $16, nAs4, $06, nRst, $05, nG4, $0B, nRst, nE3, $16
	dc.b	nE3, $03, nRst, $02, nE3, $03, nRst, nE4, $0B, nE4, $05, nRst
	dc.b	nF3, $16, nE3, nF3, nF3, nF3, $05, nRst, $06, nF3, $15, nF3
	dc.b	$16, nF3, $06, nRst, $05, nF3, $16, nF3, $05, nRst, $06, nF3
	dc.b	$21, nC4, $15, nC5, $16, nAs4, $06, nRst, $05, nG4, $0B, nRst
	dc.b	nE3, $16, nE3, $03, nRst, $02, nE3, $03, nRst, nE4, $0B, nE4
	dc.b	$05, nRst, nF3, $16, nE3, nA3, $21, nC4, $24
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $DB
	smpsPan             panCenter, $00
	smpsJump            BGM_Invin_Jump02

; FM5 Data
BGM_Invin_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $2B

BGM_Invin_Jump01:
	smpsSetvoice        $02
	smpsAlterVol        $0A
	smpsPan             panRight, $00
	dc.b	nA3, $16, nA3, nA3, $05, nRst, $06, nA3, $15, nD4, $16, nD4
	dc.b	$06, nRst, $05, nD4, $16, nD4, $05, nRst, $06, nD4, $21, nF3
	dc.b	$15, nF3, $16, nC4, $06, nRst, $05, nC5, $0B, nRst, nG3, $16
	dc.b	nG3, $03, nRst, $02, nG3, $03, nRst, nG3, $0B, nG3, $05, nRst
	dc.b	nG4, $0B, nF4, nE4, nG3, nA3, $16, nA3, nA3, $05, nRst, $06
	dc.b	nA3, $15, nD4, $16, nD4, $06, nRst, $05, nD4, $16, nD4, $05
	dc.b	nRst, $06, nD4, $21, nF3, $15, nF3, $16, nC4, $06, nRst, $05
	dc.b	nC5, $0B, nRst, nG3, $16, nG3, $03, nRst, $02, nG3, $03, nRst
	dc.b	nG3, $0B, nG3, $05, nRst, nG4, $0B, nF4, nE4, nG3, nC4, $21
	dc.b	nA3, $24
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $DB
	smpsPan             panCenter, $00
	smpsJump            BGM_Invin_Jump01

; PSG1 Data
BGM_Invin_PSG1:
	dc.b	nRst, $2E

BGM_Invin_Jump08:
	dc.b	nRst, $03
	smpsPSGAlterVol     $05
	dc.b	nE3, $05
	smpsAlterNote       $02
	dc.b	nD1, $06, nF1, $05, nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05
	smpsAlterNote       $02
	dc.b	nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2, nD3, $06, nA2, $05, nF2, $06, nD2, $05, nC2
	dc.b	$06
	smpsAlterNote       $02
	dc.b	nA1, $05, nF1, $06, nG1, $15
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $02
	dc.b	nG1, $05, nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2, $06
	smpsAlterNote       $00
	dc.b	nG2, $05
	smpsAlterNote       $01
	dc.b	nD3, $06
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $01
	dc.b	nA2, $06
	smpsAlterNote       $00
	dc.b	nG2, $05
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsAlterNote       $01
	dc.b	nC2, $05
	smpsAlterNote       $02
	dc.b	nG1, $06, nAs1, $05
	smpsAlterNote       $01
	dc.b	nC2, $06, nF2, $05, nAs2, $06
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $01
	dc.b	nAs2, $06, nF2, $05
	smpsAlterNote       $02
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs2, $06
	smpsAlterNote       $00
	dc.b	nAs3, $05, nF3, $06, nC3, $05
	smpsAlterNote       $01
	dc.b	nAs2, $06, nF2, $05, nC2, $16
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $03
	dc.b	nC1, $06
	smpsAlterNote       $02
	dc.b	nE1, $05, nF1, $06, nG1, $05, nA1, $06, nAs1, $05
	smpsAlterNote       $01
	dc.b	nC2, $06, nD2, $05, nF2
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $01
	dc.b	nAs2, $05
	smpsAlterNote       $00
	dc.b	nC3, $06, nE3, $05
	smpsAlterNote       $02
	dc.b	nD1, $06, nF1, $05, nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05
	smpsAlterNote       $02
	dc.b	nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2, nD3, $06, nA2, $05, nF2, $06, nD2, $05, nC2
	dc.b	$06
	smpsAlterNote       $02
	dc.b	nA1, $05, nF1, $06, nG1, $15
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $02
	dc.b	nG1, $05, nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2, $06
	smpsAlterNote       $00
	dc.b	nG2, $05
	smpsAlterNote       $01
	dc.b	nD3, $06
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $01
	dc.b	nA2, $06
	smpsAlterNote       $00
	dc.b	nG2, $05
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsAlterNote       $01
	dc.b	nC2, $05
	smpsAlterNote       $02
	dc.b	nG1, $06, nAs1, $05
	smpsAlterNote       $01
	dc.b	nC2, $06, nF2, $05, nAs2, $06
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $01
	dc.b	nAs2, $06, nF2, $05
	smpsAlterNote       $02
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs2, $06
	smpsAlterNote       $00
	dc.b	nAs3, $05, nF3, $06, nC3, $05
	smpsAlterNote       $01
	dc.b	nAs2, $06, nF2, $05, nC2, $16
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $03
	dc.b	nC1, $06
	smpsAlterNote       $02
	dc.b	nE1, $05, nF1, $06, nG1, $05, nA1, $06, nAs1, $05
	smpsAlterNote       $01
	dc.b	nC2, $06, nD2, $05, nF2
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $01
	dc.b	nAs2, $05
	smpsAlterNote       $00
	dc.b	nC3, $06, nE3, $05
	smpsPSGAlterVol     $06
	smpsAlterNote       $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, nRst, $03
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, $06
	smpsAlterNote       $02
	dc.b	nD1, $05, nF1, nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05
	smpsAlterNote       $02
	dc.b	nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2, $06, nD3, $05, nA2, $06, nF2, $05, nD2, $06
	dc.b	nC2, $05
	smpsAlterNote       $02
	dc.b	nA1, nF1, $06, nG1, $03
	smpsPSGAlterVol     $FB
	smpsJump            BGM_Invin_Jump08

; PSG2 Data
BGM_Invin_PSG2:
	dc.b	nRst, $2B

BGM_Invin_Jump07:
	smpsPSGAlterVol     $01
	dc.b	nD1, $06, nF1, $05, nA1, nC2, $06, nA1, $05, nC2, $06, nD2
	dc.b	$05, nD3, $06, nA2, $05, nF2, $06, nD2, $05, nC2, $06, nA1
	dc.b	$05, nF1, nG1, $16, nG2, $06, nG1, $05, nA1, $06, nC2, $05
	dc.b	nD2, $06, nG2, $05, nD3, nC3, $06, nA2, $05, nG2, $06, nF2
	dc.b	$05
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsAlterNote       $00
	dc.b	nC2, $05, nG1, $06
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsAlterNote       $00
	dc.b	nC2, $06, nF2, $05, nAs2, nC3, $06, nAs2, $05, nF2, $06
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsAlterNote       $00
	dc.b	nAs2, $06, nAs3, $05, nF3, $06, nC3, $05, nAs2, $06, nF2, $05
	dc.b	nC2, $16, nC3, $05
	smpsAlterNote       $01
	dc.b	nC1, $06
	smpsAlterNote       $00
	dc.b	nE1, $05, nF1, $06, nG1, $05, nA1
	smpsAlterNote       $01
	dc.b	nAs1, $06
	smpsAlterNote       $00
	dc.b	nC2, $05, nD2, $06, nF2, $05, nG2, $06, nAs2, $05, nC3, $06
	dc.b	nE3, $05, nD1, $06, nF1, $05, nA1, nC2, $06, nA1, $05, nC2
	dc.b	$06, nD2, $05, nD3, $06, nA2, $05, nF2, $06, nD2, $05, nC2
	dc.b	$06, nA1, $05, nF1, nG1, $16, nG2, $06, nG1, $05, nA1, $06
	dc.b	nC2, $05, nD2, $06, nG2, $05, nD3, nC3, $06, nA2, $05, nG2
	dc.b	$06, nF2, $05
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsAlterNote       $00
	dc.b	nC2, $05, nG1, $06
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsAlterNote       $00
	dc.b	nC2, $06, nF2, $05, nAs2, nC3, $06, nAs2, $05, nF2, $06
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsAlterNote       $00
	dc.b	nAs2, $06, nAs3, $05, nF3, $06, nC3, $05, nAs2, $06, nF2, $05
	dc.b	nC2, $16, nC3, $05
	smpsAlterNote       $01
	dc.b	nC1, $06
	smpsAlterNote       $00
	dc.b	nE1, $05, nF1, $06, nG1, $05, nA1
	smpsAlterNote       $01
	dc.b	nAs1, $06
	smpsAlterNote       $00
	dc.b	nC2, $05, nD2, $06, nF2, $05, nG2, $06, nAs2, $05, nC3, $06
	dc.b	nE3, $05
	smpsPSGAlterVol     $06
	dc.b	nD2, $01
	smpsPSGAlterVol     $FF
	dc.b	nD2
	smpsPSGAlterVol     $FF
	dc.b	nD2
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $FF
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $FF
	dc.b	nA1
	smpsPSGAlterVol     $FF
	dc.b	nA1
	smpsPSGAlterVol     $FE
	dc.b	nA1
	smpsPSGAlterVol     $FF
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FE
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01, nA1
	smpsPSGAlterVol     $FF
	dc.b	nA1
	smpsPSGAlterVol     $FE
	dc.b	nA1
	smpsPSGAlterVol     $FF
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $02
	dc.b	nF2, $01
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FE
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FB
	dc.b	nD1, $06, nF1, $05, nA1, $06, nC2, $05, nA1, $06, nC2, $05
	dc.b	nD2, $06, nD3, $05, nA2, nF2, $06, nD2, $05, nC2, $06, nA1
	dc.b	$05, nF1, $06, nG1, $0B
	smpsPSGAlterVol     $FF
	smpsJump            BGM_Invin_Jump07

; PSG3 Data
BGM_Invin_PSG3:
	dc.b	nRst, $0A
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F

BGM_Invin_Jump06:
	dc.b	nRst, $0B
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsJump            BGM_Invin_Jump06

; DAC Data
BGM_Invin_DAC:
	dc.b	dDanceSnare, $0A, dDanceKick, $0B, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $05

BGM_Invin_Jump00:
	dc.b	dDanceCrash, $16, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $0B, dDanceSnare, $0A, dDanceKick, $16
	dc.b	dDanceKick, $0B, dDanceSnare, dDanceKick, $06, dDanceKick, $05, dDanceKick, $0B, dDanceKick, dDanceSnare, $16
	dc.b	dDanceKick, $15, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $0B, dDanceSnare, dDanceKick, $16, dDanceKick
	dc.b	$05, dDanceKick, $06, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, dDanceSnare, $0B, dDanceKick, dDanceSnare
	dc.b	$06, dDanceSnare, $05, dDanceHiTom, $06, dDanceMidTom, $05, dDanceCrash, $16, dDanceSnare, $0B, dDanceKick
	dc.b	$16, dDanceKick, $0B, dDanceSnare, $0A, dDanceKick, $16, dDanceKick, $0B, dDanceSnare, dDanceKick, $06
	dc.b	dDanceKick, $05, dDanceKick, $0B, dDanceKick, dDanceSnare, $16, dDanceKick, $15, dDanceSnare, $0B, dDanceKick
	dc.b	$16, dDanceKick, $0B, dDanceSnare, dDanceCrash, $16, dDanceCrash, $0B, dDanceSnare, dDanceCrash, $0A, dDanceSnare
	dc.b	$0B, dDanceCrash, dDanceHiTom, $06, dDanceSnare, $05, dDanceMidTom, $06, dDanceSnare, $05, dDanceCrash, $0B
	dc.b	dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $0B, dDanceCrash, $16, dDanceSnare, $05, dDanceSnare, $06
	dc.b	dDanceSnare, $0A, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06, dDanceHiTom, $05, dDanceHiTom, $06
	dc.b	dDanceMidTom, $05, dDanceMidTom, $0B, dDanceSnare, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B, dDanceSnare
	dc.b	$05, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06
	smpsJump            BGM_Invin_Jump00

BGM_Invin_Voices:
;	Voice $00
;	$18
;	$37, $30, $30, $31, 	$9E, $DC, $1C, $9C, 	$0D, $06, $04, $01
;	$08, $0A, $03, $05, 	$BF, $BF, $3F, $2F, 	$2C, $22, $14, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $03
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $03
	smpsVcCoarseFreq    $01, $00, $00, $07
	smpsVcRateScale     $02, $00, $03, $02
	smpsVcAttackRate    $1C, $1C, $1C, $1E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $01, $04, $06, $0D
	smpsVcDecayRate2    $05, $03, $0A, $08
	smpsVcDecayLevel    $02, $03, $0B, $0B
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $14, $22, $2C

;	Voice $01
;	$3D
;	$61, $02, $12, $52, 	$1F, $18, $18, $1B, 	$09, $02, $01, $02
;	$06, $00, $00, $00, 	$5F, $4F, $3F, $4F, 	$17, $00, $00, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $05, $01, $00, $06
	smpsVcCoarseFreq    $02, $02, $02, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1B, $18, $18, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $02, $01, $02, $09
	smpsVcDecayRate2    $00, $00, $00, $06
	smpsVcDecayLevel    $04, $03, $04, $05
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $00, $00, $17

;	Voice $02
;	$2A
;	$32, $2A, $01, $02, 	$12, $12, $11, $16, 	$0A, $0E, $0E, $08
;	$00, $00, $00, $00, 	$FF, $FF, $1F, $CF, 	$15, $15, $2C, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $02, $03
	smpsVcCoarseFreq    $02, $01, $0A, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $16, $11, $12, $12
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $0E, $0E, $0A
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0C, $01, $0F, $0F
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $2C, $15, $15

