BGM_GHZ_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_GHZ_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_GHZ_DAC
	smpsHeaderFM        BGM_GHZ_FM1,	$00, $00
	smpsHeaderFM        BGM_GHZ_FM2,	$00, $00
	smpsHeaderFM        BGM_GHZ_FM3,	$00, $00
	smpsHeaderFM        BGM_GHZ_FM4,	$00, $00
	smpsHeaderFM        BGM_GHZ_FM5,	$00, $00
	smpsHeaderPSG       BGM_GHZ_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_GHZ_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_GHZ_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_GHZ_FM1:
	smpsSetvoice        $00
	smpsAlterVol        $08
	smpsPan             panCenter, $00
	dc.b	nA2, $06, nRst, nA2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nG3, $03, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nGs3, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nGs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA3, $04
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nA2, $0C, nC3, $06, nRst, nC3, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $04, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $05
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD3, $0C, nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $06, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $12, nC2, $03, nRst
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $09, nRst, $03
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nRst, nC3, nRst

BGM_GHZ_Jump05:
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, $06, nRst, nF2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, $0C, nF2, $06, nRst, nF2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, nF2, nRst, nE2, nRst, nE2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE2, $0C, nE2, $06, nRst, nE2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, nF2, $06, nRst, nF2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, $0C, nF2, $06, nRst, nF2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, nF2, nRst, nE2, nRst, nE2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE2, $0C, nE2, $06, nRst, nE2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, nF2, $06, nRst, nF2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, $0C, nF2, $06, nRst, nF2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, nF2, nRst, nE2, nRst, nE2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE2, $0C, nE2, $06, nRst, nE2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, nD2, $06, nRst, nD2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nD4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nD2, $06, nRst, nD2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nD4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, nD2, nRst, nC2, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $0C, nC2, $06, nRst, nC2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, $06
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, nRst, nF2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, $0C, nF2, $06, nRst, nF2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, nF2, nRst, nE2, nRst, nE2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE2, $0C, nE2, $06, nRst, nE2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, nF2, $06, nRst, nF2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, $0C, nF2, $06, nRst, nF2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, nF2, nRst, nE2, nRst, nE2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE2, $0C, nE2, $06, nRst, nE2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, nF2, $06, nRst, nF2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, $0C, nF2, $06, nRst, nF2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2, nF2, nRst, nE2, nRst, nE2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE2, $0C, nE2, $06, nRst, nE2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, nD2, $06, nRst, nD2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nD4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nD2, $06, nRst, nD2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nD4, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, nD2, nRst, nC2, nRst, nC2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, $06, nRst
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC2, $0C, nC2, $06, nRst, nC2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD2, $0C, nE2, $06
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nAs2, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nAs3, nAs4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nA2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nA3, nA4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nG2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nG3, nG4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF2
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF3, nF4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE3
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD3
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nD4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nA2, $18
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nA4, $0C
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nB2, $18
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nA4, $03, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nB4, $07
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC3, $18
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC5, $0C
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD3
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nC4, nD4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nE3, $06
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nE4, nE5, $0C
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nA3
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nA4, $03, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nB4, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $02
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nGs3, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nGs4, nGs5
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nG3, $18
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nG4, $0C
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nF3, $18
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nF5, $0C
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nDs3, $18
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nD5, $06, nDs5
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nD3, $0C
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nDs5
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nC3
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nG4
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nG2, $18
	smpsSetvoice        $03
	smpsAlterVol        $FD
	dc.b	nG3, $0C, nE4, $03, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $11
	smpsSetvoice        $00
	smpsAlterVol        $03
	dc.b	nG3, $0C, nG2, nG3, nG2, nG3, nE2, nE3, nF2, nF3, nG2, nG3
	smpsSetvoice        $03
	smpsAlterVol        $FD
	smpsPan             panCenter, $00
	smpsJump            BGM_GHZ_Jump05

; FM2 Data
BGM_GHZ_FM2:
	smpsPan             panCenter, $00
	dc.b	nRst, $60
	smpsSetvoice        $02
	smpsAlterVol        $12
	dc.b	nE5, $04
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $04
	smpsAlterVol        $01
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $04
	smpsAlterVol        $01
	dc.b	nE5, smpsNoAttack, nE5, $02, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $04
	smpsAlterVol        $01
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $04
	smpsAlterVol        $01
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02, nC5, smpsNoAttack, nC5, $04
	smpsAlterVol        $01
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $04
	smpsAlterVol        $01
	dc.b	nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $04, nE5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nE5, $02, nC5
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nC5, $04
	smpsAlterVol        $01
	dc.b	nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, smpsNoAttack, nRst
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
	dc.b	smpsNoAttack, nRst, $7F, $7F, $0A

