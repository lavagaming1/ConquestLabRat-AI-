BGM_RouletteRush_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_RouletteRush_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_RouletteRush_DAC
	smpsHeaderFM        BGM_RouletteRush_FM1,	$00, $00
	smpsHeaderFM        BGM_RouletteRush_FM2,	$00, $00
	smpsHeaderFM        BGM_RouletteRush_FM3,	$00, $00
	smpsHeaderFM        BGM_RouletteRush_FM4,	$00, $00
	smpsHeaderFM        BGM_RouletteRush_FM5,	$00, $00
	smpsHeaderPSG       BGM_RouletteRush_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_RouletteRush_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_RouletteRush_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_RouletteRush_FM1:
	smpsSetvoice        $00
	smpsAlterVol        $08
	smpsPan             panCenter, $00
	dc.b	nA2, $30, nAs2, nC3, $10, nC4, $08, nC3, $10, nCs3, $18, nCs4
	dc.b	$08, nCs3, $18

BGM_RouletteRush_Jump05:
	dc.b	nD3, nA2, nFs2, nD2, nD3, $08, nRst, nD3, nA2, $18, nD3, nE3
	dc.b	nFs3, nCs3, nA2, nFs2, nFs3, $08, nRst, nFs3, nA2, $18, nFs3, nA3
	dc.b	nG3, nD3, nB2, nG2, nG3, $08, nRst, nG3, nD3, $18, nG3, nB3
	dc.b	nA3, nE3, nCs3, nA2, $10, nA3, $08, nRst, $10, nA3, $08, nA2
	dc.b	$18, nB2, nCs3, nD3, nA2, nFs2, nD2, nD3, $08, nRst, nD3, nA2
	dc.b	$18, nD3, nE3, nFs3, nCs3, nA2, nFs2, nFs3, $08, nRst, nFs3, nA2
	dc.b	$18, nFs3, nA3, nG3, nD3, nB2, nG2, nG3, $08, nRst, nG3, nD3
	dc.b	$18, nG3, nB3, nA3, nE3, nCs3, nA2, $10, nA3, $08, nRst, $10
	dc.b	nA3, $08, nA2, $18, nB2, nCs3, nD3, nA2, nFs2, nD2, nD3, $08
	dc.b	nRst, nD3, nA2, $18, nD3, nE3, nFs3, nCs3, nA2, nFs2, nFs3, $08
	dc.b	nRst, nFs3, nA2, $18, nFs3, nA3, nG3, nD3, nB2, nG2, nG3, $08
	dc.b	nRst, nG3, nD3, $18, nG3, nB3, nA3, nE3, nCs3, nA2, $10, nA3
	dc.b	$08, nRst, $10, nA3, $08, nA2, $18, nB2, nCs3, nA2, $30, nAs2
	dc.b	nC3, $10, nC4, $08, nC3, $10, nCs3, $18, nCs4, $08, nCs3, $18
	smpsPan             panCenter, $00
	smpsJump            BGM_RouletteRush_Jump05

; FM2 Data
BGM_RouletteRush_FM2:
	smpsPan             panCenter, $00
	dc.b	nRst, $7F, $41

