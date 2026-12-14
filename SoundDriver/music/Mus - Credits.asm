BGM_Credits_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_Credits_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_Credits_DAC
	smpsHeaderFM        BGM_Credits_FM1,	$00, $00
	smpsHeaderFM        BGM_Credits_FM2,	$00, $00
	smpsHeaderFM        BGM_Credits_FM3,	$00, $00
	smpsHeaderFM        BGM_Credits_FM4,	$00, $00
	smpsHeaderFM        BGM_Credits_FM5,	$00, $00
	smpsHeaderPSG       BGM_Credits_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Credits_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Credits_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_Credits_FM1:
	smpsSetvoice        $00
	smpsAlterVol        $07
	smpsPan             panCenter, $00
	dc.b	nG2, $0A, nD3, $0B, nRst, nF3, nRst, nG3, $16, nF2, $03, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG2, $3C
	smpsAlterNote       $F1
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nC3, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC3, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01
	smpsAlterNote       $00
	dc.b	nG2, $0B, nG2, nC3, nG2, nG3, nG2, $0A, nC3, $0B, nC3, $04
	dc.b	smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $10, nC3, $0B, nAs2, nC3, nA2, nG2, nF2, nG2, $0A

BGM_Credits_Jump05:
	dc.b	nF2, $0B, nF3, nF2, nAs3, nA3, nD3, nF2, nF3, nF2, $0D, nD3
	dc.b	$09, nC3, $0A, nA2, $0B, nAs3, nA3, nG2, nA2, nDs2, nDs3, nDs2
	dc.b	nF2, nAs2, nG2, $0A, nDs2, $0B, nF2, nDs2, nDs3, nDs2, nAs3, nDs2
	dc.b	nAs2, nC3, nF2, $05, nDs2, nD2, $0B, nD3, nD2, nD3, $16, nD2
	dc.b	$0B, nG3, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA3, $06, nAs3, $0B, nA3, nFs3, nD3, $0A, nD2, $0B, nF2, nG2
	dc.b	nA2, nAs2, nG2, nG2, nC3, nG2, nG3, nG2, $0A, nC3, $0B, nC3
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $10, nC3, $0B, nAs2, nC3, nA2, nG2, nF2, nG2, $0A, nF2
	dc.b	$0B, nF3, nF2, nAs3, nA3, nD3, nF2, nF3, nF2, $0D, nD3, $09
	dc.b	nC3, $0A, nA2, $0B, nAs3, nA3, nG2, nA2, nDs2, nDs3, nDs2, nF2
	dc.b	nAs2, nG2, $0A, nDs2, $0B, nF2, nDs2, nDs3, nDs2, nAs3, nDs2, nAs2
	dc.b	nC3, nF2, $05, nDs2, nD2, $0B, nD3, nD2, nD3, $16, nD2, $0B
	dc.b	nG3, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA3, $06, nAs3, $0B, nA3, nFs3, nD3, $0A, nD2, $0B, nF2, nG2
	dc.b	nA2, nAs2, nDs2, nDs3, nDs2, nF2, nAs2, nG2, $0A, nDs2, $0B, nF2
	dc.b	nDs2, nDs3, nDs2, nAs3, nDs2, nAs2, nC3, nF2, $05, nDs2, nD2, $0B
	dc.b	nD3, nD2, nD3, $16, nD2, $0B, nG3, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA3, $06, nAs3, $0B, nA3, nFs3, nD3, $0A, nD2, $0B, nF2, nG2
	dc.b	nA2, nAs2, nG2, nG2, nC3, nG2, nG3, nG2, $0A, nC3, $0B, nC3
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $10, nC3, $0B, nAs2, nC3, nA2, nG2, nF2, nG2, $0A, nF2
	dc.b	$0B, nF3, nF2, nAs3, nA3, nD3, nF2, nF3, nF2, $0D, nD3, $09
	dc.b	nC3, $0A, nA2, $0B, nAs3, nA3, nG2, nA2, nDs2, nDs3, nDs2, nF2
	dc.b	nAs2, nG2, $0A, nDs2, $0B, nF2, nDs2, nDs3, nDs2, nAs3, nDs2, nAs2
	dc.b	nC3, nF2, $05, nDs2, nD2, $0B, nD3, nD2, nD3, $16, nD2, $0B
	dc.b	nG3, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA3, $06, nAs3, $0B, nA3, nFs3, nD3, $0A, nD2, $0B, nF2, nG2
	dc.b	nA2, nAs2, nG2, nG2, nC3, nG2, nG3, nG2, $0A, nC3, $0B, nC3
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $10, nC3, $0B, nAs2, nC3, nA2, nG2, nF2, nG2, $0A, nF2
	dc.b	$0B, nF3, nF2, nAs3, nA3, nD3, nF2, nF3, nF2, nRst, nF2, $0A
	dc.b	nRst, $0B, nF2, nRst, nF2, nRst, nG2, nG2, nC3, nG2, nG3, $0A
	dc.b	nG2, $0B, nG2, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs2, $12, smpsNoAttack, nAs2, $0B, nAs3, nF3, nAs2, nAs3, nA3, nF3, $0A
	dc.b	nDs2, $0B, nDs2, nDs3, nDs2, nDs3, nC3, nDs3
	smpsAlterNote       $FE
	dc.b	nE3, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF3, $13, nF2, $0B, nAs3, $0A, nA3, $0B, nF2, nF3, nF2, nFs2
	dc.b	nG2, nG2, nC3, nG2, nG3, $0A, nG2, $0B, nG2, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs2, $12, smpsNoAttack, nAs2, $0B, nAs3, nF3, nAs2, nAs3, nA3, nF3, $0A
	dc.b	nDs2, $0B, nDs2, nDs3, nDs2, nDs3, nC3, nDs3
	smpsAlterNote       $FE
	dc.b	nE3, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF3, $13, nF2, $0B, nAs3, $0A, nA3, $0B, nF2, nF3, nF2, nFs2
	dc.b	nG2, nG2, nC3, nG2, nG3, $0A, nG2, $0B, nG2, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs2, $12, smpsNoAttack, nAs2, $0B, nAs3, nF3, nAs2, nAs3, nA3, nF3, $0A
	dc.b	nDs2, $0B, nDs2, nDs3, nDs2, nDs3, nC3, nDs3
	smpsAlterNote       $FE
	dc.b	nE3, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF3, $13, nF2, $0B, nAs3, $0A, nA3, $0B, nF2, nF3, nF2, nFs2
	dc.b	nG2, nG2, nC3, nG2, nG3, $0A, nG2, $0B, nG2, nA2, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs2, $12, smpsNoAttack, nAs2, $0B, nAs3, nF3, nAs2, nAs3, nA3, nF3, $0A
	dc.b	nDs2, $0B, nDs2, nDs3, nDs2, nDs3, nC3, nDs3
	smpsAlterNote       $FE
	dc.b	nE3, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF3, $13, nF2, $0B, nAs3, $0A, nA3, $0B, nF2, nF3, nF2, nFs2
	dc.b	nG2, nG2, nG3, nG3, nRst, $0A, nF3, $0B, nRst, nDs3, $62, nF3
	dc.b	$0B, nF3, $16, nRst, $0B, nF2, $62, nF2, $0B, nF2, nFs2, nG2
	dc.b	nG2, nC3, nG2, nG3, $0A, nG2, $0B, nC3, nC3, $04, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $10, nC3, $0B, nAs2, nC3, nA2, nG2, nF2, nG2, $0A
	smpsPan             panCenter, $00
	smpsJump            BGM_Credits_Jump05