BGM_GHZ_Jump04:
	dc.b	nRst, $30
	smpsSetvoice        $06
	smpsAlterVol        $85
	dc.b	nA4, $03, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, $06, nA4, $18, nC5, $0C, nB4, $18, nC5, $0C, nB4, $18
	dc.b	nG4, $0D, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, nRst, $24
	smpsAlterNote       $00
	dc.b	nA4, $0C, nD5, $03, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $07, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $14, nC5, $0C, nB4, $18, nC5, $0C, nB4, $18, nG4, $0D
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $06, nRst, $2A, nA4, $03, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, $06, nA4, $18, nC5, $0C, nB4, $18, nC5, $0C, nB4, $18
	dc.b	nG4, $0D, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, nRst, $24
	smpsAlterNote       $00
	dc.b	nA4, $06, nRst, nA4, $0C, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $0E, nA4, $0C, nG4, $18, nA4, $0C, nG4, $18, nC4, $0C
	dc.b	smpsNoAttack, nC4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $06, nRst, $2A, nA4, $03, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, $06, nA4, $18, nC5, $0C, nB4, $18, nC5, $0C, nB4, $18
	dc.b	nG4, $0D, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, nRst, $24
	smpsAlterNote       $00
	dc.b	nA4, $0C, nD5, $03, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE5, $07, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE5, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nDs5, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD5, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD5, $14, nC5, $0C, nB4, $18, nC5, $0C, nB4, $18, nG4, $0D
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $06, nRst, $2A, nA4, $03, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB4, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nB4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC5, $06, nA4, $18, nC5, $0C, nB4, $18, nC5, $0C, nB4, $18
	dc.b	nG4, $0D, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $18
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nG4, $01, nRst, $24
	smpsAlterNote       $00
	dc.b	nA4, $06, nRst, nA4, $0C, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nA4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nGs4, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nGs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nG4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $0E, nA4, $0C, nG4, $18, nA4, $0C, nG4, $18, nC4, $0C
	dc.b	smpsNoAttack, nC4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $19
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $1A
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nC4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nE4, $0C, nD4, $19
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $03
	smpsAlterVol        $E0
	dc.b	nC4, $0D, smpsNoAttack, nCs4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $09, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $14
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $14
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $17
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nE4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $03
	smpsAlterVol        $E0
	dc.b	nC4, $0C, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nB3, $01, smpsNoAttack
	smpsAlterNote       $1D
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nA3, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nA3, $07, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nB3, smpsNoAttack
	smpsAlterNote       $1B
	dc.b	nB3, $02, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nE4, $05, nDs4, $19
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $10
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nE4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs4, $03
	smpsAlterVol        $E0
	dc.b	nC4, $0D, smpsNoAttack, nCs4, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nDs4, $08, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $11
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $03
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $14
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nDs4, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nDs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $09
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nCs4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nCs4, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nD4, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nCs4, $01
	smpsSetvoice        $07
	smpsAlterVol        $EB
	smpsAlterNote       $00
	dc.b	nE4, $18, nE4, $0C, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nF4, $0A, nE4, $0C, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nF4, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nF4, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $16
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nG4, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nG4, $05, nE4, $0C, nE4, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nE4, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nDs4, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nDs4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nD4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nD4, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nCs4, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nCs4, $02, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nC4, $04
	smpsSetvoice        $02
	smpsAlterVol        $7F
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsJump            BGM_GHZ_Jump04

; FM3 Data
BGM_GHZ_FM3:
	smpsSetvoice        $01
	smpsAlterVol        $1A
	smpsPan             panLeft, $00
	dc.b	nA4, $18, nB4, nC5, nD5, nB4, nRst, $0C, nA4, $18, nRst, $0C
	dc.b	nB4, $18, nRst, $0C, nA4, $18, nRst, $0C, nB4, $12, nRst, $06
	dc.b	nA4, $12, nRst, $06, nC5, $18, nRst, $0C, nB4, $18, nRst, $0C
	dc.b	nA4, $6C, nRst, $0C, nA4, $18, nRst, $0C, nB4, $18, nRst, $0C
	dc.b	nC5, $18, nA4, nRst, $0C, nB4, $18, nRst, $0C, nC5, $12, nRst
	dc.b	$06, nC5, $18, nRst, $0C, nB4, $7F, smpsNoAttack, $11, nRst, $0C