BGM_RouletteRush_Jump04:
	dc.b	nRst, $18
	smpsSetvoice        $02
	smpsAlterVol        $0A
	dc.b	nA4, $08, nRst, $10, nFs4, nA4, $08, nRst, $10, nC5, $05, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $10, nCs5, $04, nRst, nA4, $14, nRst, $04, nFs4, $0C, nRst
	dc.b	$04, nA4, $09, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $02, nRst, $18
	smpsAlterNote       $00
	dc.b	nA4, $08, nRst, $10, nFs4, nA4, $08, nRst, $10, nB4, $04, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, $03, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nCs5, $0F, nB4, $04, nRst, nA4, $14, nRst, $04, nFs4, $0C, nRst
	dc.b	$04, nCs4, $09, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $02
	smpsAlterNote       $00
	dc.b	nD4, $10, nCs4, $04, nRst, nG3, $0C, nRst, $04, nD4, $18, nG4
	dc.b	$08, nD4, $18, nA3, $0C, nRst, $04, nA3, $08, nB3, $0C, nRst
	dc.b	$04, nB3, $08, nCs4, $0C, nRst, $04, nCs4, $08, nE4, $0C, nRst
	dc.b	$04, nA4, nRst, nG4, $14, nRst, $04, nFs4, $14, nRst, $04, nE4
	dc.b	$10, nD4, $04, nRst, $14, nE4, $11, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF4, $02, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE4, $02
	smpsAlterNote       $00
	dc.b	nE5, $08, nCs5, nA4, nCs5, nA4, nE4, nFs4, nD4, nE4, nRst, $18
	dc.b	nA4, $08, nRst, $10, nFs4, nA4, $08, nRst, $10, nC5, $05, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $10, nCs5, $04, nRst, nA4, $14, nRst, $04, nFs4, $0C, nRst
	dc.b	$04, nA4, $09, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $02, nRst, $18
	smpsAlterNote       $00
	dc.b	nA4, $08, nRst, $10, nFs4, nA4, $08, nRst, $10, nDs5, $04, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $13, nD5, $04, nRst, nCs5, $14, nRst, $04, nB4, $0C, nRst
	dc.b	$04, nA4, $09, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $02
	smpsAlterNote       $00
	dc.b	nB4, $10, nA4, $04, nRst, nG4, $0C, nRst, $04, nFs4, $18, nE4
	dc.b	$08, nD4, $18, nA3, $0C, nRst, $04, nA3, $08, nB3, $0C, nRst
	dc.b	$04, nB3, $08, nCs4, $0C, nRst, $04, nCs4, $08, nE4, $0C, nRst
	dc.b	$04, nA4, nRst, nG4, $14, nRst, $04, nFs4, $14, nRst, $04, nE4
	dc.b	$10, nD4, $04, nRst, $14, nD4, $11, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $02, nRst, $18
	smpsSetvoice        $04
	smpsAlterVol        $04
	smpsAlterNote       $00
	dc.b	nD5, nCs5, nA4, $10, nFs4, $30, nA4, $18, nG4, $08, nFs4, $10
	dc.b	nD4, $21, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $02, nRst, $18
	smpsAlterNote       $00
	dc.b	nD5, nCs5, nA4, $10, nFs4, $30, nA4, $18, nB4, $08, nCs5, $10
	dc.b	nD5, $21, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs5, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD5, $02, nRst, $60
	smpsAlterNote       $00
	dc.b	nD5, $08, nE5, nFs5, nE5, nFs5, nG5, nFs5, nG5, nA5, nB5, nCs6
	dc.b	nD6
	smpsAlterVol        $F2
	smpsPan             panCenter, $00
	smpsJump            BGM_RouletteRush_Jump04

; FM3 Data
BGM_RouletteRush_FM3:
	smpsSetvoice        $01
	smpsAlterVol        $21
	smpsPan             panCenter, $00
	dc.b	nCs3, $30
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nE4, nE4

