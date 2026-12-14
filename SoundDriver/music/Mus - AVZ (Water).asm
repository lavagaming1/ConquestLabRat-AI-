BGM_AVZWater_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_AVZWater_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_AVZWater_DAC
	smpsHeaderFM        BGM_AVZWater_FM1,	$00, $00
	smpsHeaderFM        BGM_AVZWater_FM2,	$00, $00
	smpsHeaderFM        BGM_AVZWater_FM3,	$00, $00
	smpsHeaderFM        BGM_AVZWater_FM4,	$00, $00
	smpsHeaderFM        BGM_AVZWater_FM5,	$00, $00
	smpsHeaderPSG       BGM_AVZWater_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_AVZWater_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_AVZWater_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_AVZWater_FM1:
	smpsSetvoice        $00
	smpsAlterVol        $09
	smpsPan             panCenter, $00
	dc.b	nE2, $14, nE2, $0A, nRst, $14, nE3, nRst, $0A, nC3, $14, nRst
	dc.b	$0A, nF2, nE2, $14, nE2, $0A, nRst, $14, nE3, nRst, $0A, nC3
	dc.b	$14, nRst, $0A, nF3, nE3, $14, nE2, $0A, nRst, $14, nD3, $06
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE3, $17, smpsNoAttack, nE3, $06, nRst, $04, nC3, $0A, nRst, nG2, nE2
	dc.b	$10, nRst, $04, nE2, $0A, nRst, $14, nE2, $1E, nF3, $06, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $01, nF3, $14, nD3, $0A, nE2, $14, nE2, $0A, nRst, $14
	dc.b	nE3, nRst, $0A, nC3, $14, nRst, $0A, nF2, nE2, $14, nE2, $0A
	dc.b	nRst, $14, nE3, nRst, $0A, nC3, $14, nRst, $0A, nF3, nE3, $14
	dc.b	nE2, $0A, nRst, $14, nD3, $06, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE3, $17, smpsNoAttack, nE3, $06, nRst, $04, nC3, $0A, nRst, nG2, nE2
	dc.b	$10, nRst, $04, nE2, $0A, nRst, $14, nE2, $1E, nF3, $06, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $01, nF3, $14, nD3, $0A, nE2, $14, nE2, $0A, nRst, $14
	dc.b	nE3, nRst, $0A, nC3, $14, nRst, $0A, nF2, nE2, $14, nE2, $0A
	dc.b	nRst, $14, nE3, nRst, $0A, nC3, $14, nRst, $0A, nF3, nE3, $14
	dc.b	nE2, $0A, nRst, $14, nD3, $06, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE3, $17, smpsNoAttack, nE3, $06, nRst, $04, nC3, $0A, nRst, nG2, nE2
	dc.b	$10, nRst, $04, nE2, $0A, nRst, $14, nE2, $1E, nF3, $06, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $01, nF3, $14, nD3, $0A, nE2, $14, nE2, $0A, nRst, $14
	dc.b	nE3, nRst, $0A, nC3, $14, nRst, $0A, nF2, nE2, $14, nE2, $0A
	dc.b	nRst, $14, nE3, nRst, $0A, nC3, $14, nRst, $0A, nF3, nE3, $14
	dc.b	nE2, $0A, nRst, $14, nD3, $06, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE3, $17, smpsNoAttack, nE3, $06, nRst, $04, nC3, $0A, nRst, nG2, nE2
	dc.b	$10, nRst, $04, nE2, $0A, nRst, $14, nE2, $1E, nF3, $06, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $01, nF3, $14, nD3, $0A, nD2, nRst, nD2, $06, nRst, $04
	dc.b	nD3, $14, nRst, $0A, nB2, $14, nRst, $0A, nG2, $1E, nD2, $14
	dc.b	nD3, $1E, nC3, nB2, $0A, nA2, nG2, nF2, nE2, $14, nE2, $0A
	dc.b	nRst, $14, nE3, nRst, $0A, nC3, $14, nRst, $0A, nF3, nE2, $10
	dc.b	nRst, $04, nE2, $0A, nRst, $14, nE2, $1E, nF3, $06, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $01, nF3, $14, nD3, $0A, nF2, nRst, nF2, nF3, $1E, nG3
	dc.b	$1A, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01
	smpsAlterNote       $00
	dc.b	nA3, $1E, nF3, $14, nD3, $0A, nD2, nRst, nD3, $1E, nD3, $0A
	dc.b	nA2, $14, nG2, $0A, nF2, nRst, nF2, nF3, $1E, nG3, $1A, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01
	smpsAlterNote       $00
	dc.b	nA3, $1E, nF3, $14, nD3, $0A, nD2, nRst, nD3, $1E, nD3, $0A
	dc.b	nA2, $14, nG2, $0A, nD2, nRst, nD2, $06, nRst, $04, nD3, $14
	dc.b	nRst, $0A, nB2, $14, nRst, $0A, nG2, $1E, nD2, $14, nD3, $1E
	dc.b	nC3, nB2, $0A, nA2, nG2, nF2, nE2, $14, nE2, $0A, nRst, $14
	dc.b	nE3, nRst, $0A, nC3, $14, nRst, $0A, nF3, nE2, $10, nRst, $04
	dc.b	nE2, $0A, nRst, $14, nE2, $1E, nF3, $06, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG3, $01, nF3, $14, nD3, $0A, nF2, nRst, nF2, nF3, $1E, nG3
	dc.b	$1A, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA3, $01
	smpsAlterNote       $00
	dc.b	nA3, $1E, nF3, $14, nD3, $0A, nD2, nRst, nD3, $1E, nD3, $0A
	dc.b	nA2, $14, nG2, $0A, nF3, nRst, nF2, $14, nRst, $0A, nF3, $1E
	dc.b	nF3, $06, nRst, $04, nF2, $0A, nRst, nF2, nF3, $1E, nE3, nDs3
	dc.b	nD3
	smpsAlterVol        $F7
	smpsPan             panCenter, $00
	smpsJump            BGM_AVZWater_FM1

