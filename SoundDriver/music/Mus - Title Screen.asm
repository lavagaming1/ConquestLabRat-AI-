BGM_Title_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_Title_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_Title_DAC
	smpsHeaderFM        BGM_Title_FM1,	$00, $00
	smpsHeaderFM        BGM_Title_FM2,	$00, $00
	smpsHeaderFM        BGM_Title_FM3,	$00, $00
	smpsHeaderFM        BGM_Title_FM4,	$00, $00
	smpsHeaderFM        BGM_Title_FM5,	$00, $00
	smpsHeaderPSG       BGM_Title_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Title_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Title_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_Title_FM1:
	smpsSetvoice        $00
	smpsAlterVol        $04
	smpsPan             panCenter, $00
	dc.b	nC2, $07, nRst, $03, nC2, nRst, $02, nC2, $03, nRst, nC3, $0A
	dc.b	nC2, $13, nRst, $02, nC2, $0B, nC3, nC2, $05, nCs2, nD2, $08
	dc.b	nRst, $03, nD2, $08, nRst, $02, nD3, $08, nRst, $03, nD2, $08
	dc.b	nRst, $02, nC4, $04, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $05, nD2, $08, nRst, $03, nA2, $0A, nG2, $15, nG2, $08
	dc.b	nRst, $03, nG2, $0B, nG2, $07, nRst, $03, nF3, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $06, nG2, $08, nRst, $02, nG2, $08, nRst, $03, nG2, $08
	dc.b	nRst, $02, nAs1, $08, nRst, $03, nAs1, $08, nRst, $03, nAs2, $08
	dc.b	nRst, $02, nAs1, $08, nRst, $03, nGs3, $02, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $05, nAs1, $08, nRst, $03, nAs2, $0A, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $0E, nC2, $02, nRst, $03, nC2, nRst, $02, nC3, $0B, nC2
	dc.b	$08, nRst, $02, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $06, nC2, $08, nRst, $03, nAs2, $0A, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $08, nD2, nRst, $02, nD2, $08, nRst, $03, nD3, $08, nRst
	dc.b	$02, nD2, $08, nRst, $03, nC4, $04, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $06, nD2, $08, nRst, $02, nA2, $0B, nG2, $15, nG2, $08
	dc.b	nRst, $02, nG2, $0B, nG2, $08, nRst, $03, nF3, $02, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $05, nG2, $08, nRst, $03, nG2, $08, nRst, $02, nG2, $08
	dc.b	nRst, $03, nAs1, $08, nRst, $03, nAs1, $07, nRst, $03, nAs2, $08
	dc.b	nRst, $03, nAs1, $08, nRst, $02, nGs3, $03, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $05, nAs1, $08, nRst, $02, nAs2, $0B, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $0E, nC2, $03, nRst, $02, nC2, $03, nRst, nC3, $0A, nC2
	dc.b	$08, nRst, $03, nB3, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $06, nC2, $08, nRst, $03, nAs2, $0B, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $08, nC3, $04, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $0D, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nAs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $13
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nAs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $05
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF1
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD1, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nCs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $13
	dc.b	nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB0
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nAs0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA0
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA0, $01, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $08
	smpsStop

; FM2 Data
BGM_Title_FM2:
	smpsSetvoice        $01
	smpsAlterVol        $25
	smpsPan             panRight, $00
	dc.b	nC4, $02, nRst, $03
	smpsAlterVol        $FD
	dc.b	nC4, $02, nRst, $03
	smpsAlterVol        $FE
	dc.b	nC4, nRst, $02
	smpsAlterVol        $FD
	dc.b	nC4, $03, nRst
	smpsAlterVol        $FD
	dc.b	nC4, $02, nRst, $03
	smpsAlterVol        $FC
	dc.b	nC4, nRst, $02
	smpsAlterVol        $FF
	dc.b	nC4, $03, nRst
	smpsAlterVol        $FE
	dc.b	nC4, $02, nRst, $03
	smpsAlterVol        $FE
	dc.b	nC4, $02
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nC4, $11, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs3
	smpsSetvoice        $03
	smpsAlterVol        $04
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	dc.b	nA4, $15, nF4, $0B, nD4, $0A, nD5, $0B, nF4, nA4, $0A, nC5
	dc.b	$13, nRst, $02, nC5, $06, nRst, $05, nC5, $0B, nC5, $05, nRst
	dc.b	nD5, $0B, nD4, $0A, nF4, $0B, nA4, $0A, nC5, $16, nAs4, $0A
	dc.b	nF4, $05, nRst, $06, nC5, $0A, nF5, $0B, nRst, $0A, nE5, $13
	dc.b	nRst, $03, nE5, $05, nRst, nE5, $0B, nE5, $05, nRst, nE4, $06
	dc.b	nG4, $05, nA4, nB4, $06, nC5, $05, nD5, nE5, nG4, $06, nA4
	dc.b	$15, nF4, $0A, nD4, $0B, nD5, nF4, $0A, nA4, $0B, nC5, $12
	dc.b	nRst, $03, nC5, $05, nRst, nC5, $0B, nC5, $05, nRst, $06, nD5
	dc.b	$0A, nD4, $0B, nF4, $0A, nA4, $0B, nC5, $15, nAs4, $0B, nF4
	dc.b	$05, nRst, nC5, $0B, nF5, $0A, nRst, $0B, nE5, $13, nRst, $02
	dc.b	nE5, $05, nRst, $06, nE5, $0A, nE5, $06, nRst, $05, nC6, nAs5
	dc.b	nA5, $06, nG5, $05, nF5, nE5, $06, nD5, $05, nC5, nD5, $7F
	dc.b	smpsNoAttack, $19
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsStop

