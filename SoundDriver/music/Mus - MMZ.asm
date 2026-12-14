BGM_MMZ_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_MMZ_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_MMZ_DAC
	smpsHeaderFM        BGM_MMZ_FM1,	$00, $00
	smpsHeaderFM        BGM_MMZ_FM2,	$00, $00
	smpsHeaderFM        BGM_MMZ_FM3,	$00, $00
	smpsHeaderFM        BGM_MMZ_FM4,	$00, $00
	smpsHeaderFM        BGM_MMZ_FM5,	$00, $00
	smpsHeaderPSG       BGM_MMZ_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_MMZ_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_MMZ_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_MMZ_FM1:
	smpsSetvoice        $00
	smpsPan             panCenter, $00
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18

BGM_MMZ_Jump05:
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nAs2, $0E, nRst, $0A, nF2, $18, nC3, $0E, nRst, $0A, nG2, $18
	dc.b	nD3, $0E, nRst, $0A, nA2, $18, nC3, $0E, nRst, $0A, nG2, $18
	smpsPan             panCenter, $00
	smpsJump            BGM_MMZ_Jump05

; FM2 Data
BGM_MMZ_FM2:
	smpsSetvoice        $01
	smpsAlterVol        $09
	smpsPan             panCenter, $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nE4, $0E, nD4, $0A, nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nG4, $0E, nA4, $0A, nE4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nE4, $0E, nD4, $0A, nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nC5, $0E, nAs4, $0A, nA4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A

BGM_MMZ_Jump04:
	dc.b	nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A, nE4, $0E, nD4, $0A
	dc.b	nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nG4, $0E, nA4, $0A, nE4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nE4, $0E, nD4, $0A, nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nC5, $0E, nAs4, $0A, nA4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nE4, $0E, nD4, $0A, nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nG4, $0E, nA4, $0A, nE4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nE4, $0E, nD4, $0A, nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nC5, $0E, nAs4, $0A, nA4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nE4, $0E, nD4, $0A, nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nG4, $0E, nA4, $0A, nE4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nE4, $0E, nD4, $0A, nC4, $08, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A, nRst, $08, nE4, nF4, nG4, $0E, nF4, $0A
	dc.b	nC5, $0E, nAs4, $0A, nA4, $08, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nA4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nA4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $01
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $02
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $17
	dc.b	nGs4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nA4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4
	smpsAlterVol        $BE
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	dc.b	nD3, $08, nA3, nC4, nD4, nF4, nA4, $06, nRst, $02, nA4, $06
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $09, smpsNoAttack, nAs4, $06, nRst, $02, nA4, $06, nRst, $02, nAs4
	dc.b	$08, nG4, nE4, $06, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $09, nG4, $08, nE4, nF4, nD4, nDs4, $06, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $09, nD4, $08, nG4, nC5, $10, nD5, $08, nRst, $06, nA4
	dc.b	$1A, nD5, $06, nRst, $02, nC5, $0E, nG4, $0A, nA4, $0E, nAs4
	dc.b	$0A, nE4, $06, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $09, nG4, $08, nE4, nF4, nD4, nDs4, $06, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $09, nD4, $08, nG4, nC5, $10, nD5, $08, nRst, $06, nA4
	dc.b	$1A, nD5, $06, nRst, $02, nC5, $0E, nG4, $0A, nA4, $0E, nAs4
	dc.b	$0A, nE5, $08, nD5, nC5, nD5, nC5, nA4, nAs4, nA4, nF4, nG4
	dc.b	nE4, nG4, nC4, $07, smpsNoAttack, nCs4, $01, smpsNoAttack, nD4, $28, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nCs4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs4
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nCs4, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $16
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $06
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $06
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $7F, $7F, $22
	smpsAlterVol        $8A
	smpsPan             panCenter, $00
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01
	smpsAlterNote       $00
	dc.b	nD4, $0E, nG4, $0A, nA4, $0E, nG4, $0A, nC4, $0E, nD4, $0A
	dc.b	nF4, $0E, nD4, $0A
	smpsPan             panCenter, $00
	smpsJump            BGM_MMZ_Jump04

