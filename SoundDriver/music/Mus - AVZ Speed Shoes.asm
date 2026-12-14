BGM_AVZShoes_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_AVZShoes_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_AVZShoes_DAC
	smpsHeaderFM        BGM_AVZShoes_FM1,	$00, $00
	smpsHeaderFM        BGM_AVZShoes_FM2,	$00, $00
	smpsHeaderFM        BGM_AVZShoes_FM3,	$00, $00
	smpsHeaderFM        BGM_AVZShoes_FM4,	$00, $00
	smpsHeaderFM        BGM_AVZShoes_FM5,	$00, $00
	smpsHeaderPSG       BGM_AVZShoes_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_AVZShoes_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_AVZShoes_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_AVZShoes_FM1:
	smpsPan             panCenter, $00
	dc.b	nRst, $60
	smpsSetvoice        $00
	smpsAlterVol        $0C
	dc.b	nG2, $12, nRst, $06, nG2, $09, nRst, $03, nG2, nRst, nG2, nRst
	dc.b	nD2, $06, nRst, nD2, nRst, nD2, $12, nRst, $06, nC2, $0F, nRst
	dc.b	$03, nD2, $12, nDs2, $0C
	smpsAlterNote       $2D
	dc.b	nDs2, $09, nRst, $03
	smpsAlterNote       $00
	dc.b	nF2, $09, nRst, $03, nFs2, $09, nRst, $03, nFs2, $09, nRst, $03
	dc.b	nG2, $12, nRst, $06, nG2, $09, nRst, $03, nG2, nRst, nG2, nRst
	dc.b	nD2, $06, nRst, nD2, nRst, nD2, $12, nRst, $06, nC2, $0F, nRst
	dc.b	$03, nD2, $12, nDs2, $0C
	smpsAlterNote       $2D
	dc.b	nDs2, $09, nRst, $03
	smpsAlterNote       $00
	dc.b	nF2, $09, nRst, $03, nFs2, $09, nRst, $03, nFs2, $09, nRst, $03
	dc.b	nG2, $0C, nG2, nG3, $06, nRst, nC2, nD2, nDs2, $0C, nD2, $06
	dc.b	nRst, nD2, nRst, $12, nC2, $03, nRst, nC2, nRst, nC2, nRst, $09
	dc.b	nD2, $06, nRst, nDs2, $03, nRst, nDs2, $06
	smpsAlterNote       $2D
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nF2, $03, nRst, nFs2, $0C, nFs3, $06, nRst, nFs2, $0C, nG2, nG2
	dc.b	nG3, $06, nRst, nC2, nD2, nDs2, $0C, nD2, $06, nRst, nD2, nRst
	dc.b	$12, nC2, $03, nRst, nC2, nRst, nC2, nRst, $09, nD2, $06, nRst
	dc.b	nDs2, $03, nRst, nDs2, $06
	smpsAlterNote       $2D
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nF2, $03, nRst, nFs2, $0C, nFs3, $06, nRst, nFs2, $0C, nG2, nG2
	dc.b	nG3, $06, nRst, nC2, nD2, nDs2, $0C, nD2, $06, nRst, nD2, nRst
	dc.b	$12, nC2, $03, nRst, nC2, nRst, nC2, nRst, $09, nD2, $06, nRst
	dc.b	nDs2, $03, nRst, nDs2, $06
	smpsAlterNote       $2D
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nF2, $03, nRst, nFs2, $0C, nFs3, $06, nRst, nFs2, $0C, nG2, nG2
	dc.b	nG3, $06, nRst, nC2, nD2, nDs2, $0C, nD2, $06, nRst, nD2, nRst
	dc.b	$12, nC2, $03, nRst, nC2, nRst, nC2, nRst, $09, nD2, $06, nRst
	dc.b	nDs2, $03, nRst, nDs2, $06
	smpsAlterNote       $2D
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nF2, $03, nRst, nFs2, $0C, nFs3, $06, nRst, nFs2, $0C, nG2, $18
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG2, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nFs2, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nFs2, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nF2, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nF2, $01, smpsNoAttack
	smpsAlterNote       $2B
	dc.b	nDs2, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nDs2, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD2, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD2, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nC2, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC2, $02, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $3E
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nAs1, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA1, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nA1, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nGs1, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nGs1, $01, nRst, $7F, $11
	smpsStop