; FM2 Data
BGM_Credits_FM2:
	smpsSetvoice        $01
	smpsAlterVol        $10
	smpsPan             panLeft, $00
	dc.b	nD3, $05, nRst, nD3, $0B, nRst, nF3, nRst, nG3, nRst, nG3, $21
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs4
	smpsAlterNote       $1A
	dc.b	nG6, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nGs6, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA6, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nB6, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB6, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC7, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nB6, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA6, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nGs6, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG6, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nCs6, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB5, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nG4
	smpsAlterVol        $02
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nGs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nB2
	smpsSetvoice        $03
	smpsAlterVol        $EC
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	dc.b	nD4, $05, nRst, $06, nC5, $03, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $07, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01
	smpsAlterNote       $00
	dc.b	nAs4, $05, smpsNoAttack, nB4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $04, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nB4, $01, smpsNoAttack, nAs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $08, nA4, $0B, nA4, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $07, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $0A, nF4, $0B, nG4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $04, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, $01

BGM_Credits_Jump04:
	smpsAlterNote       $00
	dc.b	nG5, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $05, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG5, smpsNoAttack, nFs5, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF5, $07, nAs5, $0B, nA5, $0C, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01
	smpsAlterNote       $00
	dc.b	nD5, $16, nF5, $03, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $07, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG5, $01
	smpsAlterNote       $00
	dc.b	nC6, $03, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $06, nC6, $0A, nA5, $0B, nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $07, nA5, $0B, nG5, nA5, $06, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD5, nRst, $0B
	smpsAlterNote       $00
	dc.b	nD5, nRst, nD5, $02, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $13, nG5, $0A, nF5, $0B, nAs5, nA5, nF5, nG5, nA5, $03
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $12, nD6, $0B, nC6, nAs5, $0A, nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $0F, nF5, $0B, nG5, $16, nG5, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $11, nC6, $0B, nAs5, nA5, $02, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $05, nD6, $0A, nC6, $0B, nAs5, nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $04, nF5, $0B, nG5, $0C
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG5, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $04
	smpsAlterVol        $F2
	dc.b	nD4, $05, nRst, $06, nC5, $03, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $07, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01
	smpsAlterNote       $00
	dc.b	nAs4, $05, smpsNoAttack, nB4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $04, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nB4, $01, smpsNoAttack, nAs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $08, nA4, $0B, nA4, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $07, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $0A, nF4, $0B, nG4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $04, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, $01
	smpsAlterNote       $00
	dc.b	nG5, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $05, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG5, smpsNoAttack, nFs5, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF5, $07, nAs5, $0B, nA5, $0C, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01
	smpsAlterNote       $00
	dc.b	nD5, $16, nF5, $03, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $07, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG5, $01
	smpsAlterNote       $00
	dc.b	nC6, $03, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $06, nC6, $0A, nA5, $0B, nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $07, nA5, $0B, nG5, nA5, $06, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD5, nRst, $0B
	smpsAlterNote       $00
	dc.b	nD5, nRst, nD5, $02, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $13, nG5, $0A, nF5, $0B, nAs5, nA5, nF5, nG5, nA5, $03
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $12, nD6, $0B, nC6, nAs5, $0A, nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $0F, nF5, $0B, nG5, $16, nG5, $03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $11, nC6, $0B, nAs5, nA5, $02, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $05, nD6, $0A, nC6, $0B, nAs5, nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $04, nF5, $0B, nG5
	smpsSetvoice        $04
	smpsAlterVol        $FE
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $12, nD5, $05, nRst, $06, nC5, $0B, nRst, nAs4, $15, nG4
	dc.b	$03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $27
	smpsAlterNote       $00
	dc.b	nDs4, $0B, nF4, nG4, nA4, nAs4, $0A, nD5, $16, nC5, $06, nRst
	dc.b	$05, nAs4, $0B, nRst, nA4, nRst, nG4, $16, nG5, $0B, nF5, $0A
	dc.b	nDs5, $0B, nD5, nC5, nAs4, nC5, nF4, $03, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $11, nA4, $05, nRst, $06, nAs4, $0B, nRst, nAs4, $15, nC5
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs5, $02, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $24
	smpsAlterNote       $00
	dc.b	nDs4, $0B, nF4, nG4, nA4, nAs4, $0A, nD5, $16, nC5, $06, nRst
	dc.b	$05, nAs4, $0B, nRst, nA4, nRst, nA4, $16, nAs4, $0B, nRst, $0A
	dc.b	nG4, $37, nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $12, nD5, $05, nRst, $06, nC5, $0B, nRst, nAs4, $15, nG4
	dc.b	$03, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $27
	smpsAlterNote       $00
	dc.b	nDs4, $0B, nF4, nG4, nA4, nAs4, $0A, nD5, $16, nC5, $06, nRst
	dc.b	$05, nAs4, $0B, nRst, nA4, nRst, nG4, $16, nG5, $0B, nF5, $0A
	dc.b	nDs5, $0B, nD5, nC5, nAs4, nC5, nF4, $03, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $11, nA4, $05, nRst, $06, nAs4, $0B, nRst, nAs4, $15, nC5
	dc.b	$04, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs5, $02, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $24
	smpsAlterNote       $00
	dc.b	nDs4, $0B, nF4, nG4, nA4, nAs4, $0A, nA4, $58, nF4, $0B, nRst
	dc.b	nF4, $0A, nRst, $0B, nG4, nRst, nA4, nRst, $21
	smpsSetvoice        $03
	smpsAlterVol        $02
	dc.b	nG5, $0B, nG5, nA5, $0A, nAs5, $0B, nRst, nAs5, $16, nA5, $06
	dc.b	nRst, $05, nA5, $17, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, nRst, $16
	smpsAlterNote       $00
	dc.b	nF5, $0B, nF5, nG5, nAs5, nRst, nB5, $03, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC6, $12
	smpsAlterNote       $00
	dc.b	nAs5, $05, nRst, $06, nAs5, $15, nA5, $0C, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, nRst, $16
	smpsAlterNote       $00
	dc.b	nG5, $0B, nG5, nA5, $0A, nAs5, $0B, nRst, nAs5, $16, nA5, $06
	dc.b	nRst, $05, nA5, $17, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01
	smpsAlterNote       $00
	dc.b	nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $07, nA5, $0B, nF5, nAs5, nA5, nF5, nA5, nC6
	smpsAlterNote       $FE
	dc.b	nE6, $02
	smpsAlterNote       $00
	dc.b	nF6, $09, nDs6, $0B, nD6, $0A, nDs6, $0B, nD6, nC6, nA5, nF5
	dc.b	nRst, $16, nG5, $0B, nG5, nA5, $0A, nAs5, $0B, nRst, nAs5, $16
	dc.b	nA5, $06, nRst, $05, nA5, $17, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, nRst, $16
	smpsAlterNote       $00
	dc.b	nF5, $0B, nF5, nG5, nAs5, nRst, nB5, $03, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC6, $12
	smpsAlterNote       $00
	dc.b	nAs5, $05, nRst, $06, nAs5, $15, nA5, $0C, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, nRst, $16
	smpsAlterNote       $00
	dc.b	nG5, $0B, nG5, nA5, $0A, nAs5, $0B, nRst, nAs5, $16, nA5, $06
	dc.b	nRst, $05, nA5, $17, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA5, $01
	smpsAlterNote       $00
	dc.b	nA5, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $07, nA5, $0B, nF5, nAs5, nA5, nF5, nA5, nC6
	smpsAlterNote       $FE
	dc.b	nE6, $02
	smpsAlterNote       $00
	dc.b	nF6, $14, nDs6, $15, nD6, $16, nC6, $0F
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nAs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nA5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nDs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5
	smpsAlterVol        $02
	dc.b	smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nAs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nDs4
	smpsAlterVol        $02
	dc.b	smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nAs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nGs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG3
	smpsSetvoice        $01
	smpsAlterVol        $F0
	smpsPan             panLeft, $00
	smpsAlterNote       $00
	dc.b	nG1, $05, nRst, $06, nG1, $0B, nRst, $0A, nF1, $0B, nRst, nDs1
	dc.b	$22, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD1, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF1
	smpsAlterNote       $FB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF2, smpsNoAttack, nFs2, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nCs5, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD5
	smpsAlterNote       $00
	dc.b	nC3, $06, nRst, $05, nC3, $21, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE3, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterVol        $08
	dc.b	smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nFs1, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD1, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs0, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF0, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs0, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD0, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nCs0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $07
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nC1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC1, $06
	smpsSetvoice        $03
	smpsAlterVol        $C9
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	dc.b	nD4, $05, nRst, $06, nC5, $03, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $06, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01
	smpsAlterNote       $00
	dc.b	nAs4, $06, smpsNoAttack, nB4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $04, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nB4, $01, smpsNoAttack, nAs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $08, nA4, $0B, nA4, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $07, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $0A, nF4, $0B, nG4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $04, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, $01
	smpsPan             panCenter, $00
	smpsAlterNote       $EA
	smpsJump            BGM_Credits_Jump04