; FM3 Data
BGM_MMZ_FM3:
	smpsPan             panLeft, $00
	dc.b	nRst, $08
	smpsSetvoice        $01
	smpsAlterVol        $12
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nC5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5, $08, nAs4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nAs4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02

BGM_MMZ_Jump03:
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nC5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5, $08, nAs4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nAs4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nC5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5, $08, nAs4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nAs4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nRst, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nRst, $02, nE4, $08
	smpsPan             panLeft, $00
	dc.b	nF4, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $08, nF4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nF4, $08, nC5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5, $08, nAs4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nAs4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $02, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nA4, $01
	smpsAlterVol        $F7
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	dc.b	nG4, $08, smpsNoAttack, nGs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $4C, nG4, $0A, nG4, $08, smpsNoAttack, nGs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA4, $0E, nC4, $08, nE4, nG4, nC5, nAs4, nA4, nAs4, nA4, nF4
	smpsPan             panLeft, $00
	dc.b	nRst
	smpsAlterVol        $09
	dc.b	nD3, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD3, $02, nA3, $08
	smpsPan             panLeft, $00
	dc.b	nC4, nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $02, nF4, $08
	smpsPan             panLeft, $00
	dc.b	nA4, $06, nRst, $02, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs4, $09
	smpsPan             panLeft, $00
	dc.b	nAs4, $06, nRst, $02, nA4, $06
	smpsPan             panRight, $00
	dc.b	nRst, $02, nAs4, $08
	smpsPan             panLeft, $00
	dc.b	nG4, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $09
	smpsPan             panLeft, $00
	dc.b	nG4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $02, nF4, $08
	smpsPan             panLeft, $00
	dc.b	nD4, nDs4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $09
	smpsPan             panLeft, $00
	dc.b	nD4, $08, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $02, nC5, $08
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nC5, nD5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5, $02, nRst, $06, nA4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA4, $0E
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $0A
	smpsPan             panLeft, $00
	dc.b	nD5, $06, nRst, $02, nC5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nAs4, $02
	smpsPan             panLeft, $00
	dc.b	nG4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $09
	smpsPan             panLeft, $00
	dc.b	nG4, $08, nE4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE4, $02, nF4, $08
	smpsPan             panLeft, $00
	dc.b	nD4, nDs4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $09
	smpsPan             panLeft, $00
	dc.b	nD4, $08, nG4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nG4, $02, nC5, $08
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nC5, nD5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5, $02, nRst, $06, nA4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nA4, $0E
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $0A
	smpsPan             panLeft, $00
	dc.b	nD5, $06, nRst, $02, nC5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC5, $08, nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08, nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08, nAs4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nAs4, $08, nE5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE5, $02, nD5, $08
	smpsPan             panLeft, $00
	dc.b	nC5, nD5, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD5, $02, nC5, $08
	smpsAlterVol        $F7
	smpsPan             panCenter, $00
	smpsAlterNote       $FC
	dc.b	nC4, nE4, nD4, nE4
	smpsAlterNote       $FA
	dc.b	nA4
	smpsAlterNote       $FC
	dc.b	nC5
	smpsPan             panLeft, $00
	dc.b	nRst
	smpsAlterVol        $09
	dc.b	nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $01, smpsNoAttack, nCs4, smpsNoAttack, nD4, $08
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $0E
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $0A
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4
	smpsAlterVol        $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $06
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $05
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $03
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, $7F, $7F, $3D
	smpsAlterVol        $93
	smpsAlterNote       $07
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC4, $01
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC4, $01
	smpsPan             panRight, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nCs4
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nCs4, $01
	smpsAlterNote       $FC
	dc.b	nD4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD4, $08
	smpsAlterNote       $FB
	dc.b	nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08
	smpsAlterNote       $FA
	dc.b	nA4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nA4, $08
	smpsAlterNote       $FB
	dc.b	nG4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nG4, $08
	smpsAlterNote       $FC
	dc.b	nC4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC4, $08, nD4, $02
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD4, $08, nF4, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nF4, $08, nD4, $02
	smpsPan             panRight, $00
	smpsAlterNote       $00
	smpsJump            BGM_MMZ_Jump03