; FM3 Data
BGM_Title_FM3:
	smpsSetvoice        $01
	smpsAlterVol        $25
	smpsPan             panLeft, $00
	dc.b	nC5, $02, nRst, $03
	smpsAlterVol        $FD
	dc.b	nC5, $02, nRst, $03
	smpsAlterVol        $FE
	dc.b	nC5, nRst, $02
	smpsAlterVol        $FD
	dc.b	nC5, $03, nRst
	smpsAlterVol        $FD
	dc.b	nC5, $02, nRst, $03
	smpsAlterVol        $FC
	dc.b	nC5, nRst, $02
	smpsAlterVol        $FF
	dc.b	nC5, $03, nRst
	smpsAlterVol        $FE
	dc.b	nC5, $02, nRst, $03
	smpsAlterVol        $FE
	dc.b	nC5, $02
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nC5, $03
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nC5, $11, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nCs5, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $09, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC5, $02, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs4
	smpsPan             panCenter, $00
	dc.b	nRst, $0B
	smpsSetvoice        $03
	smpsAlterVol        $0C
	smpsPan             panRight, $00
	smpsAlterNote       $FA
	dc.b	nA4, $15
	smpsAlterNote       $FC
	dc.b	nF4, $0A, nD4, $0B, nD5, nF4, $0A
	smpsAlterNote       $FA
	dc.b	nA4, $0B
	smpsAlterNote       $FC
	dc.b	nC5, $12, nRst, $03, nC5, $05, nRst, $06, nC5, $0A, nC5, $05
	dc.b	nRst, $06, nD5, $0A, nD4, $0B, nF4, $0A
	smpsAlterNote       $FA
	dc.b	nA4, $0B
	smpsAlterNote       $FC
	dc.b	nC5, $15
	smpsAlterNote       $FA
	dc.b	nAs4, $0B
	smpsAlterNote       $FC
	dc.b	nF4, $05, nRst, nC5, $0B, nF5, $0A, nRst, $0B, nE5, $13, nRst
	dc.b	$02, nE5, $05, nRst, $06, nE5, $0A, nE5, $06, nRst, $05, nE4
	smpsAlterNote       $FB
	dc.b	nG4, $06
	smpsAlterNote       $FA
	dc.b	nA4, $05, nB4
	smpsAlterNote       $FC
	dc.b	nC5, nD5, $06, nE5, $05
	smpsAlterNote       $FB
	dc.b	nG4
	smpsAlterNote       $FA
	dc.b	nA4, $15
	smpsAlterNote       $FC
	dc.b	nF4, $0B, nD4, nD5, $0A, nF4, $0B
	smpsAlterNote       $FA
	dc.b	nA4, $0A
	smpsAlterNote       $FC
	dc.b	nC5, $13, nRst, $02, nC5, $06, nRst, $05, nC5, $0B, nC5, $05
	dc.b	nRst, nD5, $0B, nD4, $0A, nF4, $0B
	smpsAlterNote       $FA
	dc.b	nA4
	smpsAlterNote       $FC
	dc.b	nC5, $15
	smpsAlterNote       $FA
	dc.b	nAs4, $0A
	smpsAlterNote       $FC
	dc.b	nF4, $06, nRst, $05, nC5, $0A, nF5, $0B, nRst, nE5, $12, nRst
	dc.b	$03, nE5, $05, nRst, nE5, $0B, nE5, $05, nRst, nC6, $06
	smpsAlterNote       $FA
	dc.b	nAs5, $05, nA5
	smpsAlterNote       $FB
	dc.b	nG5, $06
	smpsAlterNote       $FC
	dc.b	nF5, $05, nE5, nD5, $06, nC5, $05, nD5, $7F, smpsNoAttack, $15
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $03
	smpsStop