BGM_GHZ_Jump03:
	smpsSetvoice        $04
	smpsAlterVol        $02
	dc.b	nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nC6
	smpsPan             panLeft, $00
	dc.b	nE6
	smpsPan             panRight, $00
	dc.b	nD6, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6, $0C
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panRight, $00
	dc.b	nB5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nC6
	smpsPan             panLeft, $00
	dc.b	nE6
	smpsPan             panRight, $00
	dc.b	nD6, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6, $0C
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panRight, $00
	dc.b	nB5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nC6
	smpsPan             panLeft, $00
	dc.b	nE6
	smpsPan             panRight, $00
	dc.b	nD6, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6, $0C
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panRight, $00
	dc.b	nB5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6, nC6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nC6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nB5
	smpsPan             panLeft, $00
	dc.b	nC6
	smpsPan             panRight, $00
	dc.b	nB5, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nB5, $0C
	smpsPan             panRight, $00
	dc.b	nB5
	smpsPan             panLeft, $00
	dc.b	nC6
	smpsPan             panRight, $00
	dc.b	nA5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nC6
	smpsPan             panLeft, $00
	dc.b	nE6
	smpsPan             panRight, $00
	dc.b	nD6, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6, $0C
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panRight, $00
	dc.b	nB5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nC6
	smpsPan             panLeft, $00
	dc.b	nE6
	smpsPan             panRight, $00
	dc.b	nD6, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6, $0C
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panRight, $00
	dc.b	nB5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nE6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nE6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nC6
	smpsPan             panLeft, $00
	dc.b	nE6
	smpsPan             panRight, $00
	dc.b	nD6, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6, $0C
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nD6
	smpsPan             panRight, $00
	dc.b	nB5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6, nC6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC6
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nC6
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, nC6, $18
	smpsPan             panLeft, $00
	dc.b	nA5, $0C
	smpsPan             panRight, $00
	dc.b	nB5
	smpsPan             panLeft, $00
	dc.b	nC6
	smpsPan             panRight, $00
	dc.b	nB5, $18
	smpsPan             panLeft, $00
	dc.b	smpsNoAttack, nB5, $0C
	smpsPan             panRight, $00
	dc.b	nB5
	smpsPan             panLeft, $00
	dc.b	nC6
	smpsPan             panRight, $00
	dc.b	nA5, nC6
	smpsPan             panLeft, $00
	dc.b	nD6
	smpsSetvoice        $01
	smpsAlterVol        $FE
	dc.b	nF4, $18, nRst, $0C, nF4, $18, nRst, $0C, nF4, $18, nRst, $0C
	dc.b	nF4, $18, nRst, $0C, nF4, nRst, nF4, nRst, nE4, $18, nRst, $0C
	dc.b	nE4, $18, nRst, $0C, nE4, $18, nRst, $0C, nE4, $18, nRst, $0C
	dc.b	nE4, nRst, nE4, nRst, nDs4, $18, nRst, $0C, nDs4, $18, nRst, $0C
	dc.b	nDs4, $18, nRst, $0C, nDs4, $18, nRst, $0C, nDs4, nRst, nDs4, nRst
	dc.b	nA4, $18, nRst, $0C, nA4, $18, nRst, $0C, nA4, $18, nRst, $0C
	dc.b	nA4, $18, nRst, $0C, nA4, nB4, nC5, nD5
	smpsPan             panLeft, $00
	smpsJump            BGM_GHZ_Jump03

; FM4 Data
BGM_GHZ_FM4:
	smpsSetvoice        $01
	smpsAlterVol        $1A
	smpsPan             panRight, $00
	dc.b	nF4, $18, nG4, nA4, nB4
	smpsPan             panLeft, $00
	dc.b	nG4, nRst, $0C, nF4, $18, nRst, $0C, nG4, $18, nRst, $0C, nF4
	dc.b	$18, nRst, $0C, nG4, $12, nRst, $06, nF4, $12, nRst, $06, nA4
	dc.b	$18, nRst, $0C, nG4, $18, nRst, $0C, nF4, $6C, nRst, $0C, nF4
	dc.b	$18, nRst, $0C, nG4, $18, nRst, $0C, nA4, $18, nF4, nRst, $0C
	dc.b	nG4, $18, nRst, $0C, nA4, $12, nRst, $06, nA4, $18, nRst, $0C
	dc.b	nG4, $7F, smpsNoAttack, $11, nRst, $0C