; FM4 Data
BGM_MMZ_FM4:
	smpsSetvoice        $02
	smpsAlterVol        $10
	smpsPan             panLeft, $00
	dc.b	nD3, $18, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3
	dc.b	nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3
	dc.b	nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3
	dc.b	nC4

BGM_MMZ_Jump02:
	dc.b	nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4
	dc.b	nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4
	dc.b	nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4
	dc.b	nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4
	dc.b	nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4
	dc.b	nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4
	dc.b	nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4
	dc.b	nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4
	dc.b	nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4
	dc.b	nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4
	dc.b	nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4
	dc.b	nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4
	dc.b	nAs2, nAs3, nC3, nC4, nD3, nD4, nC3, nC4, nAs2, nAs3, nC3, nC4
	dc.b	nD3, nD4, nC3, nC4
	smpsPan             panLeft, $00
	smpsJump            BGM_MMZ_Jump02

; FM5 Data
BGM_MMZ_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $0E
	smpsSetvoice        $02
	smpsAlterVol        $10
	smpsPan             panRight, $00
	dc.b	nA3, $30, nG3, nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3, nF3
	dc.b	nG3, nA3, nG3, nF3, nG3, nA3, nG3, $22

BGM_MMZ_Jump01:
	dc.b	smpsNoAttack, nG3, $0E, nF3, $30, nG3, nA3, nG3, nF3, nG3, nA3, nG3
	dc.b	nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3
	dc.b	nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3
	dc.b	nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3
	dc.b	nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3
	dc.b	nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3
	dc.b	nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3, nF3, nG3, nA3, nG3
	dc.b	$22
	smpsPan             panRight, $00
	smpsJump            BGM_MMZ_Jump01

; PSG1 Data
BGM_MMZ_PSG1:
	dc.b	nRst, $7F, $7F, $7F, $7F, $7F, $7F, $06
	smpsPSGAlterVol     $0E
	smpsAlterNote       $02
	dc.b	nD1, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1