BGM_RouletteRush_Jump03:
	dc.b	nRst, $28
	smpsSetvoice        $02
	smpsAlterVol        $F2
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nFs4
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC5, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD5, $10
	smpsAlterNote       $FD
	dc.b	nCs5, $04, nRst
	smpsAlterNote       $FA
	dc.b	nA4, $14, nRst, $04
	smpsAlterNote       $FC
	dc.b	nFs4, $0C, nRst, $04
	smpsAlterNote       $FA
	dc.b	nA4, $09, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, $02, nRst, $18
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nFs4
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10, nB4, $04, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nC5, $03, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nCs5, $0F
	smpsAlterNote       $FA
	dc.b	nB4, $04, nRst, nA4, $14, nRst, $04
	smpsAlterNote       $FC
	dc.b	nFs4, $0C, nRst, $04
	smpsAlterNote       $FD
	dc.b	nCs4, $09, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, $02
	smpsAlterNote       $FC
	dc.b	nD4, $10
	smpsAlterNote       $FD
	dc.b	nCs4, $04, nRst
	smpsAlterNote       $FB
	dc.b	nG3, $0C, nRst, $04
	smpsAlterNote       $FC
	dc.b	nD4, $18
	smpsAlterNote       $FB
	dc.b	nG4, $08
	smpsAlterNote       $FC
	dc.b	nD4, $18
	smpsAlterNote       $FA
	dc.b	nA3, $0C, nRst, $04, nA3, $08, nB3, $0C, nRst, $04, nB3, $08
	smpsAlterNote       $FD
	dc.b	nCs4, $0C, nRst, $04, nCs4, $08
	smpsAlterNote       $FC
	dc.b	nE4, $10
	smpsSetvoice        $04
	smpsAlterVol        $03
	dc.b	nD4
	smpsSetvoice        $05
	dc.b	nD6
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10, nE6, $11, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE6, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE6, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs6, $02, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE6, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE6, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE6, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs6, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE6, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE6, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE6, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs6, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE6, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, nRst, $28
	smpsSetvoice        $02
	smpsAlterVol        $FD
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nFs4
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nC5, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD5, $10
	smpsAlterNote       $FD
	dc.b	nCs5, $04, nRst
	smpsAlterNote       $FA
	dc.b	nA4, $14, nRst, $04
	smpsAlterNote       $FC
	dc.b	nFs4, $0C, nRst, $04
	smpsAlterNote       $FA
	dc.b	nA4, $09, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, $02, nRst, $18
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nFs4
	smpsAlterNote       $FA
	dc.b	nA4, $08, nRst, $10
	smpsAlterNote       $FC
	dc.b	nDs5, $04, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE5, $13, nD5, $04, nRst
	smpsAlterNote       $FD
	dc.b	nCs5, $14, nRst, $04
	smpsAlterNote       $FA
	dc.b	nB4, $0C, nRst, $04, nA4, $09, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, $02
	smpsAlterNote       $FA
	dc.b	nB4, $10, nA4, $04, nRst
	smpsAlterNote       $FB
	dc.b	nG4, $0C, nRst, $04
	smpsAlterNote       $FC
	dc.b	nFs4, $18, nE4, $08, nD4, $18
	smpsAlterNote       $FA
	dc.b	nA3, $0C, nRst, $04, nA3, $08, nB3, $0C, nRst, $04, nB3, $08
	smpsAlterNote       $FD
	dc.b	nCs4, $0C, nRst, $04, nCs4, $08
	smpsAlterNote       $FC
	dc.b	nE4, $10
	smpsSetvoice        $04
	smpsAlterVol        $03
	dc.b	nD5
	smpsSetvoice        $05
	dc.b	nD6
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nE6, $10, nFs6, $04, nRst, $14
	smpsAlterNote       $FA
	dc.b	nA6, $11, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nGs6, $02, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nGs6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02, nRst, $28
	smpsSetvoice        $04
	smpsAlterNote       $FC
	dc.b	nD5, $18
	smpsAlterNote       $FD
	dc.b	nCs5
	smpsAlterNote       $FA
	dc.b	nA4, $10
	smpsAlterNote       $FC
	dc.b	nFs4, $30
	smpsAlterNote       $FA
	dc.b	nA4, $18
	smpsAlterNote       $FB
	dc.b	nG4, $08
	smpsAlterNote       $FC
	dc.b	nFs4, $10, nD4
	smpsSetvoice        $05
	dc.b	nD6
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10, nE6, $11, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE6, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE6, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs6, $02, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE6, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE6, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE6, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs6, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE6, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF6, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE6, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE6, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs6, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs6, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE6, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF6, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF6, $02, nRst, $28
	smpsSetvoice        $04
	smpsAlterNote       $FC
	dc.b	nD5, $18
	smpsAlterNote       $FD
	dc.b	nCs5
	smpsAlterNote       $FA
	dc.b	nA4, $10
	smpsAlterNote       $FC
	dc.b	nFs4, $30
	smpsAlterNote       $FA
	dc.b	nA4, $18, nB4, $08
	smpsAlterNote       $FD
	dc.b	nCs5, $10
	smpsAlterNote       $FC
	dc.b	nD5
	smpsSetvoice        $05
	dc.b	nD6
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nD6, $10
	smpsAlterNote       $FA
	dc.b	nB5, $04, nRst
	smpsAlterNote       $FC
	dc.b	nE6, $10, nFs6, $04, nRst, $14
	smpsAlterNote       $FA
	dc.b	nA6, $11, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nGs6, $02, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nGs6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA6, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nGs6, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs6, $02, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA6, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA6, $02
	smpsSetvoice        $01
	smpsAlterVol        $0B
	smpsAlterNote       $FD
	dc.b	nCs3, $04, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nCs3, $2C
	smpsAlterNote       $FF
	dc.b	nD3, $30
	smpsAlterNote       $00
	dc.b	nE4, nE4
	smpsPan             panCenter, $00
	smpsJump            BGM_RouletteRush_Jump03