BGM_GHZ_Jump02:
	smpsSetvoice        $05
	smpsPan             panCenter, $00
	smpsAlterNote       $FC
	dc.b	nE6, $18, nC6
	smpsAlterNote       $FA
	dc.b	nA5
	smpsAlterNote       $FC
	dc.b	nF5, nC6, $04, smpsNoAttack, nD6, $14
	smpsAlterNote       $FA
	dc.b	nB5, $18
	smpsAlterNote       $FB
	dc.b	nG5
	smpsAlterNote       $FC
	dc.b	nD6, nE6, nC6
	smpsAlterNote       $FA
	dc.b	nA5
	smpsAlterNote       $FC
	dc.b	nF5, nC6, $04, smpsNoAttack, nD6, $14
	smpsAlterNote       $FA
	dc.b	nB5, $18
	smpsAlterNote       $FB
	dc.b	nG5
	smpsAlterNote       $FC
	dc.b	nD6, nE6, nC6
	smpsAlterNote       $FA
	dc.b	nA5
	smpsAlterNote       $FC
	dc.b	nF5, nC6, $04, smpsNoAttack, nD6, $14
	smpsAlterNote       $FA
	dc.b	nB5, $18
	smpsAlterNote       $FB
	dc.b	nG5
	smpsAlterNote       $FC
	dc.b	nD6, nC6
	smpsAlterNote       $FA
	dc.b	nA5
	smpsAlterNote       $FC
	dc.b	nF5, nC6, nRst
	smpsSetvoice        $04
	smpsAlterVol        $F5
	smpsAlterNote       $FB
	dc.b	nG5
	smpsAlterNote       $FA
	dc.b	nA5, nB5
	smpsAlterNote       $FC
	dc.b	nC6, $78, nD6, $18
	smpsAlterNote       $FA
	dc.b	nB5
	smpsAlterNote       $FB
	dc.b	nG5
	smpsAlterNote       $FC
	dc.b	nC6, $78
	smpsAlterNote       $FA
	dc.b	nB5, $18
	smpsAlterNote       $FB
	dc.b	nG5
	smpsAlterNote       $FA
	dc.b	nB5
	smpsAlterNote       $FC
	dc.b	nC6, $78, nD6, $18
	smpsAlterNote       $FA
	dc.b	nB5
	smpsAlterNote       $FB
	dc.b	nG5
	smpsAlterNote       $FC
	dc.b	nC6, $54, nE6, $0C, nRst, nC6, nRst
	smpsAlterNote       $FA
	dc.b	nA5, $18
	smpsAlterNote       $FB
	dc.b	nG5, $06, nRst
	smpsAlterNote       $FA
	dc.b	nA5, nRst
	smpsAlterNote       $FC
	dc.b	nC6, nRst
	smpsSetvoice        $01
	smpsAlterVol        $0B
	smpsPan             panRight, $00
	dc.b	nD4, $18, nRst, $0C, nD4, $18, nRst, $0C, nD4, $18, nRst, $0C
	dc.b	nD4, $18, nRst, $0C, nD4, nRst, nD4, nRst, nC4, $18, nRst, $0C
	dc.b	nC4, $18, nRst, $0C, nC4, $18, nRst, $0C, nC4, $18, nRst, $0C
	dc.b	nC4, nRst, nC4, nRst, nC4, $18, nRst, $0C, nC4, $18, nRst, $0C
	dc.b	nC4, $18, nRst, $0C, nC4, $18, nRst, $0C, nC4, nRst, nC4, nRst
	dc.b	nF4, $18, nRst, $0C, nF4, $18, nRst, $0C, nF4, $18, nRst, $0C
	dc.b	nF4, $18, nRst, $0C, nF4
	smpsAlterNote       $FB
	dc.b	nG4
	smpsAlterNote       $FA
	dc.b	nA4, nB4
	smpsPan             panLeft, $00
	smpsAlterNote       $00
	smpsJump            BGM_GHZ_Jump02

; FM5 Data
BGM_GHZ_FM5:
	smpsSetvoice        $02
	smpsAlterVol        $12
	smpsPan             panCenter, $00
	dc.b	nA4, $06, nF4, nA4, nF4, nB4, nG4, nB4, nG4, nC5, nA4, nC5
	dc.b	nA4, nD5, nB4, nD5, nB4
	smpsSetvoice        $01
	smpsAlterVol        $08
	smpsPan             panRight, $00
	dc.b	nE4, $18, nRst, $0C, nD4, $18, nRst, $0C, nE4, $18, nRst, $0C
	dc.b	nD4, $18, nRst, $0C, nE4, $12, nRst, $06, nD4, $12, nRst, $06
	dc.b	nF4, $18, nRst, $0C, nE4, $18, nRst, $0C, nD4, $6C, nRst, $0C
	dc.b	nD4, $18, nRst, $0C, nE4, $18, nRst, $0C, nF4, $18, nD4, nRst
	dc.b	$0C, nE4, $18, nRst, $0C, nF4, $12, nRst, $06, nF4, $18, nRst
	dc.b	$0C, nE4, $7F, smpsNoAttack, $11, nRst, $0C