BGM_MMZ_Jump08:
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $07
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2, $02
	smpsAlterNote       $00
	dc.b	nC2, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $03
	dc.b	nC2
	smpsAlterNote       $05
	dc.b	nC2
	smpsPSGAlterVol     $02
	smpsAlterNote       $FA
	dc.b	nB1
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $FF
	dc.b	nC2
	smpsAlterNote       $02
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $02
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $FF
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $04
	dc.b	nAs1
	smpsAlterNote       $07
	dc.b	nAs1
	smpsPSGAlterVol     $02
	smpsAlterNote       $07
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nAs1
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $02
	smpsAlterNote       $00
	dc.b	nA1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nA1, $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $02
	smpsAlterNote       $02
	dc.b	nA1, $01
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $07
	dc.b	nA1, $02
	smpsPSGAlterVol     $FB
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $F9
	dc.b	nD1, $04
	smpsPSGAlterVol     $03
	dc.b	nD1, $02
	smpsPSGAlterVol     $02
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FB
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $F9
	smpsAlterNote       $03
	dc.b	nC1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $03
	dc.b	nC1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nG1
	smpsPSGAlterVol     $FB
	dc.b	nF1, $04
	smpsPSGAlterVol     $03
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsAlterNote       $FF
	dc.b	nG1, $02
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nG1
	smpsPSGAlterVol     $02
	smpsAlterNote       $08
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $FF
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1
	smpsPSGAlterVol     $FA
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $00
	dc.b	nF1
	smpsAlterNote       $02
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1, $06
	smpsPSGAlterVol     $F8
	dc.b	nD1, $04
	smpsPSGAlterVol     $02
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $02
	smpsPSGAlterVol     $02
	dc.b	nD1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE1, $01
	smpsAlterNote       $FE
	dc.b	nE1, $02
	smpsAlterNote       $FF
	dc.b	nE1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsPSGAlterVol     $02
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsPSGAlterVol     $01
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nE1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE1, $06
	smpsPSGAlterVol     $F8
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $F9
	dc.b	nD1, $04
	smpsPSGAlterVol     $03
	dc.b	nD1, $02
	smpsPSGAlterVol     $02
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FB
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $F9
	smpsAlterNote       $03
	dc.b	nC1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $03
	dc.b	nC1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nG1
	smpsPSGAlterVol     $FB
	dc.b	nF1, $04
	smpsPSGAlterVol     $03
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsAlterNote       $FE
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $00
	dc.b	nF1
	smpsAlterNote       $05
	dc.b	nF1
	smpsAlterNote       $07
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $07
	dc.b	nF1
	smpsAlterNote       $01
	dc.b	nF1
	smpsAlterNote       $FF
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF1
	smpsAlterNote       $FF
	dc.b	nF1
	smpsAlterNote       $03
	dc.b	nF1
	smpsAlterNote       $06
	dc.b	nF1
	smpsAlterNote       $09
	dc.b	nF1
	smpsAlterNote       $08
	dc.b	nF1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nG1
	smpsPSGAlterVol     $FA
	dc.b	nF1
	smpsPSGAlterVol     $02
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1, $03
	smpsPSGAlterVol     $FE
	dc.b	nF1, $04
	smpsPSGAlterVol     $03
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1
	smpsPSGAlterVol     $FA
	dc.b	nE1, $04
	smpsPSGAlterVol     $03
	dc.b	nE1, $02
	smpsPSGAlterVol     $02
	dc.b	nE1
	smpsPSGAlterVol     $FA
	dc.b	nD1, $04
	smpsPSGAlterVol     $03
	dc.b	nD1, $02
	smpsPSGAlterVol     $02
	dc.b	nD1
	smpsPSGAlterVol     $FA
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $FF
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $07
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA1, $02
	smpsAlterNote       $03
	dc.b	nA1, $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $F9
	dc.b	nGs1
	smpsAlterNote       $07
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $F9
	dc.b	nD1, $04
	smpsPSGAlterVol     $03
	dc.b	nD1, $02
	smpsPSGAlterVol     $02
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FB
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $F9
	smpsAlterNote       $03
	dc.b	nC1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $03
	dc.b	nC1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nG1
	smpsPSGAlterVol     $FB
	dc.b	nF1, $04
	smpsPSGAlterVol     $03
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsAlterNote       $FF
	dc.b	nG1, $02
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nG1
	smpsPSGAlterVol     $02
	smpsAlterNote       $08
	dc.b	nG1
	smpsAlterNote       $07
	dc.b	nG1
	smpsAlterNote       $02
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $FF
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1
	smpsPSGAlterVol     $FA
	smpsAlterNote       $02
	dc.b	nF1
	smpsAlterNote       $00
	dc.b	nF1
	smpsAlterNote       $02
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF1, $06
	smpsPSGAlterVol     $F8
	dc.b	nD1, $04
	smpsPSGAlterVol     $02
	dc.b	nD1, $01
	smpsPSGAlterVol     $01
	dc.b	nD1, $02
	smpsPSGAlterVol     $02
	dc.b	nD1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE1, $01
	smpsAlterNote       $FE
	dc.b	nE1, $02
	smpsAlterNote       $FF
	dc.b	nE1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsPSGAlterVol     $02
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsPSGAlterVol     $01
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $02
	dc.b	nE1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nE1, $06
	smpsPSGAlterVol     $F8
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $F9
	dc.b	nD1, $04
	smpsPSGAlterVol     $03
	dc.b	nD1, $02
	smpsPSGAlterVol     $02
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nA1
	smpsPSGAlterVol     $FB
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $F9
	smpsAlterNote       $03
	dc.b	nC1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $03
	dc.b	nC1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nG1
	smpsPSGAlterVol     $FB
	dc.b	nF1, $04
	smpsPSGAlterVol     $03
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1, $04
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $F8
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $FA
	dc.b	nF1
	smpsPSGAlterVol     $02
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1, $03
	smpsPSGAlterVol     $FB
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1, $04
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $FA
	dc.b	nF1
	smpsPSGAlterVol     $02
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $02
	dc.b	nF1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nE1, $01
	smpsAlterNote       $FE
	dc.b	nE1, $02
	smpsAlterNote       $FF
	dc.b	nE1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $05
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsPSGAlterVol     $02
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $07
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $FF
	dc.b	nE1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $06
	dc.b	nE1
	smpsPSGAlterVol     $01
	smpsAlterNote       $09
	dc.b	nE1
	smpsAlterNote       $08
	dc.b	nE1
	smpsAlterNote       $03
	dc.b	nE1
	smpsAlterNote       $00
	dc.b	nE1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nE1
	smpsAlterNote       $FE
	dc.b	nE1
	smpsAlterNote       $01
	dc.b	nE1
	smpsAlterNote       $04
	dc.b	nE1
	smpsAlterNote       $09
	dc.b	nE1, $02
	smpsPSGAlterVol     $06
	smpsAlterNote       $02
	dc.b	nD1, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nAs0, $0A
	smpsAlterNote       $00
	dc.b	nAs0, $01
	smpsAlterNote       $FD
	dc.b	nAs0, $02
	smpsAlterNote       $FF
	dc.b	nAs0, $01
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FF
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $06
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0, $02
	smpsAlterNote       $07
	dc.b	nAs0, $01
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0C
	dc.b	nAs0
	smpsAlterNote       $0D
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $02
	dc.b	nD1, $0A
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $01
	dc.b	nD1, $01
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1, $02
	smpsAlterNote       $05
	dc.b	nD1, $01
	smpsAlterNote       $02
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1, $02
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $09
	dc.b	nD1
	smpsAlterNote       $0A
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $03
	dc.b	nC1, $0A
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $FE
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $07
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1, $02
	smpsAlterNote       $02
	dc.b	nC1, $01
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1, $02
	smpsAlterNote       $06
	dc.b	nC1, $01
	smpsAlterNote       $03
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0B
	dc.b	nC1
	smpsAlterNote       $0C
	dc.b	nC1
	smpsJump            BGM_MMZ_Jump08