; FM2 Data
BGM_AVZShoes_FM2:
	smpsPan             panCenter, $00
	dc.b	nRst, $60
	smpsSetvoice        $01
	smpsAlterVol        $08
	dc.b	nG5, $7F, smpsNoAttack, $05, nFs5, $06, nG5, nFs5, nG5, nFs5, nG5, nFs5
	dc.b	nG5, nD5, nFs5, nG5, $24, nDs5, $06, nG5, nD6, $25, smpsNoAttack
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
	smpsAlterNote       $EB
	dc.b	nDs6, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs6, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs6, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs6, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD6, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $21
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $7C
	dc.b	nAs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nAs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nAs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nAs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $7F
	dc.b	nAs5, $01
	smpsSetvoice        $04
	smpsAlterVol        $FD
	smpsAlterNote       $00
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $6E, nC5, $18, nD5, nDs5, nG5, $06, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nGs5, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $1A, nC5, $06, nD5, nDs5, $18, nD5, $0D, smpsNoAttack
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
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $21
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $7C
	dc.b	nAs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $7F
	dc.b	nAs4, $01
	smpsAlterVol        $F8
	smpsAlterNote       $00
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $6E, nC5, $18, nD5, nDs5, nG5, $06, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nGs5, $02, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $1A, nC5, $06, nD5, nDs5, $18, nD5, $0D, smpsNoAttack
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
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $21
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $7C
	dc.b	nAs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $7F
	dc.b	nAs4, $01
	smpsAlterVol        $F8
	smpsAlterNote       $00
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $13
	dc.b	nF5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nFs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nF5, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nDs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nD5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $7A
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $6A
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $4B
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $38
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsStop

; FM3 Data
BGM_AVZShoes_FM3:
	smpsPan             panCenter, $00
	dc.b	nRst, $63
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $03
	smpsSetvoice        $01
	smpsAlterVol        $11
	smpsAlterNote       $FB
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG5, $02, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG5, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nG5, $01
	smpsAlterNote       $FC
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01
	smpsAlterNote       $FB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01
	smpsAlterNote       $FC
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01
	smpsAlterNote       $FB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01
	smpsAlterNote       $FC
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01
	smpsAlterNote       $FB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01
	smpsAlterNote       $FC
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01
	smpsAlterNote       $FB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01
	smpsAlterNote       $FC
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01
	smpsAlterNote       $FC
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01
	smpsAlterNote       $FB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5, $02
	smpsAlterNote       $FC
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs5, $01
	smpsAlterNote       $FB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nG5, $01
	smpsAlterNote       $FC
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD6, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD6, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD6, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD6, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $1C
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $25
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nD6, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nD6, $01, smpsNoAttack
	smpsAlterNote       $1F
	dc.b	nC6, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC6, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC6, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nAs5, smpsNoAttack, nAs5, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $7D
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $7E
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $7C
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $7A
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $78
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nAs5, $01
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsPan             panLeft, $00
	smpsAlterNote       $FA
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD5, $6E, nC5, $18, nD5, nDs5
	smpsAlterNote       $FB
	dc.b	nG5, $06, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs5, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG5, $1A
	smpsAlterNote       $FC
	dc.b	nC5, $06, nD5, nDs5, $18, nD5, $0D, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC5, $02, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $20
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01
	smpsAlterVol        $FD
	smpsAlterNote       $FA
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD5, $6E, nC5, $18, nD5, nDs5
	smpsAlterNote       $FB
	dc.b	nG5, $06, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nGs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs5, $02, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG5, $1A
	smpsAlterNote       $FC
	dc.b	nC5, $06, nD5, nDs5, $18, nD5, $0D, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD5, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $20
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC5, $02, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nC5, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $20
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $22
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1E
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC5, $01
	smpsAlterVol        $FC
	smpsAlterNote       $FA
	dc.b	nF5, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nF5, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nG5, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nFs5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs5, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nG5, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nG5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF5, $01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nDs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $27
	dc.b	nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nC5, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $74
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $63
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $33
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nAs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nG4
	smpsAlterVol        $01
	dc.b	nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $01
	smpsStop