; FM2 Data
BGM_AVZWater_FM2:
	smpsPan             panCenter, $00
	dc.b	nRst, $1E
	smpsSetvoice        $02
	smpsAlterVol        $11
	dc.b	nB4, $0A, nRst, $28, nB4, $1E, nGs4, $0A, nRst, $1E, nB4, $0A
	dc.b	nRst, $28, nB4, $1E, nGs4, $0A, nRst, $1E, nB4, $0A, nRst, $28
	dc.b	nB4, $1E, nGs4, $0A, nRst, $1E, nB4, $0A, nRst, $28, nB4, $1E
	dc.b	nGs4, $0A, nRst, $1E, nB4, $0A, nRst, $28, nB4, $1E, nGs4, $0A
	dc.b	nRst, $1E, nB4, $0A, nRst, $28, nB4, $1E, nGs4, $0A, nRst, $1E
	dc.b	nB4, $0A, nRst, $28, nB4, $1E, nGs4, $0A, nRst, $1E, nB4, $0A
	dc.b	nRst, $28, nB4, $1E, nGs4, $0A
	smpsSetvoice        $03
	smpsAlterVol        $FC
	dc.b	nE4, $14, nC5, $06, nRst, $04, nE5, $0A, nRst, nC5, $06, nRst
	dc.b	$04, nA4, $0A, nRst, nC5, $06, nRst, $04, nB4, $06, nC5, $04
	dc.b	nB4, $14, nE4, nC5, $06, nRst, $04, nE5, $0A, nRst, nC5, $06
	dc.b	nRst, $04, nA4, $0A, nRst, nC5, $06, nRst, $04, nB4, $06, nC5
	dc.b	$04, nB4, $14, nG5, $06, nRst, $04, nA5, $0A, nF5, nE5, $06
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF5, $03, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $09, nD5, $06, nRst, $04, nE5, $0A, nRst, nC5, $06, nRst
	dc.b	$04, nB4, $06, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, $03, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB4, $7F, nRst, $0A, nE4, $14, nC5, $06, nRst, $04, nE5, $0A
	dc.b	nRst, nC5, $06, nRst, $04, nA4, $0A, nRst, nC5, $06, nRst, $04
	dc.b	nB4, $06, nC5, $04, nB4, $14, nE4, nC5, $06, nRst, $04, nE5
	dc.b	$0A, nRst, nC5, $06, nRst, $04, nA4, $0A, nRst, nC5, $06, nRst
	dc.b	$04, nB4, $06, nC5, $04, nB4, $14, nG5, $06, nRst, $04, nA5
	dc.b	$0A, nF5, nE5, $06, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF5, $03, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $09, nD5, $06, nRst, $04, nE5, $0A, nRst, nC5, $06, nRst
	dc.b	$04, nB4, $06, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, $03, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB4, $7F, nRst, $0A
	smpsSetvoice        $04
	smpsAlterVol        $0B
	dc.b	nD2, $29, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nG1, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD1, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs0, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nFs0, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF0, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs0, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD0, nRst, $14
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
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
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs1, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs1, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs0, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE0, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs0, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD0, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs0, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, nRst, $18
	smpsAlterNote       $00
	dc.b	nD2, $29, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nG1, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nDs1, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD1, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs0, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nFs0, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF0, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs0, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD0, nRst, $14
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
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
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $02, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nA2, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nA2, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nGs2, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG2, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE2, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE2, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs2, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nCs2, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nB1, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nB1, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs1, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nGs1, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG1, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nFs1, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs1, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nF1, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE1, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD1, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nCs1, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC1, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC1, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nAs0, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nAs0, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA0, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA0, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nGs0, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nG0, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs0, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF0, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE0, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs0, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD0, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nCs0, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC0, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB0, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nB0, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC0, nRst, $18
	smpsSetvoice        $00
	smpsAlterVol        $E8
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_AVZWater_FM2