BGM_GHZ_Jump01:
	smpsSetvoice        $05
	dc.b	nE6, $18, nC6, nA5, nF5, nC6, $04, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $13, nB5, $18, nG5, nD6, nE6, nC6, nA5, nF5, nC6, $04
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $13, nB5, $18, nG5, nD6, nE6, nC6, nA5, nF5, nC6, $04
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $13, nB5, $18, nG5, nD6, nC6, nA5, nF5, nC6
	smpsPan             panCenter, $00
	dc.b	nB5, $60, nE6, $18, nC6, nA5, nF5, nC6, $04, smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $13, nB5, $18, nG5, nD6, nE6, nC6, nA5, nF5, nC6, $04
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $13, nB5, $18, nG5, nD6, nE6, nC6, nA5, nF5, nC6, $04
	dc.b	smpsNoAttack
	smpsAlterNote       $15
	dc.b	nCs6, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nD6, $13, nB5, $18, nG5, nD6, nC6, nA5, nF5, nC6, nB5, $60
	smpsSetvoice        $04
	smpsAlterVol        $F5
	dc.b	nAs5, $0C, nF5, nD6, nF5, nAs5, nF5, nD6, nF5, nAs5, nF5, nD6
	dc.b	nF5, nAs5, nF5, nD6, nF5, nA5, nE5, nC6, nE5, nA5, nE5, nC6
	dc.b	nE5, nA5, nE5, nC6, nE5, nA5, nE5, nC6, nE5, nGs5, nDs5, nC6
	dc.b	nDs5, nGs5, nDs5, nC6, nDs5, nGs5, nDs5, nC6, nDs5, nGs5, nDs5, nC6
	dc.b	nDs5, nC6, nA5, nE6, nA5, nC6, nA5, nE6, nA5, nC6, nA5, nE6
	dc.b	nA5, nC6, nA5, nE6, nA5
	smpsSetvoice        $01
	smpsAlterVol        $0B
	smpsPan             panRight, $00
	smpsJump            BGM_GHZ_Jump01

; PSG1 Data
BGM_GHZ_PSG1:
	dc.b	nRst, $60, nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $05
	smpsPSGAlterVol     $FC
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $05
	smpsPSGAlterVol     $FC
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $5F
	smpsPSGAlterVol     $FB
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $05
	smpsPSGAlterVol     $FC
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $06
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $05
	smpsPSGAlterVol     $FC
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $06
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $7F, $04

BGM_GHZ_Jump08:
	dc.b	nRst, $18
	smpsPSGAlterVol     $FB
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FE
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $18
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FE
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $05, nRst, $30
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FE
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $18
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FE
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $05, nRst, $18
	smpsAlterNote       $00
	dc.b	nAs3, $01, nAs2, nAs3, nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nD4, $01, nD3, nD4, nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nAs3, $01, nAs2, nAs3, nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nD4, $01, nD3, nD4, nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nAs3, $01, nAs2, nAs3, nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nD4, $01, nD3, nD4, nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nAs3, $01, nAs2, nAs3, nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nD4, $01, nD3, nD4, nD3
	smpsPSGAlterVol     $01
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $05
	smpsPSGAlterVol     $FE
	dc.b	nF3, $01, nF2, nF3, nF2
	smpsPSGAlterVol     $01
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nE3, $01
	smpsAlterNote       $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs3, $01, nGs2, nGs3, nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $03
	smpsPSGAlterVol     $01
	dc.b	nGs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nGs3, $01, nGs2, nGs3, nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $03
	smpsPSGAlterVol     $01
	dc.b	nGs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nGs3, $01, nGs2, nGs3, nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $03
	smpsPSGAlterVol     $01
	dc.b	nGs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nGs3, $01, nGs2, nGs3, nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2, $03
	smpsPSGAlterVol     $01
	dc.b	nGs2, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $01, nDs2, nDs3, nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05
	smpsJump            BGM_GHZ_Jump08

; PSG2 Data
BGM_GHZ_PSG2:
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nF2, $01, nF1, nF2, nF1
	smpsPSGAlterVol     $01
	dc.b	nF1, $02
	smpsPSGAlterVol     $FF
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02
	smpsPSGAlterVol     $FF
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FF
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nD3, $01, nD2, nD3, nD2
	smpsPSGAlterVol     $01
	dc.b	nD2, $02
	smpsPSGAlterVol     $FF
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $0B
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $0B
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $05
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $05
	smpsPSGAlterVol     $FC
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $0B
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $0B
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $5F
	smpsPSGAlterVol     $FB
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $0B
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FC
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $06
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $0B
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $0B
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $05
	smpsPSGAlterVol     $FC
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $06
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $0B
	smpsPSGAlterVol     $FB
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $06
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $7F, $04