; FM3 Data
BGM_Credits_FM3:
	smpsSetvoice        $01
	smpsAlterVol        $10
	smpsPan             panCenter, $00
	dc.b	nG2, $05, nRst, nG2, $0B, nRst, nAs2, nRst, nC3, nRst, nD3, $21
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nCs4
	smpsAlterNote       $EF
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF5, smpsNoAttack, nE5, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nCs4, nRst, $16, nD3, $0B, nRst, $16, nC3, $0A, nRst, $0B, nC3
	dc.b	nRst, nD3, nRst, nC3, nD3, nC3, nF3, nG3, $0A

BGM_Credits_Jump03:
	dc.b	nRst, $16, nC3, $0B, nRst, $16, nC3, $0B, nRst, nD3, nRst, nC3
	dc.b	nRst, $15, nD3, $0B, nC3, $03, nD3, $08, nC3, $0B, nAs2, nA2
	dc.b	nAs2, nF2, nF2, $36, nA2, $21, nAs2, nC3, $15, nAs2, $21, nAs3
	dc.b	$37, nA3, $0B, nAs3, nA3, $0A, nAs3, $0B, nA3, nAs3, nC4, nD4
	dc.b	nRst, $16, nD3, $0B, nRst, $16, nC3, $0A, nRst, $0B, nC3, nRst
	dc.b	nD3, nRst, nC3, nD3, nC3, nF3, nG3, $0A, nRst, $16, nC3, $0B
	dc.b	nRst, $16, nC3, $0B, nRst, nD3, nRst, nC3, nRst, $15, nD3, $0B
	dc.b	nC3, $03, nD3, $08, nC3, $0B, nAs2, nA2, nAs2, nF2, nF2, $36
	dc.b	nA2, $21, nAs2, nC3, $15, nAs2, $21, nAs3, $37, nA3, $0B, nAs3
	dc.b	nA3, $0A, nAs3, $0B, nA3, nAs3, nC4, nD4, nA2, nAs2, nF2, nF2
	dc.b	$36, nA2, $21, nAs2, nC3, $15, nAs2, $21, nAs3, $37, nA3, $0B
	dc.b	nAs3, nA3, $0A, nAs3, $0B, nA3, nAs3, nC4, nD4, $21, nD3, nC3
	dc.b	$15, nC3, $16, nD3, nC3, $0B, nD3, nC3, nF3, nG3, $20, nC3
	dc.b	$21, nC3, $16, nD3, nC3, $20, nD3, $0B, nC3, $04, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD3, $05, nC3, $0B, nAs2, nA2, nAs2, nF2, nF2, $36, nA2, $21
	dc.b	nAs2, nC3, $15, nAs2, $21, nAs3, $37, nA3, $0B, nAs3, nA3, $0A
	dc.b	nAs3, $0B, nA3, nAs3, nC4, nD4, $21, nD3, nC3, $15, nC3, $16
	dc.b	nD3, nC3, $0B, nD3, nC3, nF3, nG3, $20, nC3, $21, nC3, $16
	dc.b	nD3, $0B, nC3, nRst, nC3, $0A, nRst, $0B, nC3, nRst, nC3, nRst
	dc.b	$21, nD3, $20, nC3, $16, nD3, nD3, $0B, nDs3, nD3, nF3, nDs3
	dc.b	nD3, nDs3, $20, nC3, $21, nAs2, $16, nA2, nAs3, $0B, nA3, $0A
	dc.b	nAs3, $0B, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC4, $06
	smpsAlterNote       $00
	dc.b	nAs3, $0B, nA3, nAs3, $21, nD3, $20, nC3, $16, nD3, nD3, $0B
	dc.b	nDs3, nD3, nF3, nDs3, nD3, nDs3, $20, nC3, $21, nAs2, $16, nA2
	dc.b	nAs3, $0B, nA3, $0A, nAs3, $0B, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC4, $06
	smpsAlterNote       $00
	dc.b	nAs3, $0B, nA3, nAs3, $21, nD3, $20, nC3, $16, nD3, nD3, $0B
	dc.b	nDs3, nD3, nF3, nDs3, nD3, nDs3, $20, nC3, $21, nAs2, $16, nA2
	dc.b	nAs3, $0B, nA3, $0A, nAs3, $0B, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC4, $06
	smpsAlterNote       $00
	dc.b	nAs3, $0B, nA3, nAs3, $21, nD3, $20, nC3, $16, nD3, nD3, $0B
	dc.b	nDs3, nD3, nF3, nDs3, nD3, nDs3, $20, nC3, $21, nAs2, $16, nA2
	dc.b	nAs3, $0B, nA3, $0A, nAs3, $0B, nB3, $03, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC4, $06
	smpsAlterNote       $00
	dc.b	nAs3, $0B, nA3, nAs3, $21, nD3, $05, nRst, $06, nD3, $0B, nRst
	dc.b	$0A, nC3, $0B, nRst, nAs2, $22, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC3
	smpsAlterNote       $E6
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF4, smpsNoAttack, nG4, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA5
	smpsAlterNote       $FF
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC2, $03, nRst, $05
	smpsAlterNote       $00
	dc.b	nC2, $21, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2
	smpsAlterVol        $08
	dc.b	smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nFs0, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nFs0, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs0, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD0, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD0, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nCs0, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC1, $02
	smpsAlterVol        $F8
	smpsAlterNote       $00
	dc.b	nC2, $06, nRst, $05, nC2, $06, nRst, $05
	smpsAlterNote       $06
	dc.b	nCs2, nRst, $1C
	smpsAlterNote       $00
	dc.b	nD3, $0B, nRst, $15, nC3, $0B, nRst, nC3, nRst, nD3, nRst, nC3
	dc.b	nD3, nC3, nF3, nG3, $0A
	smpsPan             panCenter, $00
	smpsJump            BGM_Credits_Jump03