; FM3 Data
BGM_AVZWater_FM3:
	smpsPan             panCenter, $00
	dc.b	nRst, $1E
	smpsSetvoice        $02
	smpsAlterVol        $11
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nF4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nF4, $06, nFs4, $04, nF4, $06, nFs4, $04, nF4, $06, nFs4, $04
	smpsAlterVol        $F8
	dc.b	nFs4, $1E, nE4, $28
	smpsPan             panLeft, $00
	dc.b	nF4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nF4, $06, nFs4, $04, nF4, $06, nFs4, $04, nF4, $06, nFs4, $04
	smpsAlterVol        $F8
	dc.b	nFs4, $28, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nA4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nGs4, $06, nA4, $04, nGs4, $06, nA4, $04, nGs4, $06, nA4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nA4, $28
	smpsPan             panLeft, $00
	dc.b	nA4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nGs4, $06, nA4, $04, nGs4, $06, nA4, $04, nGs4, $06, nA4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nF4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nA4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nGs4, $06, nA4, $04, nGs4, $06, nA4, $04, nGs4, $06, nA4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nF4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nA4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nGs4, $06, nA4, $04, nGs4, $06, nA4, $04, nGs4, $06, nA4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nF4, $0A, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nF4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nF4, $06, nFs4, $04, nF4, $06, nFs4, $04, nF4, $06, nFs4, $04
	smpsAlterVol        $F8
	dc.b	nFs4, $1E, nE4, $28
	smpsPan             panLeft, $00
	dc.b	nF4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nF4, $06, nFs4, $04, nF4, $06, nFs4, $04, nF4, $06, nFs4, $04
	smpsAlterVol        $F8
	dc.b	nFs4, $28, nRst, $1E
	smpsPan             panRight, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $0A, nRst, $1E
	smpsPan             panLeft, $00
	dc.b	nG4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nG4, $06, nGs4, $04, nG4, $06, nGs4, $04, nG4, $06, nGs4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nE4, $28
	smpsPan             panRight, $00
	dc.b	nA4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nGs4, $06, nA4, $04, nGs4, $06, nA4, $04, nGs4, $06, nA4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nA4, $28
	smpsPan             panLeft, $00
	dc.b	nA4, $0A, nRst
	smpsAlterVol        $08
	dc.b	nGs4, $06, nA4, $04, nGs4, $06, nA4, $04, nGs4, $06, nA4, $04
	smpsAlterVol        $F8
	dc.b	nGs4, $1E, nF4, $0A, nF4, nRst, nF4, $06, nG4, $04, nF4, $06
	dc.b	nG4, $04, nF4, $0A
	smpsAlterVol        $08
	dc.b	smpsNoAttack, nF4, smpsNoAttack, nF4, $14
	smpsAlterVol        $F8
	dc.b	nF4, $06, nRst, $22, nD4, $1E, nCs4, $14, nD4, $06, nCs4, $04
	dc.b	nC4, $1E, nB3, $14, nG4, $0A
	smpsSetvoice        $00
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	smpsJump            BGM_AVZWater_FM3