; PSG2 Data
BGM_MMZ_PSG2:
	dc.b	nRst, $7F, $7F, $7F, $7F, $7F, $7F, $06
	smpsPSGAlterVol     $0E
	dc.b	nD1, $01
	smpsPSGAlterVol     $FF
	dc.b	nD1
	smpsPSGAlterVol     $FE
	dc.b	nD1
	smpsPSGAlterVol     $FF
	dc.b	nD1
	smpsPSGAlterVol     $FE
	dc.b	nD1
	smpsPSGAlterVol     $FF
	dc.b	nD1
	smpsPSGAlterVol     $FF
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1

BGM_MMZ_Jump07:
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsAlterNote       $FE
	dc.b	nC2, $02
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $FE
	dc.b	nA1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $06
	smpsPSGAlterVol     $F8
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nAs1, $01
	smpsAlterNote       $FE
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nAs1
	smpsAlterNote       $FF
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nAs1
	smpsAlterNote       $05
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nAs1
	smpsAlterNote       $05
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $FF
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nAs1
	smpsAlterNote       $FF
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nAs1
	smpsAlterNote       $06
	dc.b	nAs1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FA
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $FF
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nE2, $02
	smpsAlterNote       $02
	dc.b	nE2, $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsAlterNote       $FE
	dc.b	nC2, $02
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $FE
	dc.b	nA1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $06
	smpsPSGAlterVol     $F8
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2, $02
	smpsPSGAlterVol     $02
	dc.b	nAs2, $03
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsAlterNote       $FF
	dc.b	nA2, $03
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsAlterNote       $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	smpsAlterNote       $03
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $00
	dc.b	nA2
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsAlterNote       $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsAlterNote       $00
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsAlterNote       $FE
	dc.b	nC2, $02
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $FE
	dc.b	nA1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $06
	smpsPSGAlterVol     $F8
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nAs1, $01
	smpsAlterNote       $FE
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nAs1
	smpsAlterNote       $FF
	dc.b	nAs1
	smpsAlterNote       $03
	dc.b	nAs1
	smpsAlterNote       $05
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nAs1
	smpsAlterNote       $05
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $FF
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nAs1
	smpsAlterNote       $FF
	dc.b	nAs1
	smpsAlterNote       $02
	dc.b	nAs1
	smpsAlterNote       $04
	dc.b	nAs1
	smpsAlterNote       $06
	dc.b	nAs1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FA
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FA
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nE2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nE2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2, $01
	smpsAlterNote       $FF
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nE2, $02
	smpsAlterNote       $02
	dc.b	nE2, $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsAlterNote       $FE
	dc.b	nC2, $02
	smpsAlterNote       $FF
	dc.b	nC2, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nC2
	smpsAlterNote       $04
	dc.b	nC2
	smpsAlterNote       $00
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nC2
	smpsAlterNote       $FE
	dc.b	nC2
	smpsAlterNote       $01
	dc.b	nC2
	smpsAlterNote       $03
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsAlterNote       $00
	dc.b	nAs1
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nG1, $04
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nG1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $FE
	dc.b	nA1, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $02
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nA1, $06
	smpsPSGAlterVol     $F8
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	dc.b	nD2, $04
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $F9
	dc.b	nA1, $04
	smpsPSGAlterVol     $03
	dc.b	nA1, $02
	smpsPSGAlterVol     $02
	dc.b	nA1
	smpsAlterNote       $FF
	dc.b	nA1, $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsAlterNote       $02
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $05
	dc.b	nA1
	smpsAlterNote       $04
	dc.b	nA1
	smpsAlterNote       $00
	dc.b	nA1
	smpsAlterNote       $FE
	dc.b	nA1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nA1, $02
	smpsAlterNote       $01
	dc.b	nA1, $01
	smpsAlterNote       $03
	dc.b	nA1
	smpsAlterNote       $06
	dc.b	nA1
	smpsAlterNote       $05
	dc.b	nA1
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nD2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nD2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FB
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $F9
	dc.b	nG1, $04
	smpsPSGAlterVol     $03
	dc.b	nG1, $02
	smpsPSGAlterVol     $02
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1, $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsAlterNote       $03
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $06
	dc.b	nG1
	smpsAlterNote       $05
	dc.b	nG1
	smpsAlterNote       $00
	dc.b	nG1
	smpsAlterNote       $FE
	dc.b	nG1
	smpsPSGAlterVol     $01
	smpsAlterNote       $FC
	dc.b	nG1
	smpsAlterNote       $FD
	dc.b	nG1
	smpsAlterNote       $01
	dc.b	nG1
	smpsAlterNote       $04
	dc.b	nG1
	smpsAlterNote       $06
	dc.b	nG1, $02
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nAs1, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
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
	dc.b	nAs1, $06
	smpsPSGAlterVol     $F8
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC2, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC2, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC2
	smpsPSGAlterVol     $FA
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $03
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nC3, $04
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $FA
	dc.b	nAs2
	smpsPSGAlterVol     $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2, $02
	smpsPSGAlterVol     $02
	dc.b	nAs2, $03
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01
	smpsAlterNote       $FF
	dc.b	nA2, $03
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsAlterNote       $02
	dc.b	nA2
	smpsPSGAlterVol     $02
	smpsAlterNote       $03
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $00
	dc.b	nA2
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsAlterNote       $02
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $01
	dc.b	nA2, $01
	smpsAlterNote       $00
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsPSGAlterVol     $06
	smpsAlterNote       $00
	dc.b	nD1, $01
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs0, $0A
	smpsAlterNote       $FE
	dc.b	nAs0, $01
	smpsAlterNote       $FB
	dc.b	nAs0, $02
	smpsAlterNote       $FD
	dc.b	nAs0, $01
	smpsAlterNote       $05
	dc.b	nAs0
	smpsAlterNote       $09
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $08
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FD
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FC
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $07
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $04
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0, $02
	smpsAlterNote       $05
	dc.b	nAs0, $01
	smpsAlterNote       $00
	dc.b	nAs0
	smpsAlterNote       $FB
	dc.b	nAs0
	smpsAlterNote       $FA
	dc.b	nAs0
	smpsAlterNote       $FE
	dc.b	nAs0
	smpsAlterNote       $02
	dc.b	nAs0
	smpsAlterNote       $0A
	dc.b	nAs0
	smpsAlterNote       $0B
	dc.b	nAs0
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsPSGAlterVol     $08
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD1, $0A
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $06
	dc.b	nD1
	smpsAlterNote       $FF
	dc.b	nD1
	smpsAlterNote       $FD
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1
	smpsAlterNote       $FC
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $05
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $FE
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FF
	dc.b	nD1, $01
	smpsAlterNote       $03
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1, $02
	smpsAlterNote       $03
	dc.b	nD1, $01
	smpsAlterNote       $00
	dc.b	nD1
	smpsAlterNote       $FB
	dc.b	nD1, $02
	smpsAlterNote       $FE
	dc.b	nD1, $01
	smpsAlterNote       $01
	dc.b	nD1
	smpsAlterNote       $07
	dc.b	nD1
	smpsAlterNote       $08
	dc.b	nD1
	smpsPSGAlterVol     $08
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nC1, $0A
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $FC
	dc.b	nC1, $02
	smpsAlterNote       $FE
	dc.b	nC1, $01
	smpsAlterNote       $05
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $08
	dc.b	nC1
	smpsAlterNote       $00
	dc.b	nC1
	smpsAlterNote       $FD
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $06
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $FF
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1, $02
	smpsAlterNote       $00
	dc.b	nC1, $01
	smpsAlterNote       $04
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1, $02
	smpsAlterNote       $04
	dc.b	nC1, $01
	smpsAlterNote       $01
	dc.b	nC1
	smpsAlterNote       $FC
	dc.b	nC1
	smpsAlterNote       $FB
	dc.b	nC1
	smpsAlterNote       $FE
	dc.b	nC1
	smpsAlterNote       $02
	dc.b	nC1
	smpsAlterNote       $09
	dc.b	nC1
	smpsAlterNote       $0A
	dc.b	nC1
	smpsJump            BGM_MMZ_Jump07