; FM4 Data
BGM_Credits_FM4:
	smpsSetvoice        $01
	smpsAlterVol        $10
	smpsPan             panCenter, $00
	dc.b	nD4, $05, nRst, nD4, $0B, nRst, nF4, nRst, nG4, nRst, nG4, $21
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	nC5
	smpsAlterNote       $00
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs6, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD6, $01
	smpsAlterNote       $FF
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nCs6, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD6, $01
	smpsAlterNote       $FF
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nCs6, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD6, $01
	smpsAlterNote       $00
	dc.b	nG1, $05, nRst, $06, nG1, $05, nRst, $06, nG3, $0B, nG2, $05
	dc.b	nRst, $06, nG1, $05, nRst, $06, nG3, $0A, nG2, $06, nRst, $05
	dc.b	nG1, $06, nRst, $05, nG3, $0B, nG2, $06, nRst, $05, nG1, $06
	dc.b	nRst, $05, nG3, $0B, nG2, $05, nRst, $06, nG1, $05, nRst, $06
	dc.b	nA3, $0B, nAs3, $05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3

BGM_Credits_Jump02:
	smpsAlterNote       $00
	dc.b	nF1, $06, nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $06
	dc.b	nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $05, nRst, $06
	dc.b	nF1, $05, nRst, $06, nF3, $0B, nF2, $05, nRst, $06, nF1, $05
	dc.b	nRst, nF3, $0B, nF2, $06, nRst, $05, nA3, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $07, nA3, $0B, nF3, nDs1, $05, nRst, $06, nDs1, $05, nRst
	dc.b	$06, nDs3, $0B, nDs2, $05, nRst, $06, nDs1, $05, nRst, $06, nDs3
	dc.b	$0A, nDs2, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2
	dc.b	$06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $05, nRst
	dc.b	$06, nDs1, $05, nRst, $06, nDs3, $0B, nF4, $05, nRst, nD1, $06
	dc.b	nRst, $05, nD1, $06, nRst, $05, nD3, $0B, nD2, $06, nRst, $05
	dc.b	nD1, $06, nRst, $05, nD3, $0B, nD2, $05, nRst, $06, nD1, $05
	dc.b	nRst, $06, nD3, $0B, nD2, $05, nRst, $06, nD1, $05, nRst, nD3
	dc.b	$0B, nF3, nG3, nA3, nAs3, nG1, $05, nRst, $06, nG1, $05, nRst
	dc.b	$06, nG3, $0B, nG2, $05, nRst, $06, nG1, $05, nRst, $06, nG3
	dc.b	$0A, nG2, $06, nRst, $05, nG1, $06, nRst, $05, nG3, $0B, nG2
	dc.b	$06, nRst, $05, nG1, $06, nRst, $05, nG3, $0B, nG2, $05, nRst
	dc.b	$06, nG1, $05, nRst, $06, nA3, $0B, nAs3, $05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsAlterNote       $00
	dc.b	nF1, $06, nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $06
	dc.b	nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $05, nRst, $06
	dc.b	nF1, $05, nRst, $06, nF3, $0B, nF2, $05, nRst, $06, nF1, $05
	dc.b	nRst, nF3, $0B, nF2, $06, nRst, $05, nA3, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $07, nA3, $0B, nF3, nDs1, $05, nRst, $06, nDs1, $05, nRst
	dc.b	$06, nDs3, $0B, nDs2, $05, nRst, $06, nDs1, $05, nRst, $06, nDs3
	dc.b	$0A, nDs2, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2
	dc.b	$06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $05, nRst
	dc.b	$06, nDs1, $05, nRst, $06, nDs3, $0B, nF4, $05, nRst, nD1, $06
	dc.b	nRst, $05, nD1, $06, nRst, $05, nD3, $0B, nD2, $06, nRst, $05
	dc.b	nD1, $06, nRst, $05, nD3, $0B, nD2, $05, nRst, $06, nD1, $05
	dc.b	nRst, $06, nD3, $0B, nD2, $05, nRst, $06, nD1, $05, nRst, nD3
	dc.b	$0B, nF3, nG3, nA3, nAs3, nDs1, $05, nRst, $06, nDs1, $05, nRst
	dc.b	$06, nDs3, $0B, nDs2, $05, nRst, $06, nDs1, $05, nRst, $06, nDs3
	dc.b	$0A, nDs2, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2
	dc.b	$06, nRst, $05, nDs1, nRst, $06, nDs3, $0B, nDs2, $05, nRst, $06
	dc.b	nDs1, $05, nRst, $06, nDs3, $0B, nF4, $05, nRst, nD1, $06, nRst
	dc.b	$05, nD1, $06, nRst, $05, nD3, $0B, nD2, $06, nRst, $05, nD1
	dc.b	$06, nRst, $05, nD3, $0B, nD2, $05, nRst, $06, nD1, $05, nRst
	dc.b	$06, nD3, $0B, nD2, $05, nRst, $06, nD1, $05, nRst, nD3, $0B
	dc.b	nF3, nG3, nA3, nAs3, nG1, $05, nRst, $06, nG1, $05, nRst, $06
	dc.b	nG3, $0B, nG2, $05, nRst, $06, nG1, $05, nRst, $06, nG3, $0A
	dc.b	nG2, $06, nRst, $05, nG1, $06, nRst, $05, nG3, $0B, nG2, $06
	dc.b	nRst, $05, nG1, nRst, $06, nG3, $0B, nG2, $05, nRst, $06, nG1
	dc.b	$05, nRst, $06, nA3, $0B, nAs3, $05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsAlterNote       $00
	dc.b	nF1, $06, nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $06
	dc.b	nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $05, nRst, $06
	dc.b	nF1, $05, nRst, $06, nF3, $0B, nF2, $05, nRst, $06, nF1, $05
	dc.b	nRst, nF3, $0B, nF2, $06, nRst, $05, nA3, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $07, nA3, $0B, nF3, nDs1, $05, nRst, $06, nDs1, $05, nRst
	dc.b	$06, nDs3, $0B, nDs2, $05, nRst, $06, nDs1, $05, nRst, $06, nDs3
	dc.b	$0A, nDs2, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2
	dc.b	$06, nRst, $05, nDs1, nRst, $06, nDs3, $0B, nDs2, $05, nRst, $06
	dc.b	nDs1, $05, nRst, $06, nDs3, $0B, nF4, $05, nRst, nD1, $06, nRst
	dc.b	$05, nD1, $06, nRst, $05, nD3, $0B, nD2, $06, nRst, $05, nD1
	dc.b	$06, nRst, $05, nD3, $0B, nD2, $05, nRst, $06, nD1, $05, nRst
	dc.b	$06, nD3, $0B, nD2, $05, nRst, $06, nD1, $05, nRst, nD3, $0B
	dc.b	nF3, nG3, nA3, nAs3, nG1, $05, nRst, $06, nG1, $05, nRst, $06
	dc.b	nG3, $0B, nG2, $05, nRst, $06, nG1, $05, nRst, $06, nG3, $0A
	dc.b	nG2, $06, nRst, $05, nG1, $06, nRst, $05, nG3, $0B, nG2, $06
	dc.b	nRst, $05, nG1, nRst, $06, nG3, $0B, nG2, $05, nRst, $06, nG1
	dc.b	$05, nRst, $06, nA3, $0B, nAs3, $05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsAlterNote       $00
	dc.b	nF1, $06, nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $06
	dc.b	nRst, $05, nF1, $06, nRst, $05, nF3, $0B, nF2, $05, nRst, $06
	dc.b	nF1, $05, nRst, $06, nF3, $0B, nRst, nF3, $0A, nRst, $0B, nF3
	dc.b	nRst, nF3, nRst, nG1, $05, nRst, $06, nG1, $05, nRst, $06, nG3
	dc.b	$0B, nG2, $05, nRst, $06, nG1, $05, nRst, nG3, $0B, nG2, $06
	dc.b	nRst, $05, nAs2, $16, nAs2, $06, nRst, $05, nAs1, nRst, $06, nAs3
	dc.b	$0B, nAs2, $05, nRst, $06, nAs1, $05, nRst, $06, nA3, $0B, nAs3
	dc.b	$05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsAlterNote       $00
	dc.b	nDs1, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $06
	dc.b	nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $05, nRst, $06
	dc.b	nF2, $16, nF2, $05, nRst, $06, nF1, $05, nRst, nF3, $0B, nF2
	dc.b	$06, nRst, $05, nF1, $06, nRst, $05, nDs3, $0B, nF3, $06, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC3, $02
	smpsAlterNote       $00
	dc.b	nG1, $05, nRst, $06, nG1, $05, nRst, $06, nG3, $0B, nG2, $05
	dc.b	nRst, $06, nG1, $05, nRst, nG3, $0B, nG2, $06, nRst, $05, nAs2
	dc.b	$16, nAs2, $06, nRst, $05, nAs1, nRst, $06, nAs3, $0B, nAs2, $05
	dc.b	nRst, $06, nAs1, $05, nRst, $06, nA3, $0B, nAs3, $05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsAlterNote       $00
	dc.b	nDs1, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $06
	dc.b	nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $05, nRst, $06
	dc.b	nF2, $16, nF2, $05, nRst, $06, nF1, $05, nRst, nF3, $0B, nF2
	dc.b	$06, nRst, $05, nF1, $06, nRst, $05, nDs3, $0B, nF3, $06, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC3, $02
	smpsAlterNote       $00
	dc.b	nG1, $05, nRst, $06, nG1, $05, nRst, $06, nG3, $0B, nG2, $05
	dc.b	nRst, $06, nG1, $05, nRst, nG3, $0B, nG2, $06, nRst, $05, nAs2
	dc.b	$16, nAs2, $06, nRst, $05, nAs1, nRst, $06, nAs3, $0B, nAs2, $05
	dc.b	nRst, $06, nAs1, $05, nRst, $06, nA3, $0B, nAs3, $05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsAlterNote       $00
	dc.b	nDs1, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $06
	dc.b	nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $05, nRst, $06
	dc.b	nF2, $16, nF2, $05, nRst, $06, nF1, $05, nRst, nF3, $0B, nF2
	dc.b	$06, nRst, $05, nF1, $06, nRst, $05, nDs3, $0B, nF3, $06, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC3, $02
	smpsAlterNote       $00
	dc.b	nG1, $05, nRst, $06, nG1, $05, nRst, $06, nG3, $0B, nG2, $05
	dc.b	nRst, $06, nG1, $05, nRst, nG3, $0B, nG2, $06, nRst, $05, nAs2
	dc.b	$16, nAs2, $06, nRst, $05, nAs1, nRst, $06, nAs3, $0B, nAs2, $05
	dc.b	nRst, $06, nAs1, $05, nRst, $06, nA3, $0B, nAs3, $05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsAlterNote       $00
	dc.b	nDs1, $06, nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $06
	dc.b	nRst, $05, nDs1, $06, nRst, $05, nDs3, $0B, nDs2, $05, nRst, $06
	dc.b	nF2, $16, nF2, $05, nRst, $06, nF1, $05, nRst, nF3, $0B, nF2
	dc.b	$06, nRst, $05, nF1, $06, nRst, $05, nDs3, $0B, nF3, $05, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC3, $02
	smpsAlterNote       $00
	dc.b	nG1, $16, nG2, $05, nRst, $06, nG2, $0B, nRst, $0A, nF2, $0B
	dc.b	nRst, nDs2, $22, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nA2
	smpsAlterNote       $01
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs1, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nFs0, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs0
	smpsAlterNote       $00
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $03, nRst, $05, smpsNoAttack, nF2, $22, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs2
	smpsAlterVol        $08
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nGs1, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG1, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF1, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE1, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD1, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nGs0, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG0, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF0, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE0, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE0, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE0, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs0, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD0, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD0, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nCs0, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC0, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC1, $02
	smpsAlterVol        $F8
	smpsAlterNote       $00
	dc.b	nF2, $06, nRst, $05, nF2, $06, nRst, $05, nFs2, nRst, $06, nG1
	dc.b	$05, nRst, $06, nG1, $05, nRst, $06, nG3, $0B, nG2, $05, nRst
	dc.b	$06, nG1, $05, nRst, nG3, $0B, nG2, $06, nRst, $05, nG1, $06
	dc.b	nRst, $05, nG3, $0B, nG2, $06, nRst, $05, nG1, nRst, $06, nG3
	dc.b	$0B, nG2, $05, nRst, $06, nG1, $05, nRst, $06, nA3, $0B, nAs3
	dc.b	$05, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs3
	smpsPan             panCenter, $00
	smpsAlterNote       $1B
	smpsJump            BGM_Credits_Jump02