; FM4 Data
BGM_AVZWater_FM4:
	smpsPan             panCenter, $00
	dc.b	nRst, $1E
	smpsSetvoice        $02
	smpsAlterVol        $11
	dc.b	nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A
	dc.b	nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28
	dc.b	nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E
	dc.b	nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A
	dc.b	nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E
	dc.b	nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A
	dc.b	nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28
	dc.b	nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E
	dc.b	nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A
	dc.b	nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E
	dc.b	nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A
	dc.b	nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28
	dc.b	nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E
	dc.b	nC4, $0A, nRst, $1E, nD4, $0A, nRst, $28, nD4, $1E, nC4, $28
	dc.b	nD4, $0A, nRst, $28, nD4, $1E, nC4, $0A, nRst, $1E, nE4, $0A
	dc.b	nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E, nE4, $0A, nRst, $28
	dc.b	nE4, $1E, nC4, $0A, nRst, $1E, nF4, $0A, nRst, $28, nF4, $1E
	dc.b	nD4, $28, nF4, $0A, nRst, $28, nF4, $1E, nD4, $0A, nRst, $1E
	dc.b	nF4, $0A, nRst, $28, nF4, $1E, nD4, $0A, nRst, $1E, nF4, $0A
	dc.b	nRst, $28, nF4, $1E, nD4, $0A, nRst, $1E, nD4, $0A, nRst, $28
	dc.b	nD4, $1E, nC4, $28, nD4, $0A, nRst, $28, nD4, $1E, nC4, $0A
	dc.b	nRst, $1E, nE4, $0A, nRst, $28, nE4, $1E, nC4, $0A, nRst, $1E
	dc.b	nE4, $0A, nRst, $28, nE4, $1E, nC4, $28, nF4, $0A, nRst, $28
	dc.b	nF4, $1E, nD4, $28, nF4, $0A, nRst, $28, nF4, $1E, nD4, $0A
	dc.b	nD4, nRst, nD4, $06, nE4, $04, nD4, $06, nE4, $04, nD4, $14
	dc.b	nD4, nD4, $06, nRst, $0E, nG4, $14, nF4, $1E, nE4, nDs4, $14
	dc.b	nE4, $06, nDs4, $04, nD4, $14, nD4, $0A
	smpsSetvoice        $00
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	smpsJump            BGM_AVZWater_FM4

; FM5 Data
BGM_AVZWater_FM5:
	smpsSetvoice        $01
	smpsAlterVol        $12
	smpsPan             panCenter, $00
	dc.b	nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $E7
	smpsPan             panLeft, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $E7
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	dc.b	nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $EF
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $E7
	smpsPan             panLeft, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $E7
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	dc.b	nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $EF
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $E7
	smpsPan             panLeft, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $E7
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	dc.b	nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $EF
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nA5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA5, $01
	smpsAlterVol        $E7
	smpsPan             panLeft, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5
	smpsAlterVol        $F8
	smpsPan             panRight, $00
	dc.b	nD5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nD5, $01
	smpsAlterVol        $DE
	smpsPan             panCenter, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5
	smpsAlterVol        $F8
	smpsPan             panLeft, $00
	dc.b	nCs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs5, $01
	smpsAlterVol        $EF
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $F0
	smpsPan             panRight, $00
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	smpsPan             panCenter, $00
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5
	smpsAlterVol        $EF
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs5, $01
	smpsAlterVol        $E7
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $F8
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $EF
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG5
	smpsAlterVol        $01
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF5, $01
	smpsAlterVol        $F0
	dc.b	nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5
	smpsSetvoice        $05
	smpsAlterVol        $E6
	smpsPan             panLeft, $00
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF3, $01
	smpsAlterVol        $E5
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG3
	smpsAlterVol        $DB
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4
	smpsAlterVol        $EE
	dc.b	nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA3
	smpsAlterVol        $01
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC4, $01
	smpsAlterVol        $E5
	dc.b	nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nB3
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE4, $01
	smpsAlterVol        $E5
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nG4
	smpsAlterVol        $01
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nGs4, $01
	smpsAlterVol        $01
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nF4
	smpsSetvoice        $00
	smpsAlterVol        $D2
	smpsPan             panCenter, $00
	smpsJump            BGM_AVZWater_FM5