; FM4 Data
BGM_AVZShoes_FM4:
	smpsPan             panCenter, $00
	dc.b	nRst, $60
	smpsSetvoice        $02
	smpsAlterVol        $15
	smpsPan             panLeft, $00
	dc.b	nG3, $18, nC3, nDs3, nD3, nC3, nD3, nDs3, nFs3, nG3, nC3, nDs3
	dc.b	nD3, nC3, nD3, nDs3, nFs3
	smpsSetvoice        $03
	smpsAlterVol        $09
	smpsPan             panCenter, $00
	dc.b	nD4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nAs3, $01
	smpsAlterNote       $00
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nG5, $06, nRst, nG5, nRst, $1E
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nA5, $06, nRst, nA5, nRst, $12
	dc.b	nD4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nAs3, $01
	smpsAlterNote       $00
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nG5, $06, nRst, nG5, nRst, $1E
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nA5, $06, nRst, nA5, nRst, $12
	dc.b	nD4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nAs3, $01
	smpsAlterNote       $00
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nG5, $06, nRst, nG5, nRst, $1E
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nA5, $06, nRst, nA5, nRst, $12
	dc.b	nD4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $02, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nAs3, $01
	smpsAlterNote       $00
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nG5, $06, nRst, nG5, nRst, $1E
	dc.b	nG5, $06, nRst, nG5, nRst, $1E, nA5, $06, nRst, nA5, nRst, $12
	dc.b	nC4, $04, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $0F, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nC4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, nRst, $7F, $29
	smpsStop

; FM5 Data
BGM_AVZShoes_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $6C
	smpsSetvoice        $03
	smpsAlterVol        $16
	smpsPan             panRight, $00
	dc.b	nD5, $06, nRst, nD5, nRst, $1E, nFs5, $06, nRst, nG5, nRst, nD5
	dc.b	nRst, nDs5, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $2D
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, nD5, $06, nC5, nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $29, nDs4, $03, nRst
	smpsAlterNote       $2D
	dc.b	nDs4, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, $0F, nD5, $06, nRst, nD5, nRst, $1E, nFs5
	dc.b	$06, nRst, nG5, nRst, nD5, nRst, nDs5, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $2D
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, nD5, $06, nC5, nD5, $03, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs5, $02, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $29, nDs4, $03, nRst
	smpsAlterNote       $2D
	dc.b	nDs4, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, nAs4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4
	smpsAlterNote       $00
	dc.b	nD5, $06, nRst, nD5, nRst, nC4, nD4, nDs4, $0C, nD5, $06, nRst
	dc.b	nC5, nRst, nD4, $0C, nC4, nD4, $06, nRst, nD4, nRst, nDs4, nF4
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $0B, nFs5, $06, nRst, nFs5, nRst, nFs4, $0C, nAs4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4
	smpsAlterNote       $00
	dc.b	nD5, $06, nRst, nD5, nRst, nC4, nD4, nDs4, $0C, nD5, $06, nRst
	dc.b	nC5, nRst, nD4, $0C, nC4, nD4, $06, nRst, nD4, nRst, nDs4, nF4
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $0B, nFs5, $06, nRst, nFs5, nRst, nFs4, $0C, nAs4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4
	smpsAlterNote       $00
	dc.b	nD5, $06, nRst, nD5, nRst, nC4, nD4, nDs4, $0C, nD5, $06, nRst
	dc.b	nC5, nRst, nD4, $0C, nC4, nD4, $06, nRst, nD4, nRst, nDs4, nF4
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $0B, nFs5, $06, nRst, nFs5, nRst, nFs4, $0C, nAs4, $06, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4
	smpsAlterNote       $00
	dc.b	nD5, $06, nRst, nD5, nRst, nC4, nD4, nDs4, $0C, nD5, $06, nRst
	dc.b	nC5, nRst, nD4, $0C, nC4, nD4, $06, nRst, nD4, nRst, nDs4, nF4
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $0B, nFs5, $06, nRst, nFs5, nRst, nFs4, $0C, nA4, $03, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $11, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4, $01, nRst, $7F, $29
	smpsStop