; FM4 Data
BGM_RouletteRush_FM4:
	smpsSetvoice        $01
	smpsAlterVol        $21
	smpsPan             panRight, $00
	dc.b	nFs3, $30, nB3, nC4, nCs4

BGM_RouletteRush_Jump02:
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nB3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $20, nRst, $18, nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nE4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $20, nB3, $08
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nE4
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $10
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $18, nE4, $08, nFs4, nD4, nE4
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nB3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $20, nRst, $18, nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nE4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $20, nB3, $08
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nE4
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $10
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $18, nE4, $08, nFs4, nD4, nE4
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nFs3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nB3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nG3, $20, nRst, $18, nA3, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nE4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $20, nB3, $08
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nE4
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nD4, $10
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $18, nE4, $08, nFs4, nD4, nE4
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs3, $30, nB3, nC4, nCs4
	smpsPan             panRight, $00
	smpsJump            BGM_RouletteRush_Jump02

; FM5 Data
BGM_RouletteRush_FM5:
	smpsSetvoice        $01
	smpsAlterVol        $21
	smpsPan             panLeft, $00
	dc.b	nA3, $30, nG3, nG3, nA3

BGM_RouletteRush_Jump01:
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20, nRst, $18, nE4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nE4, $20, nG3, $08
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nB3
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nB3, $10
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $18
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $08, nB3, nCs4, nE4, nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20, nRst, $18, nE4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nE4, $20, nG3, $08
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nB3
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nB3, $10
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $18
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $08, nB3, nCs4, nE4, nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nCs4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nFs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nD4, $20, nRst, $18, nE4, $08, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4, $18
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nE4, $20, nG3, $08
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nCs4
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nB3
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nB3, $10
	smpsSetvoice        $03
	smpsAlterVol        $F2
	dc.b	nA3, $18
	smpsSetvoice        $01
	smpsAlterVol        $0E
	dc.b	nA3, $08, nB3, nCs4, nE4, nA3, $30, nG3, nG3, nA3
	smpsPan             panLeft, $00
	smpsJump            BGM_RouletteRush_Jump01

; PSG1 Data
BGM_RouletteRush_PSG1:
	dc.b	nRst, $7F, $41

