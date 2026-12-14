BGM_Special_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_Special_Voices
	smpsHeaderChan      $07, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_Special_DAC,	$00, $F2
	smpsHeaderFM        BGM_Special_FM1,	$00, $00
	smpsHeaderFM        BGM_Special_FM2,	$00, $00
	smpsHeaderFM        BGM_Special_FM3,	$00, $00
	smpsHeaderFM        BGM_Special_FM4,	$00, $00
	smpsHeaderFM        BGM_Special_FM5,	$00, $00
	smpsHeaderFM        BGM_Special_FM6,	$00, $00
	smpsHeaderPSG       BGM_Special_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Special_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_Special_PSG3,	$00, $00, $00, $00

; DAC Data
BGM_Special_DAC:
	smpsStop

; FM1 Data
BGM_Special_FM1:
	smpsSetvoice        $00
	smpsPan             panCenter, $00
	dc.b	nD3, $56, nCs3, nB2, $57, nA2, $1D, nB2, $1C, nCs3, $1D

BGM_Special_Jump05:
	dc.b	nD3, $57, nCs3, $56, nD3, $1D, nCs3, nB2, $1C, nA2, $1D, nA3
	dc.b	nA2, nD3, $56, nCs3, $57, nB2, $56, nA2, $1D, nB2, nCs3, $1C
	dc.b	nD3, $57, nCs3, $56, nD3, $1D, nCs3, nB2, nA2, $1C, nA3, $1D
	dc.b	nA2, nG2, $56, nG2, $57, nA2, $56, nE3, $1D, nCs3, nA2, nG2
	dc.b	$56, nG2, $3A, nD3, $1C, nB2, $3A, nA3, $1D, nE3, $39
	smpsAlterNote       $11
	dc.b	nD3, $02, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD3, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nCs3, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC3, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC3, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs2, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs2, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, $01
	smpsAlterNote       $00
	dc.b	nD3, $57, nCs3, $56, nB2, nA2, $1D, nB2, nCs3
	smpsPan             panCenter, $00
	smpsJump            BGM_Special_Jump05

; FM2 Data
BGM_Special_FM2:
	smpsSetvoice        $01
	smpsAlterVol        $1B
	smpsPan             panLeft, $00
	smpsAlterNote       $02
	dc.b	nCs6, $0E, nCs6, nA5, $1D
	smpsAlterNote       $03
	dc.b	nFs5, nB5, $0E, nB5, $0F
	smpsAlterNote       $02
	dc.b	nGs5, $1D, nE5, $1C, nA5, $0F, nA5, $0E
	smpsAlterNote       $03
	dc.b	nFs5, $1D
	smpsAlterNote       $01
	dc.b	nD5
	smpsAlterNote       $02
	dc.b	nE5, nGs5, $39

BGM_Special_Jump04:
	dc.b	nCs6, $0F, nCs6, $0E, nA5, $1D
	smpsAlterNote       $03
	dc.b	nFs5, nB5, $0E, nB5
	smpsAlterNote       $02
	dc.b	nGs5, $1D, nE5, nA5, $3A
	smpsAlterNote       $03
	dc.b	nFs5, $1C
	smpsAlterNote       $02
	dc.b	nA5, $57, nCs6, $0E, nCs6, $0F, nA5, $1C
	smpsAlterNote       $03
	dc.b	nFs5, $1D, nB5, $0F, nB5, $0E
	smpsAlterNote       $02
	dc.b	nGs5, $1D, nE5, nA5, $0E, nA5
	smpsAlterNote       $03
	dc.b	nFs5, $1D
	smpsAlterNote       $01
	dc.b	nD5
	smpsAlterNote       $02
	dc.b	nE5, nGs5, $39, nCs6, $0F, nCs6, $0E, nA5, $1D
	smpsAlterNote       $03
	dc.b	nFs5, nB5, $0E, nB5, $0F
	smpsAlterNote       $02
	dc.b	nGs5, $1C, nE5, $1D, nA5, $3A
	smpsAlterNote       $03
	dc.b	nFs5, $1D
	smpsAlterNote       $02
	dc.b	nA5, $56, nRst, $1D
	smpsSetvoice        $03
	smpsAlterVol        $F8
	smpsAlterNote       $03
	dc.b	nB4
	smpsAlterNote       $02
	dc.b	nCs5, $1C
	smpsAlterNote       $01
	dc.b	nD5, $1D
	smpsAlterNote       $02
	dc.b	nCs5
	smpsAlterNote       $01
	dc.b	nD5
	smpsAlterNote       $00
	dc.b	nDs5, $05, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE5, $33, nCs5, $1D, nGs4, $05, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA4, $18, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA4, $02, nRst, $1C
	smpsAlterNote       $03
	dc.b	nB4, $1D
	smpsAlterNote       $02
	dc.b	nCs5
	smpsAlterNote       $01
	dc.b	nD5
	smpsAlterNote       $02
	dc.b	nCs5
	smpsAlterNote       $01
	dc.b	nD5, $1C
	smpsAlterNote       $00
	dc.b	nDs5, $05, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE5, $34
	smpsAlterNote       $03
	dc.b	nFs5, $1D
	smpsAlterNote       $00
	dc.b	nDs5, $05, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE5, $18, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE5, $03, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE5, $03, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs5
	smpsSetvoice        $01
	smpsAlterVol        $08
	smpsAlterNote       $02
	dc.b	nCs6, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs6, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs6, $0A, smpsNoAttack, nCs6, $0E, nA5, $1D
	smpsAlterNote       $03
	dc.b	nFs5, nB5, $0E, nB5
	smpsAlterNote       $02
	dc.b	nGs5, $1D, nE5, nA5, $0E, nA5, $0F
	smpsAlterNote       $03
	dc.b	nFs5, $1D
	smpsAlterNote       $01
	dc.b	nD5, $1C
	smpsAlterNote       $02
	dc.b	nE5, $1D, nGs5, $3A
	smpsPan             panLeft, $00
	smpsJump            BGM_Special_Jump04