; PSG1 Data
BGM_AVZShoes_PSG1:
	dc.b	nRst, $7F, $7F, $7F, $63
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nD3, $06
	smpsAlterNote       $00
	dc.b	nDs3, $03
	smpsAlterNote       $01
	dc.b	nD3, $6F
	smpsAlterNote       $00
	dc.b	nC3, $18
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nG3, $06, nGs3, $03, nG3, $1B
	smpsAlterNote       $00
	dc.b	nC3, $06
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nDs3, $18
	smpsAlterNote       $01
	dc.b	nD3, $7E
	smpsAlterNote       $00
	dc.b	nDs3, $03
	smpsAlterNote       $01
	dc.b	nD3, $6F
	smpsAlterNote       $00
	dc.b	nC3, $18
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nD3, $06, nG3, nD3, nG3, nD3, $48, nG3, $06, nGs3, nG3, nGs3
	dc.b	nG3
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $01
	dc.b	nD3, $03
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nD3, $09
	smpsAlterNote       $00
	dc.b	nDs3, $03
	smpsAlterNote       $01
	dc.b	nD3, $12, nRst, $7F, $41
	smpsStop

; PSG2 Data
BGM_AVZShoes_PSG2:
	dc.b	nRst, $6C
	smpsPSGAlterVol     $05
	dc.b	nG4, $03, nRst, nG4, nRst, nG4, nRst, $09, nG4, $03, nRst, $15
	dc.b	nD4, $03, nRst, nD4, nRst, nDs4, nRst, $09, nD4, $03, nRst, $15
	smpsAlterNote       $FF
	dc.b	nC4, $03, nRst
	smpsAlterNote       $FF
	dc.b	nC4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst, $0F
	smpsAlterNote       $FF
	dc.b	nE4, $03, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, nFs4, nRst, $27, nG4, $03, nRst, nG4, nRst
	dc.b	nG4, nRst, $09, nG4, $03, nRst, $15, nD4, $03, nRst, nD4, nRst
	dc.b	nDs4, nRst, $09, nD4, $03, nRst, $15
	smpsAlterNote       $FF
	dc.b	nC4, $03, nRst
	smpsAlterNote       $FF
	dc.b	nC4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst, $0F
	smpsAlterNote       $FF
	dc.b	nE4, $03, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, nFs4, nRst, $27, nG4, $03, nRst, nG4, nRst
	dc.b	nG4, nRst, $09, nG4, $03, nRst, $15, nD4, $03, nRst, nD4, nRst
	dc.b	nDs4, nRst, $09, nD4, $03, nRst, $15
	smpsAlterNote       $FF
	dc.b	nC4, $03, nRst
	smpsAlterNote       $FF
	dc.b	nC4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst, $0F
	smpsAlterNote       $FF
	dc.b	nE4, $03, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, nFs4, nRst, $27, nG4, $03, nRst, nG4, nRst
	dc.b	nG4, nRst, $09, nG4, $03, nRst, $15, nD4, $03, nRst, nD4, nRst
	dc.b	nDs4, nRst, $09, nD4, $03, nRst, $15
	smpsAlterNote       $FF
	dc.b	nC4, $03, nRst
	smpsAlterNote       $FF
	dc.b	nC4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst, $0F
	smpsAlterNote       $FF
	dc.b	nE4, $03, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, nFs4, nRst, $27, nG4, $03, nRst, nG4, nRst
	dc.b	nG4, nRst, $09, nG4, $03, nRst, $15, nD4, $03, nRst, nD4, nRst
	dc.b	nDs4, nRst, $09, nD4, $03, nRst, $15
	smpsAlterNote       $FF
	dc.b	nC4, $03, nRst
	smpsAlterNote       $FF
	dc.b	nC4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst, $0F
	smpsAlterNote       $FF
	dc.b	nE4, $03, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, nFs4, nRst, $27, nG4, $03, nRst, nG4, nRst
	dc.b	nG4, nRst, $09, nG4, $03, nRst, $15, nD4, $03, nRst, nD4, nRst
	dc.b	nDs4, nRst, $09, nD4, $03, nRst, $15
	smpsAlterNote       $FF
	dc.b	nC4, $03, nRst
	smpsAlterNote       $FF
	dc.b	nC4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst
	smpsAlterNote       $00
	dc.b	nD4, nRst, $0F
	smpsAlterNote       $FF
	dc.b	nE4, $03, nRst
	smpsAlterNote       $00
	dc.b	nF4, nRst, nFs4, nRst, nFs4, nRst, $27, nG4, $03, nRst, nG4, nRst
	dc.b	nG4, nRst, $09, nG4, $03, nRst, $7F, $1A
	smpsStop