BGM_GHZ_Jump07:
	dc.b	nRst, $18
	smpsPSGAlterVol     $FB
	smpsAlterNote       $00
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG3, $01, nG2, nG3, nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG3, $01, nG2, nG3, nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG3, $01, nG2, nG3, nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG3, $01, nG2, nG3, nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG3, $01, nG2, nG3, nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nE3, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nC3, $01, nC2, nC3, nC2
	smpsPSGAlterVol     $01
	dc.b	nC2, $03
	smpsPSGAlterVol     $01
	dc.b	nC2, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nG3, $01, nG2, nG3, nG2
	smpsPSGAlterVol     $01
	dc.b	nG2, $02
	smpsPSGAlterVol     $FF
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $FF
	dc.b	nC4, $01
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nC3, $05
	smpsPSGAlterVol     $FE
	dc.b	nA3, $01, nA2, nA3, nA2
	smpsPSGAlterVol     $01
	dc.b	nA2, $03
	smpsPSGAlterVol     $01
	dc.b	nA2, $05, nRst, $18
	smpsPSGAlterVol     $FE
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nA2, $01, nA1, nA2, nA1
	smpsPSGAlterVol     $01
	dc.b	nA1, $03
	smpsPSGAlterVol     $01
	dc.b	nA1, $05, nRst, $30
	smpsPSGAlterVol     $FE
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $02, nRst, $1E
	smpsPSGAlterVol     $FF
	dc.b	nG2, $01, nG1, nG2, nG1
	smpsPSGAlterVol     $01
	dc.b	nG1, $03
	smpsPSGAlterVol     $01
	dc.b	nG1, $05, nRst, $18, nAs3, $01, nAs2, nAs3
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nAs2, $02
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD4, nD3, nD4
	smpsAlterNote       $FF
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsAlterNote       $02
	dc.b	nD3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3, $01
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, nAs2, nAs3
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nAs2, $02
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD4, nD3, nD4
	smpsAlterNote       $FF
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsAlterNote       $02
	dc.b	nD3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3, $01
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, nAs2, nAs3
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nAs2, $02
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD4, nD3, nD4
	smpsAlterNote       $FF
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsAlterNote       $02
	dc.b	nD3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3, $01
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, nAs2, nAs3
	smpsAlterNote       $FF
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nAs2, $02
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nD4, nD3, nD4
	smpsAlterNote       $FF
	dc.b	nD3
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nD3, $01
	smpsAlterNote       $02
	dc.b	nD3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF3, $01
	smpsAlterNote       $FF
	dc.b	nF2, nF3
	smpsAlterNote       $FE
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nE3, nE2
	smpsAlterNote       $FF
	dc.b	nE3, nE2
	smpsPSGAlterVol     $01
	dc.b	nE2
	smpsAlterNote       $00
	dc.b	nE2
	smpsAlterNote       $01
	dc.b	nE2
	smpsPSGAlterVol     $01
	smpsAlterNote       $03
	dc.b	nE2
	smpsAlterNote       $04
	dc.b	nE2
	smpsAlterNote       $05
	dc.b	nE2, $02
	smpsAlterNote       $04
	dc.b	nE2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs3, nGs2, nGs3
	smpsAlterNote       $FE
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs3, nGs2, nGs3
	smpsAlterNote       $FE
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs3, nGs2, nGs3
	smpsAlterNote       $FE
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nGs3, nGs2, nGs3
	smpsAlterNote       $FE
	dc.b	nGs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nDs2, nDs3
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FE
	dc.b	nDs2
	smpsAlterNote       $FF
	dc.b	nDs2
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $02
	dc.b	nDs2
	smpsAlterNote       $03
	dc.b	nDs2
	smpsAlterNote       $04
	dc.b	nDs2, $02
	smpsAlterNote       $03
	dc.b	nDs2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4, nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE3, $01
	smpsAlterNote       $02
	dc.b	nE3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, $01, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4, nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE3, $01
	smpsAlterNote       $02
	dc.b	nE3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, $01, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4, nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE3, $01
	smpsAlterNote       $02
	dc.b	nE3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, $01, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nC4
	smpsAlterNote       $00
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nC4, nC3
	smpsPSGAlterVol     $01
	dc.b	nC3
	smpsAlterNote       $00
	dc.b	nC3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nC3
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nC3, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nE4
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FF
	dc.b	nE4, nE3
	smpsPSGAlterVol     $01
	dc.b	nE3
	smpsAlterNote       $00
	dc.b	nE3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nE3, $01
	smpsAlterNote       $02
	dc.b	nE3, $04
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nA3, $01, nA2, nA3
	smpsAlterNote       $FF
	dc.b	nA2
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nA2, $02
	smpsAlterNote       $00
	dc.b	nA2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nA2
	smpsAlterNote       $02
	dc.b	nA2
	smpsAlterNote       $03
	dc.b	nA2, $02
	smpsAlterNote       $02
	dc.b	nA2, $01
	smpsJump            BGM_GHZ_Jump07