; PSG3 Data
BGM_MMZ_PSG3:
	smpsPSGform         $E7
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F

BGM_MMZ_Jump06:
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0E
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsPSGAlterVol     $F3
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $FC
	smpsAlterNote       $02
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $02
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $02
	dc.b	nMaxPSG, nRst, $0F
	smpsJump            BGM_MMZ_Jump06

; DAC Data
BGM_MMZ_DAC:
	dc.b	dDanceKick, $18, dDanceClap, $10, dDanceKick, $18, dDanceKick, $08, dDanceClap, $18, dDanceKick, dDanceClap
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceClap, $18, dDanceKick, dDanceClap, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceClap, $18, dDanceKick, dDanceClap, $10, dDanceKick, $18, dDanceKick, $08, dDanceClap
	dc.b	$18, dDanceKick, dDanceClap, $10, dDanceKick, $18, dDanceKick, $08, dDanceClap, $18, dDanceKick, dDanceClap
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceClap, $18, dDanceKick, dDanceClap, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceClap, $18, dDanceKick, dDanceClap, $10, dDanceKick, $08, dDanceSnare, dDanceSnare, dDanceSnare
	dc.b	dDanceSnare, dDanceSnare, dDanceSnare

BGM_MMZ_Jump00:
	dc.b	dDanceCrash, $18, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $08, dDanceSnare, dDanceHiTom, dDanceLowTom
	dc.b	dDanceSnare, dDanceLowTom, dDanceFloorTom, dDanceCrash, $18, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $08
	dc.b	dDanceSnare, dDanceHiTom, dDanceLowTom, dDanceSnare, dDanceLowTom, dDanceFloorTom, dDanceCrash, $18, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $08, dDanceSnare, dDanceHiTom, dDanceLowTom, dDanceSnare, dDanceLowTom, dDanceFloorTom, dDanceCrash, $18, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceCrash, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceCrash, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceCrash, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceKick, dDanceSnare, $10, dDanceKick, $08, dDanceSnare, dDanceHiTom, dDanceLowTom, dDanceSnare, dDanceLowTom, dDanceFloorTom
	dc.b	dDanceCrash, $18, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceCrash, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare
	dc.b	$18, dDanceCrash, dDanceSnare, $10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceKick, dDanceSnare
	dc.b	$10, dDanceKick, $18, dDanceKick, $08, dDanceSnare, $18, dDanceCrash, dDanceSnare, $10, dDanceKick, $18
	dc.b	dDanceKick, $08, dDanceSnare, $18, dDanceMidTom, $0E, dDanceHiTom, $0A, dDanceMidTom, $0E, dDanceFloorTom, $0A
	dc.b	dDanceSnare, $08, dDanceHiTom, dDanceLowTom, dDanceSnare, dDanceLowTom, dDanceFloorTom
	smpsJump            BGM_MMZ_Jump00