; PSG3 Data
BGM_AVZShoes_PSG3:
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F9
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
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
	dc.b	nMaxPSG, nRst, $02
	smpsPSGAlterVol     $F6
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F2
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $7F, $20
	smpsStop

; DAC Data
BGM_AVZShoes_DAC:
	dc.b	dDanceKick, $0C, dDanceSnare, dDanceSnare, dDanceKick, $03, dDanceKick, dDanceKick, dDanceKick, dDanceSnare, $0C, dDanceSnare
	dc.b	dDanceSnare, $06, dDanceSnare, dDanceKick, $0C, dDanceSnare, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare
	dc.b	dDanceKick, $06, dDanceKick, $03, dDanceKick, dDanceSnare, $0C, dDanceKick, dDanceSnare, dDanceKick, dDanceKick, dDanceSnare
	dc.b	dDanceKick, dDanceSnare, $06, dDanceSnare, dDanceSnare, $0C, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare, dDanceKick, dDanceSnare
	dc.b	dDanceKick, $06, dDanceKick, $03, dDanceKick, dDanceSnare, $0C, dDanceKick, dDanceSnare, dDanceKick, dDanceKick, dDanceSnare
	dc.b	dDanceKick, dDanceSnare, $06, dDanceSnare, dDanceKick, $0C, dDanceKick, $06, dDanceKick, dDanceSnare, $0C, dDanceKick
	dc.b	dDanceKick, dDanceSnare, dDanceSnare, dDanceKick, dDanceKick, dDanceKick, $06, dDanceKick, dDanceSnare, $0C, dDanceKick, $06
	dc.b	dDanceKick, dDanceKick, $0C, dDanceSnare, dDanceSnare, dDanceKick, $06, dDanceKick, dDanceKick, $0C, dDanceKick, $06
	dc.b	dDanceKick, dDanceSnare, $0C, dDanceKick, dDanceKick, dDanceSnare, dDanceSnare, dDanceKick, dDanceKick, dDanceKick, $06, dDanceKick
	dc.b	dDanceSnare, $0C, dDanceKick, $06, dDanceKick, dDanceKick, $0C, dDanceSnare, dDanceSnare, dDanceKick, $06, dDanceKick
	dc.b	dDanceKick, $0C, dDanceKick, $06, dDanceKick, dDanceSnare, $0C, dDanceKick, dDanceKick, dDanceSnare, dDanceSnare, dDanceKick
	dc.b	dDanceKick, dDanceKick, $06, dDanceKick, dDanceSnare, $0C, dDanceKick, $06, dDanceKick, dDanceKick, $0C, dDanceSnare
	dc.b	dDanceSnare, dDanceKick, $06, dDanceKick, dDanceKick, $0C, dDanceKick, $06, dDanceKick, dDanceSnare, $0C, dDanceKick
	dc.b	dDanceKick, dDanceSnare, dDanceSnare, dDanceKick, dDanceKick, dDanceKick, $06, dDanceKick, dDanceSnare, $0C, dDanceKick, $06
	dc.b	dDanceKick, dDanceKick, $0C, dDanceSnare, dDanceSnare, dDanceKick, $06, dDanceKick, dDanceCrash, $7F, nRst, $41
	smpsStop