; PSG1 Data
BGM_AVZWater_PSG1:
	dc.b	nRst, $10
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $0F
	smpsPSGAlterVol     $F8
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FF
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $07
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $7F, $3A
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $0F
	smpsPSGAlterVol     $F8
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $35
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $4F, nRst, $28
	smpsPSGAlterVol     $02
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FE
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1, $06
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1, $07
	smpsPSGAlterVol     $01
	dc.b	nE1, $03, nRst, $1E
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FE
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $07
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $FB
	dc.b	nE1, $02
	smpsPSGAlterVol     $01
	dc.b	nE1, $06
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $F7
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $06
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $FE
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3, $06
	smpsPSGAlterVol     $01
	dc.b	nC3, $02
	smpsPSGAlterVol     $FE
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3, $06
	smpsPSGAlterVol     $01
	dc.b	nA3, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $FF
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FF
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $06
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $0F
	smpsPSGAlterVol     $F8
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $35
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nB2, $4F, nRst, $10, nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $08, nRst, $61
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nGs2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	dc.b	nD2, $04
	smpsAlterNote       $02
	dc.b	nE2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nE2, $01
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
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $08, nRst, $7F, $56
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nD4, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4, $08, nRst, $07
	smpsPSGAlterVol     $F7
	dc.b	nC4, $05
	smpsPSGAlterVol     $02
	dc.b	nC4, $01
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4, $04
	smpsPSGAlterVol     $01
	dc.b	nC4, $08, nRst, $07
	smpsPSGAlterVol     $F7
	dc.b	nA3, $05
	smpsPSGAlterVol     $02
	dc.b	nA3, $01
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3, $04
	smpsPSGAlterVol     $01
	dc.b	nA3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nGs3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nF3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $08, nRst, $53
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $08, nRst, $57
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $08, nRst, $61
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nB2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nGs2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	dc.b	nD2, $04
	smpsAlterNote       $02
	dc.b	nE2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nE2, $01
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
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE2, $08, nRst, $7F, $56
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nD4, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD4, $08, nRst, $07
	smpsPSGAlterVol     $F7
	dc.b	nC4, $05
	smpsPSGAlterVol     $02
	dc.b	nC4, $01
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4
	smpsPSGAlterVol     $01
	dc.b	nC4, $04
	smpsPSGAlterVol     $01
	dc.b	nC4, $08, nRst, $07
	smpsPSGAlterVol     $F7
	dc.b	nA3, $05
	smpsPSGAlterVol     $02
	dc.b	nA3, $01
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3, $04
	smpsPSGAlterVol     $01
	dc.b	nA3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nGs3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs3, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $00
	dc.b	nF3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF3, $03
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $01, nRst, $04
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nF2, $01, nRst, $18
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nG2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG2, $08, nRst, $1F
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nD2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $02
	dc.b	nCs2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nCs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nCs2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nC2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC2, $08, nRst, $07
	smpsPSGAlterVol     $F7
	dc.b	nB2, $05
	smpsPSGAlterVol     $02
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $08, nRst, $07
	smpsPSGAlterVol     $F2
	smpsJump            BGM_AVZWater_PSG1