; FM3 Data
BGM_Special_FM3:
	smpsSetvoice        $02
	smpsAlterVol        $13
	smpsPan             panCenter, $00
	dc.b	nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $E3
	dc.b	nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $E3
	dc.b	nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $03
	smpsAlterVol        $E3
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $03
	smpsAlterVol        $E3
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $E3
	dc.b	nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $EF
	dc.b	nGs2, $1D
	smpsAlterVol        $FB
	dc.b	nA2, $1C
	smpsAlterVol        $FA
	dc.b	nB2, $14, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA2, $02, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nGs2, $01

BGM_Special_Jump03:
	smpsAlterVol        $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $E3
	dc.b	nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $E3
	dc.b	nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $E3
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $EA
	dc.b	nD2, $2B
	smpsAlterVol        $FC
	dc.b	nE2, $0F
	smpsAlterVol        $FE
	dc.b	nD2, $1C
	smpsAlterVol        $0B
	dc.b	nCs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $09
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $05, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC2, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs1, $02, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs1, $01
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $03
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $E3
	dc.b	nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $E3
	dc.b	nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $E3
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $03
	smpsAlterVol        $E3
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $03
	smpsAlterVol        $E3
	dc.b	nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $E3
	dc.b	nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $EF
	dc.b	nGs2, $1D
	smpsAlterVol        $FB
	dc.b	nA2
	smpsAlterVol        $FA
	dc.b	nB2, $13, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nA2, $02, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nGs2, $01
	smpsAlterVol        $FF
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $E3
	dc.b	nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $03
	smpsAlterVol        $E3
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $E3
	dc.b	nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $EA
	dc.b	nD2, $2B
	smpsAlterVol        $FC
	dc.b	nE2, $0F
	smpsAlterVol        $FE
	dc.b	nD2, $1D
	smpsAlterVol        $0B
	dc.b	nCs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nCs2, $04, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC2, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nAs1, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs1, $01
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $03
	smpsAlterVol        $E3
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $03
	smpsAlterVol        $E3
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $E3
	dc.b	nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $E3
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $E3
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $03
	smpsAlterVol        $E3
	dc.b	nA1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $03
	smpsAlterVol        $E3
	dc.b	nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $E3
	dc.b	nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $EF
	dc.b	nE1, $1D
	smpsAlterVol        $FB
	dc.b	nCs2
	smpsAlterVol        $FA
	dc.b	nCs2
	smpsAlterVol        $FF
	dc.b	nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nG1, $02
	smpsAlterVol        $E3
	dc.b	nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $E3
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $E3
	dc.b	nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $03
	smpsAlterVol        $E3
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $03
	smpsAlterVol        $E3
	dc.b	nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB1, $02
	smpsAlterVol        $E3
	dc.b	nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA1, $02
	smpsAlterVol        $E3
	dc.b	nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2
	smpsAlterVol        $E3
	dc.b	nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs2, $03
	smpsAlterVol        $EF
	dc.b	nE1, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $09
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $FF
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs1, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD1, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD1, $01
	smpsAlterVol        $FF
	dc.b	smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC1, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC1, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs0, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA0, $01
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD1
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $E3
	dc.b	nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs3, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nCs3, $03
	smpsAlterVol        $E3
	dc.b	nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE1, $02
	smpsAlterVol        $E3
	dc.b	nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $E3
	dc.b	nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nB2, $02
	smpsAlterVol        $E3
	dc.b	nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs1
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs1, $03
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $EF
	dc.b	nGs2, $1D
	smpsAlterVol        $FB
	dc.b	nA2
	smpsAlterVol        $FA
	dc.b	nB2, $13, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs2, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nAs2, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nGs2, $02, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nGs2, $01
	smpsPan             panCenter, $00
	smpsAlterNote       $F1
	smpsJump            BGM_Special_Jump03