BGM_AVZShoes_Voices:
;	Voice $00
;	$3C
;	$01, $00, $00, $00, 	$1F, $1F, $15, $1F, 	$11, $0D, $12, $05
;	$07, $04, $09, $00, 	$55, $3A, $25, $1A, 	$1A, $42, $07, $00
	smpsVcAlgorithm     $04
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $00, $00, $00, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $15, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $12, $0D, $11
	smpsVcDecayRate2    $00, $09, $04, $07
	smpsVcDecayLevel    $01, $02, $03, $05
	smpsVcReleaseRate   $0A, $05, $0A, $05
	smpsVcTotalLevel    $00, $07, $42, $1A

;	Voice $01
;	$06
;	$62, $23, $13, $71, 	$0D, $0D, $4D, $0E, 	$09, $06, $06, $06
;	$00, $00, $00, $00, 	$1F, $2F, $2F, $2F, 	$10, $15, $18, $00
	smpsVcAlgorithm     $06
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $01, $02, $06
	smpsVcCoarseFreq    $01, $03, $03, $02
	smpsVcRateScale     $00, $01, $00, $00
	smpsVcAttackRate    $0E, $0D, $0D, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $06, $06, $06, $09
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $02, $02, $02, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $18, $15, $10

;	Voice $02
;	$3A
;	$69, $70, $50, $60, 	$1C, $18, $1A, $18, 	$10, $0C, $02, $09
;	$08, $06, $06, $03, 	$F9, $56, $06, $06, 	$28, $15, $14, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $06, $05, $07, $06
	smpsVcCoarseFreq    $00, $00, $00, $09
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $18, $1A, $18, $1C
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $09, $02, $0C, $10
	smpsVcDecayRate2    $03, $06, $06, $08
	smpsVcDecayLevel    $00, $00, $05, $0F
	smpsVcReleaseRate   $06, $06, $06, $09
	smpsVcTotalLevel    $00, $14, $15, $28

;	Voice $03
;	$3D
;	$01, $21, $51, $01, 	$12, $14, $14, $0F, 	$0A, $05, $05, $05
;	$00, $00, $00, $00, 	$2B, $2B, $2B, $1B, 	$19, $00, $00, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $05, $02, $00
	smpsVcCoarseFreq    $01, $01, $01, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $0F, $14, $14, $12
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $05, $05, $0A
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $01, $02, $02, $02
	smpsVcReleaseRate   $0B, $0B, $0B, $0B
	smpsVcTotalLevel    $00, $00, $00, $19

;	Voice $04
;	$3A
;	$21, $78, $21, $72, 	$1E, $1E, $1E, $10, 	$1F, $1F, $1F, $0F
;	$00, $00, $00, $02, 	$0F, $0F, $0F, $1F, 	$18, $24, $22, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $02, $07, $02
	smpsVcCoarseFreq    $02, $01, $08, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $10, $1E, $1E, $1E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0F, $1F, $1F, $1F
	smpsVcDecayRate2    $02, $00, $00, $00
	smpsVcDecayLevel    $01, $00, $00, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $22, $24, $18