; PSG2 Data
BGM_AVZWater_PSG2:
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $FF
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $FF
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $0F
	smpsPSGAlterVol     $F8
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nGs2, $02
	smpsPSGAlterVol     $01
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FD
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $FF
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $07
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $7F, $3A
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $04
	smpsPSGAlterVol     $FF
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $FF
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $0F
	smpsPSGAlterVol     $F8
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nGs2, $02
	smpsPSGAlterVol     $01
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $FF
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $FF
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $35
	smpsPSGAlterVol     $FF
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	dc.b	nB2, $5F, nRst, $1E
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $FE
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1, $06
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1, $07
	smpsPSGAlterVol     $01
	dc.b	nE1, $03, nRst, $1E
	smpsPSGAlterVol     $FB
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $FE
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $07
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $FB
	dc.b	nE1, $02
	smpsPSGAlterVol     $01
	dc.b	nE1, $06
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $01
	dc.b	nE1
	smpsPSGAlterVol     $FD
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	dc.b	nB2, $03
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $06
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $FE
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $06
	smpsPSGAlterVol     $01
	dc.b	nE3, $02
	smpsPSGAlterVol     $FE
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3, $06
	smpsPSGAlterVol     $01
	dc.b	nC3, $02
	smpsPSGAlterVol     $FE
	dc.b	nA3
	smpsPSGAlterVol     $01
	dc.b	nA3, $06
	smpsPSGAlterVol     $01
	dc.b	nA3, $02
	smpsPSGAlterVol     $FE
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $06
	smpsPSGAlterVol     $01
	dc.b	nGs3, $02
	smpsPSGAlterVol     $FE
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3, $06
	smpsPSGAlterVol     $01
	dc.b	nF3, $02
	smpsPSGAlterVol     $FE
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $06
	smpsPSGAlterVol     $01
	dc.b	nD3, $02
	smpsPSGAlterVol     $FE
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $FF
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FF
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $06
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $FD
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $FF
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $FF
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $0F
	smpsPSGAlterVol     $F8
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nGs2, $02
	smpsPSGAlterVol     $01
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	dc.b	nGs2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $FE
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $06
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	dc.b	nA2, $02
	smpsPSGAlterVol     $01
	dc.b	nA2, $06
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FE
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $FF
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $FF
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $01
	dc.b	nB2, $06
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $35
	smpsPSGAlterVol     $FF
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	dc.b	nB2, $08
	smpsPSGAlterVol     $FF
	dc.b	nB2, $07
	smpsPSGAlterVol     $FF
	dc.b	nB2, $5F
	smpsPSGAlterVol     $FE
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $08
	smpsPSGAlterVol     $01
	dc.b	nD3, $61
	smpsPSGAlterVol     $F6
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	dc.b	nC3, $08
	smpsPSGAlterVol     $01
	dc.b	nC3, $07
	smpsPSGAlterVol     $F6
	dc.b	nB2, $05
	smpsPSGAlterVol     $02
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $08
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $F6
	dc.b	nGs2, $05
	smpsPSGAlterVol     $02
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $04
	smpsPSGAlterVol     $01
	dc.b	nGs2, $08
	smpsPSGAlterVol     $01
	dc.b	nGs2, $07
	smpsPSGAlterVol     $F6
	dc.b	nF2, $05
	smpsPSGAlterVol     $02
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $01
	dc.b	nF2, $08
	smpsPSGAlterVol     $01
	dc.b	nF2, $07
	smpsPSGAlterVol     $F6
	dc.b	nD2, $05
	smpsPSGAlterVol     $02
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nE2, $01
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
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $7F, $54
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $07
	smpsPSGAlterVol     $F6
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	dc.b	nC3, $08
	smpsPSGAlterVol     $01
	dc.b	nC3, $07
	smpsPSGAlterVol     $F6
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $08
	smpsPSGAlterVol     $01
	dc.b	nD3, $07
	smpsPSGAlterVol     $F6
	dc.b	nD4, $05
	smpsPSGAlterVol     $02
	dc.b	nD4, $01
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4, $04
	smpsPSGAlterVol     $01
	dc.b	nD4, $08
	smpsPSGAlterVol     $01
	dc.b	nD4, $07
	smpsPSGAlterVol     $F6
	smpsAlterNote       $FF
	dc.b	nC4, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4, $07
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nA3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nA3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $07
	smpsPSGAlterVol     $F6
	dc.b	nGs3, $05
	smpsPSGAlterVol     $02
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $04
	smpsPSGAlterVol     $01
	dc.b	nGs3, $08
	smpsPSGAlterVol     $01
	dc.b	nGs3, $07
	smpsPSGAlterVol     $F6
	dc.b	nF3, $05
	smpsPSGAlterVol     $02
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3, $04
	smpsPSGAlterVol     $01
	dc.b	nF3, $08
	smpsPSGAlterVol     $01
	dc.b	nF3, $07
	smpsPSGAlterVol     $F6
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $FE
	dc.b	nE3, $05
	smpsPSGAlterVol     $02
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $08
	smpsPSGAlterVol     $01
	dc.b	nE3, $51
	smpsPSGAlterVol     $F6
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $FA
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $FA
	dc.b	nE3, $05
	smpsPSGAlterVol     $02
	dc.b	nE3, $01
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsPSGAlterVol     $01
	dc.b	nE3, $04
	smpsPSGAlterVol     $01
	dc.b	nE3, $08
	smpsPSGAlterVol     $01
	dc.b	nE3, $57
	smpsPSGAlterVol     $F6
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $08
	smpsPSGAlterVol     $01
	dc.b	nD3, $61
	smpsPSGAlterVol     $F6
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	dc.b	nC3, $08
	smpsPSGAlterVol     $01
	dc.b	nC3, $07
	smpsPSGAlterVol     $F6
	dc.b	nB2, $05
	smpsPSGAlterVol     $02
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2, $04
	smpsPSGAlterVol     $01
	dc.b	nB2, $08
	smpsPSGAlterVol     $01
	dc.b	nB2, $07
	smpsPSGAlterVol     $F6
	dc.b	nGs2, $05
	smpsPSGAlterVol     $02
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $04
	smpsPSGAlterVol     $01
	dc.b	nGs2, $08
	smpsPSGAlterVol     $01
	dc.b	nGs2, $07
	smpsPSGAlterVol     $F6
	dc.b	nF2, $05
	smpsPSGAlterVol     $02
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $01
	dc.b	nF2, $08
	smpsPSGAlterVol     $01
	dc.b	nF2, $07
	smpsPSGAlterVol     $F6
	dc.b	nD2, $05
	smpsPSGAlterVol     $02
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nE2, $01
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
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $7F, $54
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD3, $07
	smpsPSGAlterVol     $F6
	dc.b	nC3, $05
	smpsPSGAlterVol     $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsPSGAlterVol     $01
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	dc.b	nC3, $08
	smpsPSGAlterVol     $01
	dc.b	nC3, $07
	smpsPSGAlterVol     $F6
	dc.b	nD3, $05
	smpsPSGAlterVol     $02
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $04
	smpsPSGAlterVol     $01
	dc.b	nD3, $08
	smpsPSGAlterVol     $01
	dc.b	nD3, $07
	smpsPSGAlterVol     $F6
	dc.b	nD4, $05
	smpsPSGAlterVol     $02
	dc.b	nD4, $01
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4, $04
	smpsPSGAlterVol     $01
	dc.b	nD4, $08
	smpsPSGAlterVol     $01
	dc.b	nD4, $07
	smpsPSGAlterVol     $F6
	smpsAlterNote       $FF
	dc.b	nC4, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nC4, $07
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nA3, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nA3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA3, $07
	smpsPSGAlterVol     $F6
	dc.b	nGs3, $05
	smpsPSGAlterVol     $02
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3, $04
	smpsPSGAlterVol     $01
	dc.b	nGs3, $08
	smpsPSGAlterVol     $01
	dc.b	nGs3, $07
	smpsPSGAlterVol     $F6
	dc.b	nF3, $05
	smpsPSGAlterVol     $02
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3, $04
	smpsPSGAlterVol     $01
	dc.b	nF3, $08
	smpsPSGAlterVol     $01
	dc.b	nF3, $07
	smpsPSGAlterVol     $F6
	dc.b	nD2, $05
	smpsPSGAlterVol     $02
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01, nRst, $04
	smpsPSGAlterVol     $F7
	dc.b	nD2, $05
	smpsPSGAlterVol     $02
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2, $01, nRst, $18
	smpsPSGAlterVol     $F7
	dc.b	nD2, $05
	smpsPSGAlterVol     $02
	dc.b	nD2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nE2, $01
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
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $0B
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nD2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $05
	smpsPSGAlterVol     $F7
	dc.b	nF2
	smpsPSGAlterVol     $02
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $04
	smpsPSGAlterVol     $01
	dc.b	nF2, $08
	smpsPSGAlterVol     $01
	dc.b	nF2, $07
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nE2, $01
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
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $07
	smpsPSGAlterVol     $F6
	smpsAlterNote       $00
	dc.b	nDs2, $05
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $08
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $07
	smpsPSGAlterVol     $F6
	dc.b	nG2, $05
	smpsPSGAlterVol     $02
	dc.b	nG2, $01
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $04
	smpsPSGAlterVol     $01
	dc.b	nG2, $08
	smpsPSGAlterVol     $01
	dc.b	nG2, $07
	smpsPSGAlterVol     $F6
	smpsJump            BGM_AVZWater_PSG2