; FM4 Data
BGM_Title_FM4:
	smpsSetvoice        $02
	smpsAlterVol        $13
	smpsPan             panLeft, $00
	dc.b	nF3, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nAs4, $01
	smpsSetvoice        $04
	smpsAlterVol        $F7
	smpsAlterNote       $00
	dc.b	nF3, $15, nF3, nF3, $06, nRst, $05, nF3, $15, nF3, nF3, $06
	dc.b	nRst, $05, nF3, $15, nF3, $05, nRst, $06, nF3, $1F, nC4, $16
	dc.b	nC5, $15, nAs4, $05, nRst, nG4, $0B, nRst, $0A, nE3, $16, nE3
	dc.b	$02, nRst, $03, nE3, nRst, $02, nE4, $0B, nE4, $05, nRst, nF3
	dc.b	$16, nE3, $15, nF3, nF3, nF3, $05, nRst, $06, nF3, $15, nF3
	dc.b	nF3, $05, nRst, nF3, $16, nF3, $05, nRst, nF3, $20, nC4, $15
	dc.b	nC5, nAs4, $06, nRst, $05, nG4, $0A, nRst, $0B, nE3, $15, nE3
	dc.b	$03, nRst, $02, nE3, $03, nRst, nE4, $0A, nE4, $06, nRst, $05
	dc.b	nF3, $15, nE3, nA3, $23
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3, $02, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $08
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsStop

; FM5 Data
BGM_Title_FM5:
	smpsSetvoice        $02
	smpsAlterVol        $13
	smpsPan             panRight, $00
	dc.b	nG3, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nB4, $01
	smpsSetvoice        $04
	smpsAlterVol        $F7
	smpsAlterNote       $00
	dc.b	nA3, $15, nA3, nA3, $06, nRst, $05, nA3, $15, nD4, nD4, $06
	dc.b	nRst, $05, nD4, $15, nD4, $05, nRst, $06, nD4, $1F, nF3, $16
	dc.b	nF3, $15, nC4, $05, nRst, nC5, $0B, nRst, $0A, nG3, $16, nG3
	dc.b	$02, nRst, $03, nG3, nRst, $02, nG3, $0B, nG3, $05, nRst, nG4
	dc.b	$0B, nF4, nE4, $0A, nG3, $0B, nA3, $15, nA3, nA3, $05, nRst
	dc.b	$06, nA3, $15, nD4, nD4, $05, nRst, nD4, $16, nD4, $05, nRst
	dc.b	nD4, $20, nF3, $15, nF3, nC4, $06, nRst, $05, nC5, $0A, nRst
	dc.b	$0B, nG3, $15, nG3, $03, nRst, $02, nG3, $03, nRst, nG3, $0A
	dc.b	nG3, $06, nRst, $05, nG4, $0A, nF4, $0B, nE4, nG3, $0A, nC4
	dc.b	$23
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $08
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsStop

; PSG1 Data
BGM_Title_PSG1:
	dc.b	nRst, $17
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nD2, $06
	smpsAlterNote       $02
	dc.b	nE2, $05
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nG2
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsAlterNote       $01
	dc.b	nF2, $05
	smpsAlterNote       $00
	dc.b	nG2
	smpsAlterNote       $01
	dc.b	nAs2, $06
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $01
	dc.b	nD3, $06
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsAlterNote       $02
	dc.b	nD1, nF1, $06, nA1, $05
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $02
	dc.b	nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2, nD3, nA2, $06, nF2, $05, nD2, nC2, $06
	smpsAlterNote       $02
	dc.b	nA1, $05, nF1, nG1, $15
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $02
	dc.b	nG1, $05, nA1
	smpsAlterNote       $01
	dc.b	nC2, nD2, $06
	smpsAlterNote       $00
	dc.b	nG2, $05
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nC3, $06
	smpsAlterNote       $01
	dc.b	nA2, $05
	smpsAlterNote       $00
	dc.b	nG2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsAlterNote       $01
	dc.b	nC2, $05
	smpsAlterNote       $02
	dc.b	nG1, nAs1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nF2, nAs2, $06
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $01
	dc.b	nAs2, nF2
	smpsAlterNote       $02
	dc.b	nAs1, $06
	smpsAlterNote       $01
	dc.b	nAs2, $05
	smpsAlterNote       $00
	dc.b	nAs3, nF3, $06, nC3, $05
	smpsAlterNote       $01
	dc.b	nAs2, nF2, nC2, $16
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nE1, nF1, $06, nG1, $05, nA1, nAs1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2, nF2
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $01
	dc.b	nAs2, $05
	smpsAlterNote       $00
	dc.b	nC3, nE3, $06
	smpsAlterNote       $02
	dc.b	nD1, $05, nF1, nA1
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsAlterNote       $02
	dc.b	nA1, $05
	smpsAlterNote       $01
	dc.b	nC2, nD2, $06, nD3, $05, nA2, nF2, $06, nD2, $05, nC2
	smpsAlterNote       $02
	dc.b	nA1, nF1, $06, nG1, $15
	smpsAlterNote       $00
	dc.b	nG2, $05
	smpsAlterNote       $02
	dc.b	nG1, nA1, $06
	smpsAlterNote       $01
	dc.b	nC2, $05, nD2
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $00
	dc.b	nG2, $06
	smpsAlterNote       $01
	dc.b	nF2, $05
	smpsAlterNote       $02
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsAlterNote       $02
	dc.b	nG1, $05, nAs1
	smpsAlterNote       $01
	dc.b	nC2, nF2, $06, nAs2, $05
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $01
	dc.b	nAs2, $06, nF2, $05
	smpsAlterNote       $02
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs2, $06
	smpsAlterNote       $00
	dc.b	nAs3, $05, nF3, nC3
	smpsAlterNote       $01
	dc.b	nAs2, $06, nF2, $05, nC2, $15
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsAlterNote       $03
	dc.b	nC1, $06
	smpsAlterNote       $02
	dc.b	nE1, $05, nF1, nG1, $06, nA1, $05, nAs1
	smpsAlterNote       $01
	dc.b	nC2, nD2, $06, nF2, $05
	smpsAlterNote       $00
	dc.b	nG2
	smpsAlterNote       $01
	dc.b	nAs2, $06
	smpsAlterNote       $00
	dc.b	nC3, $05, nE3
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
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $02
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
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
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
	smpsPSGAlterVol     $FD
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
	dc.b	nE2, $01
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
	dc.b	nE2, $01, nRst, $03
	smpsPSGAlterVol     $FD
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
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FE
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
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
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
	smpsPSGAlterVol     $FD
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FF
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
	dc.b	nE2, $01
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
	dc.b	nE2, $01, nRst, $03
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
	smpsPSGAlterVol     $FE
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
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $03, nRst, $54
	smpsStop

; PSG2 Data
BGM_Title_PSG2:
	dc.b	nRst, $15
	smpsPSGAlterVol     $01
	dc.b	nD2, $05
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nF2, $06, nG2, $05
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nF2, nG2, $06, nAs2, $05, nC3, nD3, $06, nC3, $05, nE3, nD1
	dc.b	nF1, $06, nA1, $05, nC2, nA1, $06, nC2, $05, nD2, nD3, nA2
	dc.b	$06, nF2, $05, nD2, nC2, $06, nA1, $05, nF1, nG1, $15, nG2
	dc.b	$06, nG1, $05, nA1, nC2, $06, nD2, $05, nG2, nD3, nC3, $06
	dc.b	nA2, $05, nG2, nF2, $06
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsAlterNote       $00
	dc.b	nC2, nG1
	smpsAlterNote       $01
	dc.b	nAs1, $06
	smpsAlterNote       $00
	dc.b	nC2, $05, nF2, nAs2, $06, nC3, $05, nAs2, nF2
	smpsAlterNote       $01
	dc.b	nAs1, $06
	smpsAlterNote       $00
	dc.b	nAs2, $05, nAs3, nF3, $06, nC3, $05, nAs2, nF2, nC2, $16, nC3
	dc.b	$05
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nE1, nF1, $06, nG1, $05, nA1
	smpsAlterNote       $01
	dc.b	nAs1, $06
	smpsAlterNote       $00
	dc.b	nC2, $05, nD2, nF2, $06, nG2, $05, nAs2, nC3, nE3, $06, nD1
	dc.b	$05, nF1, nA1, $06, nC2, $05, nA1, nC2, nD2, $06, nD3, $05
	dc.b	nA2, nF2, $06, nD2, $05, nC2, nA1, nF1, $06, nG1, $15, nG2
	dc.b	$05, nG1, nA1, $06, nC2, $05, nD2, nG2, $06, nD3, $05, nC3
	dc.b	nA2, $06, nG2, $05, nF2
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nC2, $06, nG1, $05
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nC2, $06, nF2, $05, nAs2, nC3, nAs2, $06, nF2, $05
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nAs2, $06, nAs3, $05, nF3, nC3, nAs2, $06, nF2, $05, nC2, $15
	dc.b	nC3, $05
	smpsAlterNote       $01
	dc.b	nC1, $06
	smpsAlterNote       $00
	dc.b	nE1, $05, nF1, nG1, $06, nA1, $05
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nC2, nD2, $06, nF2, $05, nG2, nAs2, $06, nC3, $05, nE3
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
	smpsPSGAlterVol     $FD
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
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	dc.b	nF2, $02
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
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FF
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
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $FE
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
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FE
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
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
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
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
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $FE
	dc.b	nF2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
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
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FF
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
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04, nRst, $4D
	smpsStop