BGM_RouletteRush_Jump08:
	smpsPSGAlterVol     $03
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	dc.b	nA1, $26
	smpsPSGAlterVol     $FA
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2, $04
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2, $10
	smpsPSGAlterVol     $01
	dc.b	nFs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $10
	smpsPSGAlterVol     $01
	dc.b	nA2, $26
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $26
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $10
	smpsPSGAlterVol     $01
	dc.b	nG2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $0E
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $10
	smpsPSGAlterVol     $01
	dc.b	nA2, $46
	smpsPSGAlterVol     $FA
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $08
	smpsPSGAlterVol     $FD
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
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
	dc.b	nE2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $1E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $26
	smpsPSGAlterVol     $FA
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2, $04
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2, $10
	smpsPSGAlterVol     $01
	dc.b	nFs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $10
	smpsPSGAlterVol     $01
	dc.b	nA2, $26
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $26
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $10
	smpsPSGAlterVol     $01
	dc.b	nG2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $0E
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $10
	smpsPSGAlterVol     $01
	dc.b	nA2, $46
	smpsPSGAlterVol     $FA
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $08
	smpsPSGAlterVol     $FD
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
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
	dc.b	nE2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $1E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $26
	smpsPSGAlterVol     $FA
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	dc.b	nD1
	smpsPSGAlterVol     $01
	dc.b	nD1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2, $04
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2, $10
	smpsPSGAlterVol     $01
	dc.b	nFs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $10
	smpsPSGAlterVol     $01
	dc.b	nA2, $26
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $04
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $26
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $10
	smpsPSGAlterVol     $01
	dc.b	nG2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $0E
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $04
	smpsPSGAlterVol     $01
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $10
	smpsPSGAlterVol     $01
	dc.b	nA2, $46
	smpsPSGAlterVol     $FA
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $08
	smpsPSGAlterVol     $FD
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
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
	dc.b	nE2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $7F, $5F
	smpsPSGAlterVol     $F7
	smpsJump            BGM_RouletteRush_Jump08

; PSG2 Data
BGM_RouletteRush_PSG2:
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $06
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $02
	smpsPSGAlterVol     $FD
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	dc.b	nAs0, $06
	smpsPSGAlterVol     $FB
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $FD
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	dc.b	nC1, $06
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $06
	smpsPSGAlterVol     $FB
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $04
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $04
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1, $0E

BGM_RouletteRush_Jump07:
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $2E
	smpsPSGAlterVol     $FA
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	dc.b	nA1, $2E
	smpsPSGAlterVol     $FA
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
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
	dc.b	nE2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $0E
	smpsPSGAlterVol     $FA
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	dc.b	nCs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1, $02, nRst, $08
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $06
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $2E
	smpsPSGAlterVol     $FA
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	dc.b	nA1, $2E
	smpsPSGAlterVol     $FA
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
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
	dc.b	nE2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $0E
	smpsPSGAlterVol     $FA
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	dc.b	nCs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1, $02, nRst, $08
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $06
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $2E
	smpsPSGAlterVol     $FA
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	dc.b	nA1, $2E
	smpsPSGAlterVol     $FA
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $2E
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nE2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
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
	dc.b	nE2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $0E
	smpsPSGAlterVol     $FA
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	dc.b	nCs2, $1E
	smpsPSGAlterVol     $FA
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1, $04
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1, $02, nRst, $08
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $02, nRst, $10
	smpsPSGAlterVol     $FD
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $06
	smpsPSGAlterVol     $FA
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	dc.b	nA0, $02
	smpsPSGAlterVol     $01
	dc.b	nA0
	smpsPSGAlterVol     $01
	dc.b	nA0, $06
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $0E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA0, $02
	smpsPSGAlterVol     $FD
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	dc.b	nAs0, $06
	smpsPSGAlterVol     $FB
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $04
	smpsPSGAlterVol     $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $FD
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	dc.b	nC1, $06
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC1, $06
	smpsPSGAlterVol     $FB
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $04
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1, $0E
	smpsPSGAlterVol     $FB
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $04
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1, $0E
	smpsPSGAlterVol     $FF
	smpsJump            BGM_RouletteRush_Jump07

; PSG3 Data
BGM_RouletteRush_PSG3:
	smpsPSGAlterVol     $03
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03

BGM_RouletteRush_Jump06:
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $04
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01, nRst, $07
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $FF
	smpsJump            BGM_RouletteRush_Jump06