; PSG3 Data
BGM_AVZWater_PSG3:
	smpsPSGform         $E7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0C
	smpsPSGAlterVol     $F3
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F3
	smpsJump            BGM_AVZWater_PSG3

; DAC Data
BGM_AVZWater_DAC:
	smpsCall	BGM_AVZWater_Call00
	smpsLoop	$00, $07, BGM_AVZWater_DAC
	dc.b	dDanceKick, $1E, dDanceHiTom, $14, dDanceMidTom, $0A, dDanceSnare
	dc.b	dDanceSnare, dDanceLowTom, dDanceSnare, dDanceSnare, dDanceLowTom
	smpsLoop	$01, $03, BGM_AVZWater_DAC

BGM_AVZWater_DAC_Loop:
	smpsCall	BGM_AVZWater_Call00
	smpsLoop	$00, $06, BGM_AVZWater_DAC_Loop
	dc.b	dDanceSnare, $14, dDanceSnare, $0A, dDanceHiTom, $14, dDanceMidTom, $1E
	dc.b	dDanceLowTom, $0A, dDanceSnare, $14, dDanceKick, $0A, dDanceSnare, $1E
	dc.b	dDanceHiTom, $14, dDanceMidTom, $0A, dDanceSnare, dDanceSnare, dDanceLowTom
	dc.b	dDanceSnare, dDanceSnare, dDanceLowTom
	smpsJump	BGM_AVZWater_DAC