; PSG3 Data
BGM_Title_PSG3:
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
	smpsPSGAlterVol     $04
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
	smpsPSGAlterVol     $04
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
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG, nRst, $0F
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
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
	smpsPSGAlterVol     $04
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
	dc.b	nMaxPSG, nRst, $09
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
	dc.b	nMaxPSG, nRst, $09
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
	smpsPSGAlterVol     $04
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
	smpsPSGAlterVol     $04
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
	dc.b	nMaxPSG, nRst, $0F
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $09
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
	smpsPSGAlterVol     $04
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
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG, nRst, $09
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
	dc.b	nMaxPSG, nRst, $0F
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
	smpsPSGAlterVol     $04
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
	smpsPSGAlterVol     $04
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
	dc.b	nMaxPSG, nRst, $0F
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0F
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
	dc.b	nMaxPSG, nRst, $09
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
	dc.b	nMaxPSG, nRst, $0A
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
	smpsPSGAlterVol     $04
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
	dc.b	nMaxPSG, nRst, $09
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
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG, nRst, $7F, $7F, $04
	smpsStop

; DAC Data
BGM_Title_DAC:
	dc.b	dDanceSnare, $05, dDanceHiTom, dDanceHiTom, dDanceMidTom, $06, dDanceMidTom, $0A, dDanceSnare, $0B, dDanceKick, $05
	dc.b	dDanceKick, dDanceSnare, $0B, dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, dDanceCrash, $15
	dc.b	dDanceSnare, $0B, dDanceKick, $15, dDanceKick, $0B, dDanceSnare, $0A, dDanceKick, $15, dDanceKick, $0B
	dc.b	dDanceSnare, dDanceKick, $05, dDanceKick, dDanceKick, $0B, dDanceKick, $0A, dDanceSnare, $15, dDanceKick, $16
	dc.b	dDanceSnare, $0A, dDanceKick, $15, dDanceKick, $0B, dDanceSnare, $0A, dDanceKick, $16, dDanceKick, $05
	dc.b	dDanceKick, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, dDanceSnare, $0B, dDanceKick, dDanceSnare, $05, dDanceSnare
	dc.b	dDanceHiTom, dDanceMidTom, $06, dDanceCrash, $15, dDanceSnare, $0A, dDanceKick, $16, dDanceKick, $0A, dDanceSnare
	dc.b	$0B, dDanceKick, $15, dDanceKick, $0A, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, $06, dDanceKick
	dc.b	$0A, dDanceKick, $0B, dDanceSnare, $15, dDanceKick, dDanceSnare, $0B, dDanceKick, $15, dDanceKick, $0A
	dc.b	dDanceSnare, $0B, dDanceCrash, $15, dDanceCrash, $0B, dDanceSnare, $0A, dDanceCrash, $0B, dDanceSnare, $0A
	dc.b	dDanceCrash, $0B, dDanceHiTom, $05, dDanceSnare, $06, dDanceMidTom, $05, dDanceSnare, dDanceCrash, $7F, nRst
	dc.b	$7F
	smpsStop

BGM_Title_Voices:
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
;	$12, $58, $04, $15, 	$0F, $1A, $1C, $1A, 	$00, $00, $0F, $05
;	$00, $00, $00, $00, 	$0F, $0F, $1F, $FF, 	$22, $00, $08, $05
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $01, $00, $05, $01
	smpsVcCoarseFreq    $05, $04, $08, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1A, $1C, $1A, $0F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $0F, $00, $00
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $01, $00, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $05, $08, $00, $22

;	Voice $02
;	$3D
;	$51, $21, $30, $10, 	$1F, $1F, $1F, $1F, 	$0F, $00, $00, $00
;	$00, $00, $00, $00, 	$1F, $4F, $4F, $4F, 	$10, $00, $00, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $01, $03, $02, $05
	smpsVcCoarseFreq    $00, $00, $01, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $00, $0F
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $04, $04, $04, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $00, $00, $10

;	Voice $03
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

;	Voice $04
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