BGM_MMZ_Voices:
;	Voice $00
;	$02
;	$00, $00, $00, $00, 	$1F, $00, $00, $1F, 	$17, $00, $00, $17
;	$0B, $00, $00, $0B, 	$06, $00, $00, $06, 	$17, $7F, $7F, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $00, $00, $00, $00
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $00, $00, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $17, $00, $00, $17
	smpsVcDecayRate2    $0B, $00, $00, $0B
	smpsVcDecayLevel    $00, $00, $00, $00
	smpsVcReleaseRate   $06, $00, $00, $06
	smpsVcTotalLevel    $00, $7F, $7F, $17

;	Voice $01
;	$3A
;	$01, $07, $01, $01, 	$8E, $8E, $8D, $53, 	$0B, $0D, $06, $03
;	$01, $00, $00, $02, 	$1F, $FF, $FF, $0F, 	$17, $28, $27, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $0D, $0E, $0E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $06, $0D, $0B
	smpsVcDecayRate2    $02, $00, $00, $01
	smpsVcDecayLevel    $00, $0F, $0F, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $27, $28, $17

;	Voice $02
;	$28
;	$08, $03, $03, $01, 	$DF, $DF, $DF, $9F, 	$03, $02, $01, $08
;	$02, $03, $02, $03, 	$25, $1F, $1F, $4F, 	$22, $24, $2C, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $03, $03, $08
	smpsVcRateScale     $02, $03, $03, $03
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $01, $02, $03
	smpsVcDecayRate2    $03, $02, $03, $02
	smpsVcDecayLevel    $04, $01, $01, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $05
	smpsVcTotalLevel    $00, $2C, $24, $22