; FM5 Data
BGM_Credits_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $7F, $2F
	smpsSetvoice        $02
	smpsAlterVol        $13
	smpsPan             panRight, $00
	dc.b	nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0A
	smpsPan             panLeft, $00
	dc.b	nG5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nG5
	smpsPan             panRight, $00
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $04
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0A

BGM_Credits_Jump01:
	smpsPan             panRight, $00
	dc.b	nC5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nC5
	smpsPan             panLeft, $00
	dc.b	nD5
	smpsPan             panCenter, $00
	dc.b	nC5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5
	smpsPan             panCenter, $00
	dc.b	nAs4
	smpsPan             panLeft, $00
	dc.b	nA4
	smpsPan             panCenter, $00
	dc.b	nAs4
	smpsPan             panRight, $00
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG4, $07
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	dc.b	nF4, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $0A
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF4, $0B
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panRight, $00
	dc.b	nDs4
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nDs4
	smpsPan             panLeft, $00
	dc.b	nA4
	smpsPan             panCenter, $00
	dc.b	nAs4
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nAs4
	smpsPan             panCenter, $00
	dc.b	nG5, $0A
	smpsPan             panLeft, $00
	dc.b	nF5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panCenter, $00
	dc.b	nF5
	smpsPan             panLeft, $00
	dc.b	nG5
	smpsPan             panCenter, $00
	dc.b	nA5, $0A
	smpsPan             panRight, $00
	dc.b	nAs5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nAs5
	smpsPan             panLeft, $00
	dc.b	nC6
	smpsPan             panCenter, $00
	dc.b	nAs5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nAs5
	smpsPan             panCenter, $00
	dc.b	nA5
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA5
	smpsPan             panCenter, $00
	dc.b	nG5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG5
	smpsPan             panCenter, $00
	dc.b	nA5, $05, nRst, $06
	smpsPan             panLeft, $00
	dc.b	nA5, $0A
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panRight, $00
	dc.b	nD5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0A
	smpsPan             panLeft, $00
	dc.b	nG5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nG5
	smpsPan             panRight, $00
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $04
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0A
	smpsPan             panRight, $00
	dc.b	nC5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nC5
	smpsPan             panLeft, $00
	dc.b	nD5
	smpsPan             panCenter, $00
	dc.b	nC5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5
	smpsPan             panCenter, $00
	dc.b	nAs4
	smpsPan             panLeft, $00
	dc.b	nA4
	smpsPan             panCenter, $00
	dc.b	nAs4
	smpsPan             panRight, $00
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG4, $07
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	dc.b	nF4, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $0A
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF4, $0B
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF4
	smpsPan             panRight, $00
	dc.b	nDs4
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nDs4
	smpsPan             panLeft, $00
	dc.b	nA4
	smpsPan             panCenter, $00
	dc.b	nAs4
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nAs4
	smpsPan             panCenter, $00
	dc.b	nG5, $0A
	smpsPan             panLeft, $00
	dc.b	nF5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF5
	smpsPan             panCenter, $00
	dc.b	nF5
	smpsPan             panLeft, $00
	dc.b	nG5
	smpsPan             panCenter, $00
	dc.b	nA5, $0A
	smpsPan             panRight, $00
	dc.b	nAs5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nAs5
	smpsPan             panLeft, $00
	dc.b	nC6
	smpsPan             panCenter, $00
	dc.b	nAs5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nAs5
	smpsPan             panCenter, $00
	dc.b	nA5
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA5
	smpsPan             panCenter, $00
	dc.b	nG5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG5
	smpsPan             panCenter, $00
	dc.b	nA5, $05, nRst, $06
	smpsPan             panLeft, $00
	dc.b	nA5, $0A
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nA5, $0B
	smpsPan             panRight, $00
	dc.b	nRst, $7F, $2F
	smpsSetvoice        $04
	smpsAlterVol        $FD
	dc.b	nAs4, $16, nC5, $06, nRst, $05, nD5, $0B, nRst, nC5, nRst, nD5
	dc.b	$62, nRst, $78, nF4, $36, nF4, $16, nF4, $06, nRst, $05, nF4
	dc.b	$0B, nRst, nF4, nRst, nF4, $62, nRst, $7F, $2F, nAs4, $16, nC5
	dc.b	$06, nRst, $05, nD5, $0B, nRst, nC5, nRst, nD5, $62, nRst, $78
	dc.b	nF4, $36, nF4, $58, nC5, $0B, nRst, nC5, $0A, nRst, $0B, nD5
	dc.b	nRst, nDs5, nRst
	smpsSetvoice        $01
	dc.b	nG2, $4C, nAs1, $62, nDs2, $4D, nF1, $62, nG2, $4C, nAs1, $62
	dc.b	nDs2, $4D, nF1, $62, nG2, $4C, nAs1, $62, nDs2, $4D, nF1, $62
	dc.b	nG2, $4C, nAs1, $62, nDs2, $4D, nF1, $62, nG2, $16, nD2, $05
	dc.b	nRst, $06, nD2, $0B, nRst, $0A, nC2, $0B, nRst, nAs1, $22, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC2
	smpsAlterNote       $E6
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs5, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF5, smpsNoAttack, nG5, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nGs5, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB5, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nB5, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs6, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE6, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG6, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG6, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nGs6, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA6
	smpsAlterNote       $00
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF3, $03, nRst, $05, smpsNoAttack, nF3, $22, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF3, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs3
	smpsAlterVol        $08
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF3, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE3, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE3, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE3, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs3, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD3, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nCs3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC3, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nB2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nGs1, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG1, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF1, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE1, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE1, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD1, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB0, $07
	smpsSetvoice        $02
	smpsAlterVol        $E1
	smpsAlterNote       $00
	dc.b	nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5, $0A
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panLeft, $00
	dc.b	nG5
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nG5
	smpsPan             panRight, $00
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $04
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD5, $0B
	smpsPan             panCenter, $00
	dc.b	smpsNoAttack, nD5, $0A
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_Credits_Jump01