; FM4 Data
BGM_Special_FM4:
	smpsPan             panCenter, $00
	dc.b	nRst, $1C
	smpsSetvoice        $02
	smpsAlterVol        $13
	smpsPan             panRight, $00
	dc.b	nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $C4
	dc.b	nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $E3
	dc.b	nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $C4
	dc.b	nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $EF
	dc.b	nE2, $1D
	smpsAlterVol        $FB
	dc.b	nFs2, $1C
	smpsAlterVol        $FA
	dc.b	nGs2, $14, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs2, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2

BGM_Special_Jump02:
	smpsAlterVol        $02
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $E0
	smpsAlterNote       $00
	dc.b	nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $C4
	dc.b	nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $E3
	dc.b	nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $EA
	dc.b	nFs2, $2B
	smpsAlterVol        $FC
	dc.b	nGs2, $0F
	smpsAlterVol        $FE
	dc.b	nFs2, $1C
	smpsAlterVol        $0B
	dc.b	nE2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $09
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $05, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC2, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsAlterVol        $01
	dc.b	nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $E3
	dc.b	nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $C4
	dc.b	nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $E3
	dc.b	nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $C4
	dc.b	nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $EF
	dc.b	nE2, $1D
	smpsAlterVol        $FB
	dc.b	nFs2
	smpsAlterVol        $FA
	dc.b	nGs2, $13, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs2, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterVol        $02
	dc.b	nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $E0
	smpsAlterNote       $00
	dc.b	nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $C4
	dc.b	nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $E3
	dc.b	nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $EA
	dc.b	nFs2, $2B
	smpsAlterVol        $FC
	dc.b	nGs2, $0F
	smpsAlterVol        $FE
	dc.b	nFs2, $1D
	smpsAlterVol        $0B
	dc.b	nE2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nE2, $04, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs2, $02, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC2, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsAlterVol        $01
	dc.b	nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $E3
	dc.b	nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $E3
	dc.b	nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $EF
	dc.b	smpsNoAttack, nE2, $1D
	smpsAlterVol        $FB
	dc.b	nE2
	smpsAlterVol        $FA
	dc.b	nE2
	smpsAlterVol        $02
	dc.b	nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $E0
	dc.b	nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $EF
	dc.b	nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $09
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nFs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE2, $01
	smpsAlterVol        $FF
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, $02, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $02, smpsNoAttack, nC2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nB1, $02, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs1, $01
	smpsAlterVol        $01
	dc.b	nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $C4
	dc.b	nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $E3
	dc.b	nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $C4
	dc.b	nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $EF
	dc.b	nE2, $1D
	smpsAlterVol        $FB
	dc.b	nFs2
	smpsAlterVol        $FA
	dc.b	nGs2, $13, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01
	smpsPan             panRight, $00
	smpsAlterNote       $03
	smpsJump            BGM_Special_Jump02

; FM5 Data
BGM_Special_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $1C
	smpsSetvoice        $02
	smpsAlterVol        $13
	dc.b	nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $C4
	dc.b	nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $E3
	dc.b	nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $C4
	dc.b	nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $EF
	dc.b	nCs2, $1D
	smpsAlterVol        $FB
	dc.b	nD2, $1C
	smpsAlterVol        $FA
	dc.b	nE2, $14, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs2, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01