; PSG3 Data
BGM_GHZ_PSG3:
	dc.b	nRst, $60
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG

BGM_GHZ_Jump06:
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $07
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst
	smpsPSGAlterVol     $F4
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FF
	smpsJump            BGM_GHZ_Jump06

; DAC Data
BGM_GHZ_DAC:
	dc.b	dDanceKick, $0C, dDanceSnare, dDanceOHat, dDanceSnare, $06, dDanceKick, $03, dDanceKick, dDanceSnare, $0C, dDanceSnare
	dc.b	$06, dDanceSnare, dDanceSnare, dDanceSnare, dDanceSnare, $0C, dDanceCrash, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat
	dc.b	$06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06
	dc.b	dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat
	dc.b	dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare
	dc.b	$0C, dDanceOHat, $06, dDanceSnare, dDanceKick, $0C, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06
	dc.b	dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat
	dc.b	dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare
	dc.b	$0C, dDanceOHat, dDanceKick, dDanceSnare, dDanceSnare, dDanceSnare, $06, dDanceCrash, $03, dDanceKick, dDanceSnare, $06
	dc.b	dDanceOHat, dDanceOHat, dDanceOHat, dDanceSnare, dDanceOHat, dDanceSnare, dDanceSnare

BGM_GHZ_Jump00:
	dc.b	dDanceCrash, $0C, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat
	dc.b	dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick
	dc.b	dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat
	dc.b	dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, $06, dDanceSnare, dDanceKick
	dc.b	$0C, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick
	dc.b	dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat
	dc.b	dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceSnare, dDanceSnare
	dc.b	dDanceSnare, $06, dDanceCrash, $03, dDanceKick, dDanceSnare, $06, dDanceOHat, dDanceOHat, dDanceOHat, dDanceSnare, dDanceOHat
	dc.b	dDanceSnare, dDanceSnare, dDanceCrash, $0C, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare
	dc.b	$0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C
	dc.b	dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat
	dc.b	dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, $06
	dc.b	dDanceSnare, dDanceKick, $0C, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C
	dc.b	dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat
	dc.b	dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick
	dc.b	dDanceSnare, dDanceSnare, dDanceSnare, $06, dDanceCrash, $03, dDanceKick, dDanceSnare, $06, dDanceOHat, dDanceOHat, dDanceOHat
	dc.b	dDanceSnare, dDanceOHat, dDanceSnare, dDanceSnare, dDanceCrash, $0C, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06
	dc.b	dDanceOHat, dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat
	dc.b	dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare
	dc.b	$0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C
	dc.b	dDanceOHat, $06, dDanceSnare, dDanceKick, $0C, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat
	dc.b	dDanceSnare, $0C, dDanceOHat, dDanceKick, dDanceOHat, dDanceSnare, dDanceOHat, dDanceKick, dDanceOHat, $06, dDanceOHat, dDanceSnare
	dc.b	$0C, dDanceOHat, dDanceSnare, dDanceSnare, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceSnare, dDanceOHat, $06
	dc.b	dDanceOHat, dDanceSnare, $0C, dDanceSnare, dDanceOHat, $06, dDanceOHat, dDanceSnare, $0C, dDanceKick, $03, dDanceKick
	dc.b	dDanceKick, dDanceKick, dDanceSnare, $0C, dDanceOHat, $06, dDanceSnare, $0C, dDanceSnare, $06, dDanceSnare, dDanceSnare
	dc.b	dDanceSnare, dDanceOHat
	smpsJump            BGM_GHZ_Jump00

BGM_GHZ_Voices:
;	Voice $00
;	$28
;	$31, $70, $00, $71, 	$1F, $1F, $1D, $1F, 	$13, $13, $06, $05
;	$03, $03, $02, $05, 	$4F, $4F, $2F, $3F, 	$0E, $14, $1E, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $00, $07, $03
	smpsVcCoarseFreq    $01, $00, $00, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1D, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $06, $13, $13
	smpsVcDecayRate2    $05, $02, $03, $03
	smpsVcDecayLevel    $03, $02, $04, $04
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $1E, $14, $0E