; PSG1 Data
BGM_Credits_PSG1:
	dc.b	nRst, $7F, $50
	smpsPSGAlterVol     $03
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $3F
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03

BGM_Credits_Jump08:
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $FB
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $FA
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $08
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $FD
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $05
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $13
	smpsPSGAlterVol     $F9
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $13
	smpsPSGAlterVol     $F9
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $09
	smpsPSGAlterVol     $F9
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $05
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $FB
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $3F
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $FB
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $FA
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $08
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $FD
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $05
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $13
	smpsPSGAlterVol     $F9
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $14
	smpsPSGAlterVol     $F9
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $09
	smpsPSGAlterVol     $F9
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $05
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $FB
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $08
	smpsPSGAlterVol     $F9
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $FD
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $05
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $13
	smpsPSGAlterVol     $F9
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $14
	smpsPSGAlterVol     $F9
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $09
	smpsPSGAlterVol     $F9
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $05
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $FB
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $3F
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $FB
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $FA
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $08
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $FD
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $05
	smpsPSGAlterVol     $01
	dc.b	nDs1, $04
	smpsPSGAlterVol     $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $13
	smpsPSGAlterVol     $F9
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $14
	smpsPSGAlterVol     $F9
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $09
	smpsPSGAlterVol     $F9
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $05
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $FB
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $3F
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $13
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $1E, nRst, $62
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $F9
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $F9
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $F9
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $F9
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $04
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $7F, $7F, $72
	smpsPSGAlterVol     $F9
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $3F
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FF
	smpsJump            BGM_Credits_Jump08

; PSG2 Data
BGM_Credits_PSG2:
	dc.b	nRst, $7F, $2F
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nG0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $28
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $29
	smpsPSGAlterVol     $F9
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $04