BGM_Special_Jump01:
	smpsAlterVol        $02
	dc.b	nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $E0
	dc.b	nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $C4
	dc.b	nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $E3
	dc.b	nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $EA
	dc.b	nA2, $2B
	smpsAlterVol        $FC
	dc.b	nB2, $0F
	smpsAlterVol        $FE
	dc.b	nA2, $1C
	smpsAlterVol        $0B
	dc.b	nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $09
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $E3
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $C4
	dc.b	nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $E3
	dc.b	nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $C4
	dc.b	nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $EF
	dc.b	nCs2, $1D
	smpsAlterVol        $FB
	dc.b	nD2
	smpsAlterVol        $FA
	dc.b	nE2, $13, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $02, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC2, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsAlterVol        $02
	dc.b	nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $E0
	dc.b	nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $C4
	dc.b	nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $E3
	dc.b	nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $EA
	dc.b	nA2, $2B
	smpsAlterVol        $FC
	dc.b	nB2, $0F
	smpsAlterVol        $FE
	dc.b	nA2, $1D
	smpsAlterVol        $0B
	dc.b	nGs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $04, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nGs2, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $E3
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $E3
	dc.b	nGs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nGs2, $02
	smpsAlterVol        $EF
	dc.b	smpsNoAttack, nGs2, $1D
	smpsAlterVol        $FB
	dc.b	nGs2
	smpsAlterVol        $FA
	dc.b	nGs2
	smpsAlterVol        $02
	dc.b	nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $E0
	dc.b	nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2
	smpsAlterVol        $E3
	dc.b	nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nA2, $03
	smpsAlterVol        $EF
	dc.b	nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $09
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $0A
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $04
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2, $05
	smpsAlterVol        $FF
	dc.b	smpsNoAttack, nGs2
	smpsAlterVol        $FF
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nGs2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs2, $01
	smpsAlterVol        $FF
	dc.b	smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs2, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsAlterVol        $01
	dc.b	nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $E3
	dc.b	nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs2, $01
	smpsAlterVol        $C4
	dc.b	nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $E3
	dc.b	nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE2, $01
	smpsAlterVol        $C4
	dc.b	nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $E3
	dc.b	nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $03
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD2, $01
	smpsAlterVol        $02
	dc.b	smpsNoAttack, nD2, $02
	smpsAlterVol        $EF
	dc.b	nCs2, $1D
	smpsAlterVol        $FB
	dc.b	nD2
	smpsAlterVol        $FA
	dc.b	nE2, $13, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nC2, $03, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_Special_Jump01

; FM6 Data
BGM_Special_FM6:
	smpsSetvoice        $01
	smpsAlterVol        $1B
	smpsPan             panRight, $00
	smpsAlterNote       $FD
	dc.b	nCs6, $0E, nCs6
	smpsAlterNote       $FA
	dc.b	nA5, $1D
	smpsAlterNote       $FC
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nB5, $0E, nB5, $0F
	smpsAlterNote       $FB
	dc.b	nGs5, $1D
	smpsAlterNote       $FC
	dc.b	nE5, $1C
	smpsAlterNote       $FA
	dc.b	nA5, $0F, nA5, $0E
	smpsAlterNote       $FC
	dc.b	nFs5, $1D, nD5, nE5
	smpsAlterNote       $FB
	dc.b	nGs5, $39