BGM_AVZWater_Call00:
	dc.b	dDanceKick, $1E, dDanceHiTom, $14, dDanceMidTom, $1E, dDanceLowTom, $0A
	dc.b	dDanceSnare, $14, dDanceKick, $0A
	smpsReturn

BGM_AVZWater_Voices:
;	Voice $00
;	$3B
;	$63, $31, $20, $31, 	$1F, $5F, $5F, $5F, 	$10, $0C, $09, $09
;	$06, $00, $00, $00, 	$69, $49, $19, $19, 	$1E, $26, $1E, $00
	smpsVcAlgorithm     $03
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $02, $03, $06
	smpsVcCoarseFreq    $01, $00, $01, $03
	smpsVcRateScale     $01, $01, $01, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $09, $09, $0C, $10
	smpsVcDecayRate2    $00, $00, $00, $06
	smpsVcDecayLevel    $01, $01, $04, $06
	smpsVcReleaseRate   $09, $09, $09, $09
	smpsVcTotalLevel    $00, $1E, $26, $1E

;	Voice $01
;	$1D
;	$0C, $03, $32, $71, 	$1F, $1F, $1F, $1F, 	$0C, $0F, $0C, $06
;	$00, $04, $04, $04, 	$59, $B5, $C8, $B8, 	$26, $00, $00, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $03
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $03, $00, $00
	smpsVcCoarseFreq    $01, $02, $03, $0C
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $06, $0C, $0F, $0C
	smpsVcDecayRate2    $04, $04, $04, $00
	smpsVcDecayLevel    $0B, $0C, $0B, $05
	smpsVcReleaseRate   $08, $08, $05, $09
	smpsVcTotalLevel    $00, $00, $00, $26

;	Voice $02
;	$34
;	$3F, $31, $76, $72, 	$96, $90, $53, $90, 	$10, $0A, $12, $0B
;	$07, $0D, $07, $0C, 	$F3, $A7, $83, $A7, 	$24, $00, $1A, $01
	smpsVcAlgorithm     $04
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $03, $03
	smpsVcCoarseFreq    $02, $06, $01, $0F
	smpsVcRateScale     $02, $01, $02, $02
	smpsVcAttackRate    $10, $13, $10, $16
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0B, $12, $0A, $10
	smpsVcDecayRate2    $0C, $07, $0D, $07
	smpsVcDecayLevel    $0A, $08, $0A, $0F
	smpsVcReleaseRate   $07, $03, $07, $03
	smpsVcTotalLevel    $01, $1A, $00, $24

;	Voice $03
;	$3A
;	$01, $06, $20, $02, 	$5A, $0E, $4D, $D3, 	$07, $0E, $0E, $03
;	$00, $00, $00, $00, 	$6F, $FF, $1F, $0F, 	$18, $28, $27, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $02, $00, $00
	smpsVcCoarseFreq    $02, $00, $06, $01
	smpsVcRateScale     $03, $01, $00, $01
	smpsVcAttackRate    $13, $0D, $0E, $1A
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $07
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $06
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $27, $28, $18

;	Voice $04
;	$39
;	$32, $34, $34, $32, 	$06, $1F, $15, $0B, 	$00, $00, $00, $01
;	$00, $06, $00, $00, 	$83, $47, $56, $07, 	$1A, $19, $17, $00
	smpsVcAlgorithm     $01
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $03
	smpsVcCoarseFreq    $02, $04, $04, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $0B, $15, $1F, $06
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $01, $00, $00, $00
	smpsVcDecayRate2    $00, $00, $06, $00
	smpsVcDecayLevel    $00, $05, $04, $08
	smpsVcReleaseRate   $07, $06, $07, $03
	smpsVcTotalLevel    $00, $17, $19, $1A

;	Voice $05
;	$39
;	$0D, $02, $01, $01, 	$9F, $1F, $1F, $5F, 	$0A, $09, $09, $04
;	$08, $07, $07, $07, 	$24, $24, $24, $28, 	$22, $24, $26, $00
	smpsVcAlgorithm     $01
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $01, $02, $0D
	smpsVcRateScale     $01, $00, $00, $02
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $04, $09, $09, $0A
	smpsVcDecayRate2    $07, $07, $07, $08
	smpsVcDecayLevel    $02, $02, $02, $02
	smpsVcReleaseRate   $08, $04, $04, $04
	smpsVcTotalLevel    $00, $26, $24, $22