BGM_Credits_Jump07:
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $1F
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	dc.b	nDs0, $02
	smpsPSGAlterVol     $01
	dc.b	nDs0, $03
	smpsPSGAlterVol     $01
	dc.b	nDs0, $04
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0, $1E
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $1E
	smpsPSGAlterVol     $F9
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FD
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nD0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $01
	smpsPSGAlterVol     $FA
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $05
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $08
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $08
	smpsPSGAlterVol     $F9
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nG0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $28
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $29
	smpsPSGAlterVol     $F9
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $14
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	dc.b	nDs0, $02
	smpsPSGAlterVol     $01
	dc.b	nDs0, $03
	smpsPSGAlterVol     $01
	dc.b	nDs0, $04
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0, $1E
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $1E
	smpsPSGAlterVol     $F9
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FD
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nD0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $01
	smpsPSGAlterVol     $FA
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $05
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $08
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $08
	smpsPSGAlterVol     $F9
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nDs0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs0, $1E
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $1E
	smpsPSGAlterVol     $F9
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FD
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nD0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $01
	smpsPSGAlterVol     $FA
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $05
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $08
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $08
	smpsPSGAlterVol     $F9
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nG0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $28
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $29
	smpsPSGAlterVol     $F9
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $14
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $FA
	dc.b	nDs0, $02
	smpsPSGAlterVol     $01
	dc.b	nDs0, $03
	smpsPSGAlterVol     $01
	dc.b	nDs0, $04
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0
	smpsPSGAlterVol     $01
	dc.b	nDs0, $1E
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $1E
	smpsPSGAlterVol     $F9
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $08
	smpsPSGAlterVol     $F9
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FD
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nD0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD0, $01
	smpsPSGAlterVol     $FA
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $05
	smpsPSGAlterVol     $01
	dc.b	nC1, $03
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $08
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $08
	smpsPSGAlterVol     $F9
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $03
	smpsPSGAlterVol     $01
	dc.b	nD1, $05
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nG0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $28
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $29
	smpsPSGAlterVol     $F9
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nF0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF0, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01, nRst, $57
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $08
	smpsPSGAlterVol     $F9
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $FC
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $09
	smpsPSGAlterVol     $F9
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $08
	smpsPSGAlterVol     $F9
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $FC
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $09
	smpsPSGAlterVol     $F9
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $08
	smpsPSGAlterVol     $F9
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $FC
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $09
	smpsPSGAlterVol     $F9
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $FA
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $08
	smpsPSGAlterVol     $F9
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $05
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FB
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $FC
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $09
	smpsPSGAlterVol     $F9
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FD
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $FC
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $03
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $7F, $7F, $5C
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nG0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nG0, $29
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $29
	smpsPSGAlterVol     $F9
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $FA
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $01
	dc.b	nG1, $04
	smpsPSGAlterVol     $FF
	smpsJump            BGM_Credits_Jump07

; PSG3 Data
BGM_Credits_PSG3:
	dc.b	nRst, $0A
	smpsPSGAlterVol     $03
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $19
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $4F
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG

BGM_Credits_Jump06:
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $5A
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $18
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FE
	smpsJump            BGM_Credits_Jump06

; DAC Data
BGM_Credits_DAC:
	dc.b	dDanceCrash, $15, dDanceSnare, $0B, dDanceCrash, $16, dDanceCrash, dDanceCrash, $41, dDanceKick, $0B, dDanceSnare
	dc.b	dDanceKick, dDanceCrash, $16, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $0A, dDanceSnare, $16, dDanceKick
	dc.b	$0B, dDanceKick, dDanceSnare, dDanceKick, $16, dDanceKick, $0B, dDanceSnare, $15