BGM_Special_Jump00:
	smpsAlterNote       $FD
	dc.b	nCs6, $0F, nCs6, $0E
	smpsAlterNote       $FA
	dc.b	nA5, $1D
	smpsAlterNote       $FC
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nB5, $0E, nB5
	smpsAlterNote       $FB
	dc.b	nGs5, $1D
	smpsAlterNote       $FC
	dc.b	nE5
	smpsAlterNote       $FA
	dc.b	nA5, $3A
	smpsAlterNote       $FC
	dc.b	nFs5, $1C
	smpsAlterNote       $FA
	dc.b	nA5, $57
	smpsAlterNote       $FD
	dc.b	nCs6, $0E, nCs6, $0F
	smpsAlterNote       $FA
	dc.b	nA5, $1C
	smpsAlterNote       $FC
	dc.b	nFs5, $1D
	smpsAlterNote       $FA
	dc.b	nB5, $0F, nB5, $0E
	smpsAlterNote       $FB
	dc.b	nGs5, $1D
	smpsAlterNote       $FC
	dc.b	nE5
	smpsAlterNote       $FA
	dc.b	nA5, $0E, nA5
	smpsAlterNote       $FC
	dc.b	nFs5, $1D, nD5, nE5
	smpsAlterNote       $FB
	dc.b	nGs5, $39
	smpsAlterNote       $FD
	dc.b	nCs6, $0F, nCs6, $0E
	smpsAlterNote       $FA
	dc.b	nA5, $1D
	smpsAlterNote       $FC
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nB5, $0E, nB5, $0F
	smpsAlterNote       $FB
	dc.b	nGs5, $1C
	smpsAlterNote       $FC
	dc.b	nE5, $1D
	smpsAlterNote       $FA
	dc.b	nA5, $3A
	smpsAlterNote       $FC
	dc.b	nFs5, $1D
	smpsAlterNote       $FA
	dc.b	nA5, $56, nRst, $1D
	smpsSetvoice        $03
	smpsAlterVol        $F8
	dc.b	nB4
	smpsAlterNote       $FD
	dc.b	nCs5, $1C
	smpsAlterNote       $FC
	dc.b	nD5, $1D
	smpsAlterNote       $FD
	dc.b	nCs5
	smpsAlterNote       $FC
	dc.b	nD5
	smpsAlterNote       $FB
	dc.b	nDs5, $05, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE5, $33
	smpsAlterNote       $FD
	dc.b	nCs5, $1D
	smpsAlterNote       $FB
	dc.b	nGs4, $05, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nA4, $18, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA4, $02, nRst, $1C
	smpsAlterNote       $FA
	dc.b	nB4, $1D
	smpsAlterNote       $FD
	dc.b	nCs5
	smpsAlterNote       $FC
	dc.b	nD5
	smpsAlterNote       $FD
	dc.b	nCs5
	smpsAlterNote       $FC
	dc.b	nD5, $1C
	smpsAlterNote       $FB
	dc.b	nDs5, $05, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE5, $34, nFs5, $1D
	smpsAlterNote       $FB
	dc.b	nDs5, $05, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE5, $18, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs5, $03, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs5, $03, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE5, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nDs5, $01
	smpsSetvoice        $01
	smpsAlterVol        $08
	smpsAlterNote       $FD
	dc.b	nCs6, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nCs6, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs6, $0A, smpsNoAttack, nCs6, $0E
	smpsAlterNote       $FA
	dc.b	nA5, $1D
	smpsAlterNote       $FC
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nB5, $0E, nB5
	smpsAlterNote       $FB
	dc.b	nGs5, $1D
	smpsAlterNote       $FC
	dc.b	nE5
	smpsAlterNote       $FA
	dc.b	nA5, $0E, nA5, $0F
	smpsAlterNote       $FC
	dc.b	nFs5, $1D, nD5, $1C, nE5, $1D
	smpsAlterNote       $FB
	dc.b	nGs5, $3A
	smpsPan             panRight, $00
	smpsAlterNote       $FB
	smpsJump            BGM_Special_Jump00

; PSG1 Data
BGM_Special_PSG1:
	dc.b	nRst, $0E
	smpsPSGAlterVol     $05
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $09
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $09
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1C
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02

BGM_Special_Jump08:
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $0A
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $0A
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $1D
	smpsPSGAlterVol     $F8
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $0A
	smpsPSGAlterVol     $F9
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $01
	dc.b	nA2, $39
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $0A
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $09
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $1C
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $09
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $0A
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $1D
	smpsPSGAlterVol     $F8
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $0A
	smpsPSGAlterVol     $F9
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $01
	dc.b	nA2, $35
	smpsPSGAlterVol     $F7
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FB
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F7
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $FB
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $F7
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $F7
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FB
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F7
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $FB
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $F7
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FB
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $F7
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $02
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	dc.b	nGs3, $05
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $FB
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $02
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	dc.b	nGs3, $05
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $F7
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $05
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $FB
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $05
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $F7
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $05
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $FB
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $02
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $05
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F7
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $FB
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $F7
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $02
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FB
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $F7
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FB
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	dc.b	nFs3
	smpsPSGAlterVol     $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F7
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $FB
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $F7
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nA3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $01
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $F7
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $FB
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05, nRst, $06
	smpsPSGAlterVol     $F7
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $0A
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $0A
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $F9
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $1C
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $FF
	smpsJump            BGM_Special_Jump08

; PSG2 Data
BGM_Special_PSG2:
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $0A
	smpsPSGAlterVol     $01
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1C
	smpsPSGAlterVol     $F8
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $09