; DAC Data
BGM_RouletteRush_DAC:
	dc.b	dDanceKick, $28, dDanceKick, $08, dDanceKick, $10, dDanceKick, $18, dDanceKick, $08, dDanceKick, $18
	dc.b	dDanceSnare, $10, dDanceKick, $08, dDanceSnare, $10, dDanceKick, $08, dDanceSnare, dDanceSnare, dDanceSnare

BGM_RouletteRush_Jump00:
	dc.b	dDanceKick, $18, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$10, dDanceSnare, $08, dDanceKick, $18, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $10, dDanceSnare, $08, dDanceKick, $18, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $10, dDanceSnare, $08, dDanceKick, $18, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $10, dDanceSnare, $08
	dc.b	dDanceKick, $18, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$10, dDanceSnare, $08, dDanceKick, $18, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $10, dDanceSnare, $08, dDanceKick, $28, dDanceKick, $08, dDanceKick, $10
	dc.b	dDanceKick, $18, dDanceKick, $08, dDanceKick, $18, dDanceSnare, $10, dDanceKick, $08, dDanceSnare, $10
	dc.b	dDanceKick, $08, dDanceSnare, dDanceSnare, dDanceSnare
	smpsJump            BGM_RouletteRush_Jump00

BGM_RouletteRush_Voices:
;	Voice $00
;	$3A
;	$50, $53, $30, $71, 	$1E, $1F, $1F, $1F, 	$0A, $0A, $0B, $0A
;	$05, $07, $0A, $08, 	$A4, $85, $96, $78, 	$21, $25, $28, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $03, $05, $05
	smpsVcCoarseFreq    $01, $00, $03, $00
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $0B, $0A, $0A
	smpsVcDecayRate2    $08, $0A, $07, $05
	smpsVcDecayLevel    $07, $09, $08, $0A
	smpsVcReleaseRate   $08, $06, $05, $04
	smpsVcTotalLevel    $00, $28, $25, $21

;	Voice $01
;	$04
;	$72, $02, $32, $32, 	$1F, $1F, $1F, $1F, 	$00, $00, $00, $00
;	$00, $00, $00, $00, 	$00, $07, $00, $07, 	$23, $00, $23, $00
	smpsVcAlgorithm     $04
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $00, $07
	smpsVcCoarseFreq    $02, $02, $02, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $00, $00
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $00, $00, $00
	smpsVcReleaseRate   $07, $00, $07, $00
	smpsVcTotalLevel    $00, $23, $00, $23

;	Voice $02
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

;	Voice $03
;	$3A
;	$02, $26, $02, $12, 	$8D, $4F, $15, $52, 	$06, $08, $07, $04
;	$02, $00, $00, $00, 	$18, $18, $28, $28, 	$19, $20, $2A, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $01, $00, $02, $00
	smpsVcCoarseFreq    $02, $02, $06, $02
	smpsVcRateScale     $01, $00, $01, $02
	smpsVcAttackRate    $12, $15, $0F, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $04, $07, $08, $06
	smpsVcDecayRate2    $00, $00, $00, $02
	smpsVcDecayLevel    $02, $02, $01, $01
	smpsVcReleaseRate   $08, $08, $08, $08
	smpsVcTotalLevel    $00, $2A, $20, $19

;	Voice $04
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

;	Voice $05
;	$3D
;	$11, $10, $72, $61, 	$0F, $14, $53, $14, 	$04, $06, $06, $03
;	$00, $0F, $00, $00, 	$1F, $3F, $5F, $1F, 	$1A, $00, $00, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $06, $07, $01, $01
	smpsVcCoarseFreq    $01, $02, $00, $01
	smpsVcRateScale     $00, $01, $00, $00
	smpsVcAttackRate    $14, $13, $14, $0F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $06, $06, $04
	smpsVcDecayRate2    $00, $00, $0F, $00
	smpsVcDecayLevel    $01, $05, $03, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $00, $00, $1A