;	Voice $01
;	$3D
;	$01, $02, $02, $02, 	$10, $50, $50, $50, 	$07, $08, $08, $08
;	$01, $00, $00, $00, 	$20, $17, $17, $17, 	$1C, $00, $00, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $02, $02, $02, $01
	smpsVcRateScale     $01, $01, $01, $00
	smpsVcAttackRate    $10, $10, $10, $10
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $08, $08, $07
	smpsVcDecayRate2    $00, $00, $00, $01
	smpsVcDecayLevel    $01, $01, $01, $02
	smpsVcReleaseRate   $07, $07, $07, $00
	smpsVcTotalLevel    $00, $00, $00, $1C

;	Voice $02
;	$3E
;	$08, $71, $3A, $04, 	$59, $D9, $5F, $9C, 	$0F, $04, $0F, $0A
;	$02, $02, $05, $05, 	$AF, $AF, $66, $66, 	$2B, $00, $24, $08
	smpsVcAlgorithm     $06
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $03, $07, $00
	smpsVcCoarseFreq    $04, $0A, $01, $08
	smpsVcRateScale     $02, $01, $03, $01
	smpsVcAttackRate    $1C, $1F, $19, $19
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $0F, $04, $0F
	smpsVcDecayRate2    $05, $05, $02, $02
	smpsVcDecayLevel    $06, $06, $0A, $0A
	smpsVcReleaseRate   $06, $06, $0F, $0F
	smpsVcTotalLevel    $08, $24, $00, $2B

;	Voice $03
;	$3A
;	$30, $36, $00, $31, 	$1F, $95, $1F, $1F, 	$0E, $0F, $05, $0C
;	$07, $06, $06, $07, 	$2F, $4F, $1F, $5F, 	$21, $12, $28, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $00, $03, $03
	smpsVcCoarseFreq    $01, $00, $06, $00
	smpsVcRateScale     $00, $00, $02, $00
	smpsVcAttackRate    $1F, $1F, $15, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0C, $05, $0F, $0E
	smpsVcDecayRate2    $07, $06, $06, $07
	smpsVcDecayLevel    $05, $01, $04, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $28, $12, $21

;	Voice $04
;	$35
;	$02, $02, $13, $00, 	$1F, $1D, $18, $19, 	$00, $09, $06, $0D
;	$00, $00, $02, $03, 	$00, $06, $15, $16, 	$1E, $00, $01, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $01, $00, $00
	smpsVcCoarseFreq    $00, $03, $02, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $19, $18, $1D, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0D, $06, $09, $00
	smpsVcDecayRate2    $03, $02, $00, $00
	smpsVcDecayLevel    $01, $01, $00, $00
	smpsVcReleaseRate   $06, $05, $06, $00
	smpsVcTotalLevel    $00, $01, $00, $1E

;	Voice $05
;	$3D
;	$71, $70, $71, $72, 	$12, $1F, $1F, $14, 	$07, $02, $02, $0A
;	$05, $05, $05, $05, 	$2F, $2F, $2F, $AF, 	$1C, $00, $07, $01
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $07, $07
	smpsVcCoarseFreq    $02, $01, $00, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $14, $1F, $1F, $12
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $02, $02, $07
	smpsVcDecayRate2    $05, $05, $05, $05
	smpsVcDecayLevel    $0A, $02, $02, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $01, $07, $00, $1C

;	Voice $06
;	$3A
;	$71, $77, $01, $31, 	$8E, $8E, $8D, $53, 	$0E, $0E, $0E, $03
;	$00, $00, $00, $02, 	$16, $FF, $16, $06, 	$18, $28, $27, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $00, $07, $07
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $0D, $0E, $0E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $0E
	smpsVcDecayRate2    $02, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $01
	smpsVcReleaseRate   $06, $06, $0F, $06
	smpsVcTotalLevel    $00, $27, $28, $18

;	Voice $07
;	$04
;	$0F, $71, $71, $71, 	$1F, $1F, $5F, $5F, 	$0E, $0A, $09, $0A
;	$0F, $0B, $0A, $0A, 	$2F, $1F, $4F, $1F, 	$2C, $0B, $12, $00
	smpsVcAlgorithm     $04
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $07, $00
	smpsVcCoarseFreq    $01, $01, $01, $0F
	smpsVcRateScale     $01, $01, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $09, $0A, $0E
	smpsVcDecayRate2    $0A, $0A, $0B, $0F
	smpsVcDecayLevel    $01, $04, $01, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $12, $0B, $2C