BGM_Special_Jump07:
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $09
	smpsPSGAlterVol     $01
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $01
	dc.b	nA2, $1D
	smpsPSGAlterVol     $F8
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $09
	smpsPSGAlterVol     $F9
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $01
	dc.b	nA2, $3A
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1C
	smpsPSGAlterVol     $F8
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $09
	smpsPSGAlterVol     $F9
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $0A
	smpsPSGAlterVol     $01
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $0A
	smpsPSGAlterVol     $01
	dc.b	nE3, $1C
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $F9
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $01
	dc.b	nA2, $1D
	smpsPSGAlterVol     $F8
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $0A
	smpsPSGAlterVol     $F9
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $01
	dc.b	nA2, $3A
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $F6
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FC
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $F6
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FC
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $F6
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $02
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	dc.b	nGs3, $05
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $FC
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $02
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	dc.b	nGs3, $04
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $F6
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $FC
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $F6
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $05
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $FC
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $02
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $05
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $F6
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $02
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	dc.b	nGs3, $04
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $FC
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $02
	dc.b	nGs3, $02
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $05
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $F6
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $FC
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $F6
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $02
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $05
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $FC
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $F6
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $FC
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $F6
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $FC
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $F6
	dc.b	nA3, $02
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3, $01
	smpsPSGAlterVol     $02
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3, $03
	smpsPSGAlterVol     $01
	dc.b	nA3, $05
	smpsPSGAlterVol     $01
	dc.b	nA3, $01
	smpsPSGAlterVol     $FC
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3, $02
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $02
	dc.b	nA3, $01
	smpsPSGAlterVol     $01
	dc.b	nA3, $02
	smpsPSGAlterVol     $01
	dc.b	nA3, $05
	smpsPSGAlterVol     $01
	dc.b	nA3, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $F6
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $02
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $FC
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $F7
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $FC
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $F7
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $02
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $FC
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $02
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $05
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $F4
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $09
	smpsPSGAlterVol     $01
	dc.b	nE3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $0A
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $09
	smpsPSGAlterVol     $F9
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $01
	dc.b	nCs3, $09
	smpsPSGAlterVol     $01
	dc.b	nCs3, $1D
	smpsPSGAlterVol     $F8
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $0A
	smpsPSGAlterVol     $FF
	smpsJump            BGM_Special_Jump07

; PSG3 Data
BGM_Special_PSG3:
	dc.b	nRst, $1C
	smpsPSGAlterVol     $03
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $04
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E

BGM_Special_Jump06:
	dc.b	nRst, $1D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $68
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $67
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $67
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $2E
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $11
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02, nRst, $2D
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $03
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsJump            BGM_Special_Jump06

BGM_Special_Voices:
;	Voice $00
;	$3C
;	$00, $00, $00, $00, 	$1F, $1F, $1F, $1F, 	$1F, $09, $00, $1F
;	$03, $00, $00, $00, 	$0F, $FF, $FF, $0F, 	$23, $00, $20, $16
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
	smpsVcTotalLevel    $16, $20, $00, $23

;	Voice $01
;	$2C
;	$03, $71, $3E, $34, 	$1B, $5F, $1F, $1F, 	$04, $07, $07, $08
;	$00, $00, $00, $00, 	$E5, $EF, $D3, $EF, 	$22, $00, $27, $0A
	smpsVcAlgorithm     $04
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $00
	smpsVcCoarseFreq    $04, $0E, $01, $03
	smpsVcRateScale     $00, $00, $01, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1B
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $07, $07, $04
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0E, $0D, $0E, $0E
	smpsVcReleaseRate   $0F, $03, $0F, $05
	smpsVcTotalLevel    $0A, $27, $00, $22

;	Voice $02
;	$2C
;	$34, $34, $04, $04, 	$1F, $12, $1F, $1F, 	$00, $07, $00, $07
;	$00, $07, $00, $07, 	$00, $38, $00, $38, 	$13, $00, $17, $00
	smpsVcAlgorithm     $04
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $03, $03
	smpsVcCoarseFreq    $04, $04, $04, $04
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $12, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $07, $00, $07, $00
	smpsVcDecayRate2    $07, $00, $07, $00
	smpsVcDecayLevel    $03, $00, $03, $00
	smpsVcReleaseRate   $08, $00, $08, $00
	smpsVcTotalLevel    $00, $17, $00, $13

;	Voice $03
;	$04
;	$32, $12, $02, $02, 	$12, $12, $12, $12, 	$00, $08, $00, $08
;	$00, $08, $00, $08, 	$0F, $1F, $0F, $1F, 	$23, $00, $23, $00
	smpsVcAlgorithm     $04
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $01, $03
	smpsVcCoarseFreq    $02, $02, $02, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $12, $12, $12, $12
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $00, $08, $00
	smpsVcDecayRate2    $08, $00, $08, $00
	smpsVcDecayLevel    $01, $00, $01, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $23, $00, $23