BGM_Credits_Jump00:
	dc.b	dDanceKick, $0B, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $21, dDanceKick, $0B, dDanceSnare, dDanceKick
	dc.b	dDanceSnare, dDanceKick, dDanceSnare, $0A, dDanceKick, $0B, dDanceSnare, $06, dDanceSnare, $05, dDanceKick, $06
	dc.b	dDanceKick, $05, dDanceSnare, $0B, dDanceSnare, $06, dDanceSnare, $05, dDanceCrash, $16, dDanceSnare, $21
	dc.b	dDanceKick, $05, dDanceKick, dDanceSnare, $0B, dDanceKick, dDanceKick, dDanceKick, dDanceSnare, dDanceKick, dDanceKick, dDanceSnare
	dc.b	dDanceKick, dDanceSnare, $0A, dDanceCrash, $16, dDanceSnare, $0B, dDanceKick, $06, dDanceSnare, $10, dDanceKick
	dc.b	$05, dDanceKick, $06, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B, dDanceKick
	dc.b	$05, dDanceKick, $06, dDanceSnare, $0A, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $0B, dDanceKick
	dc.b	$06, dDanceKick, $05, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $05, dDanceCrash
	dc.b	$16, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $0A, dDanceSnare, $16, dDanceKick, $0B, dDanceKick
	dc.b	dDanceSnare, dDanceKick, $16, dDanceKick, $0B, dDanceSnare, $15, dDanceKick, $0B, dDanceKick, $06, dDanceKick
	dc.b	$05, dDanceSnare, $21, dDanceKick, $0B, dDanceSnare, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare, $0A, dDanceKick
	dc.b	$0B, dDanceSnare, $06, dDanceSnare, $05, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $0B, dDanceSnare
	dc.b	$06, dDanceSnare, $05, dDanceCrash, $16, dDanceSnare, $21, dDanceKick, $05, dDanceKick, dDanceSnare, $0B
	dc.b	dDanceKick, dDanceKick, dDanceKick, dDanceSnare, dDanceKick, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare, $0A, dDanceCrash, $16
	dc.b	dDanceSnare, $0B, dDanceKick, $06, dDanceSnare, $10, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B
	dc.b	dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0A
	dc.b	dDanceKick, $06, dDanceKick, $05, dDanceSnare, $0B, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $06
	dc.b	dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $05, dDanceCrash, $16, dDanceSnare, $21, dDanceKick, $05
	dc.b	dDanceKick, dDanceSnare, $0B, dDanceKick, dDanceKick, dDanceKick, dDanceSnare, dDanceKick, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare
	dc.b	$0A, dDanceCrash, $16, dDanceSnare, $0B, dDanceKick, $06, dDanceSnare, $10, dDanceKick, $05, dDanceKick
	dc.b	$06, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B, dDanceKick, $05, dDanceKick
	dc.b	$06, dDanceSnare, $0A, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $0B, dDanceKick, $06, dDanceKick
	dc.b	$05, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $05, dDanceCrash, $16, dDanceSnare
	dc.b	$0B, dDanceKick, $16, dDanceKick, $0A, dDanceSnare, $16, dDanceKick, $0B, dDanceKick, dDanceSnare, dDanceKick
	dc.b	$16, dDanceKick, $0B, dDanceSnare, $15, dDanceKick, $0B, dDanceKick, $06, dDanceKick, $05, dDanceSnare
	dc.b	$21, dDanceKick, $0B, dDanceSnare, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare, $0A, dDanceKick, $0B, dDanceSnare
	dc.b	$06, dDanceSnare, $05, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $0B, dDanceSnare, $06, dDanceSnare
	dc.b	$05, dDanceCrash, $16, dDanceSnare, $21, dDanceKick, $05, dDanceKick, dDanceSnare, $0B, dDanceKick, dDanceKick
	dc.b	dDanceKick, dDanceSnare, dDanceKick, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare, $0A, dDanceCrash, $16, dDanceSnare, $0B
	dc.b	dDanceKick, $06, dDanceSnare, $10, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B, dDanceKick, $05
	dc.b	dDanceKick, $06, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0A, dDanceKick, $06
	dc.b	dDanceKick, $05, dDanceSnare, $0B, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $06, dDanceSnare, $05
	dc.b	dDanceSnare, $06, dDanceSnare, $05, dDanceCrash, $16, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $0A
	dc.b	dDanceSnare, $16, dDanceKick, $0B, dDanceKick, dDanceSnare, dDanceKick, $16, dDanceKick, $0B, dDanceSnare, $15
	dc.b	dDanceKick, $0B, dDanceKick, $06, dDanceKick, $05, dDanceSnare, $21, dDanceKick, $0B, dDanceSnare, dDanceKick
	dc.b	dDanceSnare, $16, dDanceSnare, $15, dDanceSnare, $16, dDanceSnare, dDanceCrash, dDanceSnare, $10, dDanceSnare, $06
	dc.b	dDanceKick, $0A, dDanceKick, $0B, dDanceSnare, dDanceCrash, $21, dDanceSnare, $10, dDanceSnare, $06, dDanceKick
	dc.b	$0B, dDanceKick, dDanceSnare, $15, dDanceCrash, $16, dDanceSnare, $11, dDanceSnare, $05, dDanceKick, $0B
	dc.b	dDanceKick, dDanceSnare, dDanceCrash, $21, dDanceSnare, $10, dDanceSnare, $05, dDanceKick, $0B, dDanceKick, dDanceSnare
	dc.b	dDanceKick, $06, dDanceSnare, $05, dDanceCrash, $16, dDanceSnare, $10, dDanceSnare, $06, dDanceKick, $0A
	dc.b	dDanceKick, $0B, dDanceSnare, dDanceCrash, $21, dDanceSnare, $10, dDanceSnare, $06, dDanceKick, $0B, dDanceKick
	dc.b	dDanceSnare, $15, dDanceCrash, $16, dDanceSnare, $11, dDanceSnare, $05, dDanceKick, $0B, dDanceKick, dDanceSnare
	dc.b	dDanceCrash, $21, dDanceSnare, $10, dDanceSnare, $05, dDanceKick, $0B, dDanceKick, dDanceSnare, dDanceKick, $06
	dc.b	dDanceSnare, $05, dDanceCrash, $16, dDanceSnare, $10, dDanceSnare, $06, dDanceKick, $0A, dDanceKick, $0B
	dc.b	dDanceSnare, dDanceCrash, $21, dDanceSnare, $10, dDanceSnare, $06, dDanceKick, $0B, dDanceKick, dDanceSnare, $15
	dc.b	dDanceCrash, $16, dDanceSnare, $11, dDanceSnare, $05, dDanceKick, $0B, dDanceKick, dDanceSnare, dDanceCrash, $21
	dc.b	dDanceSnare, $10, dDanceSnare, $05, dDanceKick, $0B, dDanceKick, dDanceSnare, dDanceKick, $06, dDanceSnare, $05
	dc.b	dDanceCrash, $16, dDanceSnare, $10, dDanceSnare, $06, dDanceKick, $0A, dDanceKick, $0B, dDanceSnare, dDanceCrash
	dc.b	$21, dDanceSnare, $10, dDanceSnare, $06, dDanceKick, $0B, dDanceKick, dDanceSnare, $15, dDanceCrash, $16
	dc.b	dDanceSnare, $11, dDanceSnare, $05, dDanceKick, $0B, dDanceKick, dDanceSnare, dDanceCrash, $21, dDanceSnare, $10
	dc.b	dDanceSnare, $05, dDanceKick, $0B, dDanceKick, dDanceSnare, dDanceKick, $05, dDanceSnare, $06, dDanceCrash, $16
	dc.b	dDanceSnare, $0B, dDanceKick, dDanceKick, $0A, dDanceSnare, $0B, dDanceKick, dDanceCrash, $2C, dDanceKick, $0B
	dc.b	dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06, dDanceKick, $05, dDanceKick, $06
	dc.b	dDanceKick, $05, dDanceKick, dDanceCrash, $0B, dDanceCrash, $4A, dDanceKick, $03, dDanceSnare, $0B, dDanceKick
	dc.b	dDanceKick, $0A, dDanceSnare, $0B, dDanceKick, dDanceKick, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, dDanceSnare
	dc.b	$06, dDanceCrash, $16, dDanceSnare, $0B, dDanceKick, $15, dDanceKick, $0B, dDanceSnare, $16, dDanceKick
	dc.b	$0B, dDanceKick, dDanceSnare, dDanceKick, $16, dDanceKick, $0B, dDanceSnare, $15
	smpsJump            BGM_Credits_Jump00

BGM_Credits_Voices:
;	Voice $00
;	$3C
;	$00, $00, $00, $00, 	$1F, $1F, $1F, $1F, 	$1F, $09, $00, $1F
;	$03, $00, $00, $00, 	$0F, $FF, $FF, $0F, 	$23, $00, $20, $0C
	smpsVcAlgorithm     $04
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $00, $00, $00, $00
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $1F, $00, $09, $1F
	smpsVcDecayRate2    $00, $00, $00, $03
	smpsVcDecayLevel    $00, $0F, $0F, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $0C, $20, $00, $23

;	Voice $01
;	$28
;	$03, $0F, $07, $11, 	$1F, $12, $1F, $1F, 	$04, $01, $04, $0C
;	$00, $00, $00, $00, 	$10, $08, $10, $09, 	$0C, $19, $17, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $01, $00, $00, $00
	smpsVcCoarseFreq    $01, $07, $0F, $03
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $12, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0C, $04, $01, $04
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $00, $01
	smpsVcReleaseRate   $09, $00, $08, $00
	smpsVcTotalLevel    $00, $17, $19, $0C

;	Voice $02
;	$34
;	$33, $01, $7E, $74, 	$5B, $9F, $5F, $1F, 	$04, $07, $07, $08
;	$00, $00, $00, $00, 	$F6, $F7, $E4, $F7, 	$23, $00, $29, $07
	smpsVcAlgorithm     $04
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $00, $03
	smpsVcCoarseFreq    $04, $0E, $01, $03
	smpsVcRateScale     $00, $01, $02, $01
	smpsVcAttackRate    $1F, $1F, $1F, $1B
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $07, $07, $04
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $0E, $0F, $0F
	smpsVcReleaseRate   $07, $04, $07, $06
	smpsVcTotalLevel    $07, $29, $00, $23

;	Voice $03
;	$28
;	$03, $23, $30, $00, 	$CD, $CD, $1F, $1F, 	$14, $05, $01, $01
;	$00, $01, $00, $1D, 	$11, $21, $10, $FB, 	$12, $1B, $12, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $03, $02, $00
	smpsVcCoarseFreq    $00, $00, $03, $03
	smpsVcRateScale     $00, $00, $03, $03
	smpsVcAttackRate    $1F, $1F, $0D, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $01, $01, $05, $14
	smpsVcDecayRate2    $1D, $00, $01, $00
	smpsVcDecayLevel    $0F, $01, $02, $01
	smpsVcReleaseRate   $0B, $00, $01, $01
	smpsVcTotalLevel    $00, $12, $1B, $12

;	Voice $04
;	$3A
;	$01, $07, $01, $01, 	$90, $8E, $9F, $53, 	$07, $0E, $0E, $03
;	$00, $00, $00, $00, 	$1F, $FF, $1F, $0F, 	$18, $18, $38, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $1F, $0E, $10
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $07
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $38, $18, $18

