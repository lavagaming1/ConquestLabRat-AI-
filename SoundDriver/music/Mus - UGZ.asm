BGM_UGZ_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_UGZ_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $02, $00

	smpsHeaderDAC       BGM_UGZ_DAC
	smpsHeaderFM        BGM_UGZ_FM1,	$00, $0E
	smpsHeaderFM        BGM_UGZ_FM2,	$00, $0E
	smpsHeaderFM        BGM_UGZ_FM3,	$00, $0E
	smpsHeaderFM        BGM_UGZ_FM4,	$00, $0E
	smpsHeaderFM        BGM_UGZ_FM5,	$00, $0E
	smpsHeaderPSG       BGM_UGZ_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_UGZ_PSG2,	$00, $02, $00, $00
	smpsHeaderPSG       BGM_UGZ_PSG3,	$00, $02, $00, $00

; DAC Data
BGM_UGZ_DAC:
	smpsPan             panCenter, $00

BGM_UGZ_Jump00:
	dc.b	nRst, $03, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceKick, $03, dDanceKick, $03
	dc.b	dDanceKick, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceKick, $03, dDanceKick, $03
	dc.b	dDanceKick, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceKick, $03, dDanceKick, $03
	dc.b	dDanceKick, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceKick, $03, dDanceKick, $03
	dc.b	dDanceKick, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceKick, $03, dDanceKick, $03
	dc.b	dDanceKick, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceKick, $03, dDanceKick, $03
	dc.b	dDanceKick, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceKick, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceSnare, $03, dDanceSnare, $03
	dc.b	dDanceSnare, $06, dDanceKick, $06, dDanceKick, $03, dDanceKick, $03, dDanceSnare, $06, dDanceKick, $03
	dc.b	dDanceSnare, $03, dDanceKick, $06, dDanceSnare, $03, dDanceKick, $03, dDanceKick, $03, dDanceKick, $03
	dc.b	dDanceKick, $04
	smpsJump            BGM_UGZ_Jump00

; FM1 Data
BGM_UGZ_FM1:
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsSetvoice        $00

BGM_UGZ_Jump05:
	dc.b	nC6, $06
	smpsAlterVol        $08
	dc.b	nC6, $01
	smpsAlterVol        $F9
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01, nC6, $06
	smpsAlterVol        $0A
	dc.b	nC6, $01
	smpsAlterVol        $F8
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0C
	dc.b	nC6, $01
	smpsAlterVol        $F6
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0F
	dc.b	nC6, $01
	smpsAlterVol        $F3
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $15
	dc.b	nC6, $01
	smpsAlterVol        $EE
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $21
	dc.b	nC6, $01
	smpsAlterVol        $E3
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nE4, $01, nF4, $01, nG4, $01, nA4, $01, nAs4, $0E, nC6, $06
	smpsAlterVol        $08
	dc.b	nC6, $01
	smpsAlterVol        $F9
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01, nC6, $06
	smpsAlterVol        $0A
	dc.b	nC6, $01
	smpsAlterVol        $F8
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0C
	dc.b	nC6, $01
	smpsAlterVol        $F6
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0F
	dc.b	nC6, $01
	smpsAlterVol        $F3
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $15
	dc.b	nC6, $01
	smpsAlterVol        $EE
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $21
	dc.b	nC6, $01
	smpsAlterVol        $E3
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nC5, $01, nCs5, $01, nD5, $01, nDs5, $0F, nC6, $06
	smpsAlterVol        $08
	dc.b	nC6, $01
	smpsAlterVol        $F9
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01, nC6, $06
	smpsAlterVol        $0A
	dc.b	nC6, $01
	smpsAlterVol        $F8
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0C
	dc.b	nC6, $01
	smpsAlterVol        $F6
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0F
	dc.b	nC6, $01
	smpsAlterVol        $F3
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $15
	dc.b	nC6, $01
	smpsAlterVol        $EE
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $21
	dc.b	nC6, $01
	smpsAlterVol        $E3
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nE4, $01, nF4, $01, nG4, $01, nA4, $01, nAs4, $0E, nC6, $06
	smpsAlterVol        $08
	dc.b	nC6, $01
	smpsAlterVol        $F9
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01, nC6, $06
	smpsAlterVol        $0A
	dc.b	nC6, $01
	smpsAlterVol        $F8
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0C
	dc.b	nC6, $01
	smpsAlterVol        $F6
	dc.b	nB5, $01, nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $0F
	dc.b	nC6, $01
	smpsAlterVol        $F3
	dc.b	nB5, $01, nA5, $01
	smpsAlterVol        $01
	dc.b	nG5, $01, nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $15
	dc.b	nC6, $01
	smpsAlterVol        $EE
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nC6, $06
	smpsAlterVol        $21
	dc.b	nC6, $01
	smpsAlterVol        $E3
	dc.b	nB5, $01
	smpsAlterVol        $01
	dc.b	nA5, $01, nG5, $01
	smpsAlterVol        $01
	dc.b	nF5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nC5, $01, nCs5, $01, nD5, $01, nDs5, $0F, nC5, $0A, nG5, $01
	dc.b	nA5, $01, nAs5, $0C, nA5, $0C, nF5, $0C, nDs5, $03, nF5, $06
	dc.b	nG5, $06, nC5, $06, nC5, $09, nRst, $06, nAs4, $03, nC5, $03
	dc.b	nDs5, $06, nF5, $09, nFs5, $09, nG5, $4E, nRst, $0A, nG5, $01
	dc.b	nA5, $01, nAs5, $0C, nA5, $0C, nF5, $0C, nDs5, $03, nF5, $06
	dc.b	nG5, $06, nC5, $06, nC5, $09, nRst, $06, nAs4, $03, nC5, $03
	dc.b	nDs5, $06, nF5, $09, nDs5, $57, nC5, $0A, nG5, $01, nA5, $01
	dc.b	nAs5, $0C, nA5, $0C, nF5, $0C, nDs5, $03, nF5, $06, nG5, $06
	dc.b	nC5, $06, nC5, $09, nRst, $06, nAs4, $03, nC5, $03, nDs5, $06
	dc.b	nF5, $09, nFs5, $09, nG5, $4E, nRst, $0A, nG5, $01, nA5, $01
	dc.b	nAs5, $0C, nA5, $0C, nF5, $0C, nDs5, $03, nF5, $06, nG5, $06
	dc.b	nC5, $06, nC5, $09, nRst, $06, nAs4, $03, nC5, $03, nDs5, $06
	dc.b	nF5, $09, nDs5, $57, nAs5, $06, nCs6, $06, nDs6, $06, nAs5, $05
	dc.b	nC6, $01, nCs6, $09, nDs6, $09, nAs5, $05, nB5, $01, nC6, $09
	dc.b	nCs6, $09, nDs6, $05, nE6, $01, nF6, $09, nDs6, $09, nCs6, $05
	dc.b	nB5, $01, nC6, $09, nCs6, $09, nC6, $06, nAs5, $0C, nGs5, $05
	dc.b	nA5, $01, nAs5, $0C, nDs5, $29, nFs5, $01, nG5, $09, nA5, $09
	dc.b	nAs5, $05, nB5, $01, nC6, $09, nAs5, $09, nC6, $06, nD6, $08
	dc.b	nD6, $01, nDs6, $09, nD6, $06, nC6, $0C, nAs5, $06, nC6, $0C
	dc.b	nG5, $5A, nAs5, $06, nCs6, $06, nDs6, $06, nAs5, $05, nC6, $01
	dc.b	nCs6, $09, nDs6, $09, nAs5, $05, nB5, $01, nC6, $09, nCs6, $09
	dc.b	nDs6, $05, nE6, $01, nF6, $09, nDs6, $09, nCs6, $05, nB5, $01
	dc.b	nC6, $09, nCs6, $09, nC6, $06, nAs5, $0C, nGs5, $05, nA5, $01
	dc.b	nAs5, $0C, nDs5, $29, nFs5, $01, nG5, $09, nA5, $09, nAs5, $05
	dc.b	nB5, $01, nC6, $09, nAs5, $09, nC6, $06, nD6, $08, nD6, $01
	dc.b	nDs6, $09, nD6, $06, nC6, $09, nD6, $09, nDs6, $06, nF6, $30
	dc.b	nGs6, $2F, nAs5, $01, nC6, $0C, nAs5, $06, nG5, $09, nC6, $02
	dc.b	nE6, $01, nF6, $0C, nE6, $0C, nC6, $0B, nF5, $01, nG5, $1D
	dc.b	nA5, $01, nAs5, $0C, nA5, $06, nF5, $0B, nG5, $01, nA5, $0C
	dc.b	nG5, $0C, nC5, $0E, nB4, $01, nC5, $1B, nCs5, $0C, nF5, $06
	dc.b	nGs5, $0B, nC6, $01, nCs6, $0C, nC6, $0C, nG5, $0B, nCs5, $01
	dc.b	nDs5, $1D, nCs5, $01, nD5, $0C, nF5, $06, nAs5, $0B, nC6, $01
	dc.b	nD6, $0C, nC6, $0C, nE6, $0B, nFs6, $01, nG6, $1D, nAs5, $01
	dc.b	nC6, $0C, nAs5, $06, nG5, $09, nC6, $02, nE6, $01, nF6, $0C
	dc.b	nE6, $0C, nC6, $0B, nF5, $01, nG5, $1D, nA5, $01, nAs5, $0C
	dc.b	nA5, $06, nF5, $0B, nG5, $01, nA5, $0C, nG5, $0C, nC5, $0E
	dc.b	nB4, $01, nC5, $1B, nCs5, $0C, nF5, $06, nGs5, $0B, nC6, $01
	dc.b	nCs6, $0C, nC6, $0C, nG5, $0B, nCs5, $01, nDs5, $0C, nG5, $06
	dc.b	nC6, $06, nDs6, $06, nE6, $30, nFs6, $30, nRst, $01
	smpsJump            BGM_UGZ_Jump05

; FM2 Data
BGM_UGZ_FM2:
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsSetvoice        $02

BGM_UGZ_Jump04:
	dc.b	nG5, $06
	smpsAlterVol        $08
	dc.b	nG5, $01
	smpsAlterVol        $F9
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01, nG5, $06
	smpsAlterVol        $0A
	dc.b	nG5, $01
	smpsAlterVol        $F8
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0C
	dc.b	nG5, $01
	smpsAlterVol        $F6
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0F
	dc.b	nG5, $01
	smpsAlterVol        $F3
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $15
	dc.b	nG5, $01
	smpsAlterVol        $EE
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $21
	dc.b	nG5, $01
	smpsAlterVol        $E3
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	nB4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nB3, $01, nC4, $01, nD4, $01, nE4, $01, nF4, $0E, nG5, $06
	smpsAlterVol        $08
	dc.b	nG5, $01
	smpsAlterVol        $F9
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01, nG5, $06
	smpsAlterVol        $0A
	dc.b	nG5, $01
	smpsAlterVol        $F8
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0C
	dc.b	nG5, $01
	smpsAlterVol        $F6
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0F
	dc.b	nG5, $01
	smpsAlterVol        $F3
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $15
	dc.b	nG5, $01
	smpsAlterVol        $EE
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $21
	dc.b	nG5, $01
	smpsAlterVol        $E3
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	nB4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nG4, $01, nGs4, $01, nA4, $01, nAs4, $0F, nG5, $06
	smpsAlterVol        $08
	dc.b	nG5, $01
	smpsAlterVol        $F9
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01, nG5, $06
	smpsAlterVol        $0A
	dc.b	nG5, $01
	smpsAlterVol        $F8
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0C
	dc.b	nG5, $01
	smpsAlterVol        $F6
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0F
	dc.b	nG5, $01
	smpsAlterVol        $F3
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $15
	dc.b	nG5, $01
	smpsAlterVol        $EE
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $21
	dc.b	nG5, $01
	smpsAlterVol        $E3
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	nB4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nB3, $01, nC4, $01, nD4, $01, nE4, $01, nF4, $0E, nG5, $06
	smpsAlterVol        $08
	dc.b	nG5, $01
	smpsAlterVol        $F9
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01, nG5, $06
	smpsAlterVol        $0A
	dc.b	nG5, $01
	smpsAlterVol        $F8
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0C
	dc.b	nG5, $01
	smpsAlterVol        $F6
	dc.b	nFs5, $01, nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $0F
	dc.b	nG5, $01
	smpsAlterVol        $F3
	dc.b	nFs5, $01, nE5, $01
	smpsAlterVol        $01
	dc.b	nD5, $01, nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $15
	dc.b	nG5, $01
	smpsAlterVol        $EE
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01, nB4, $01
	smpsAlterVol        $01
	dc.b	nG5, $06
	smpsAlterVol        $21
	dc.b	nG5, $01
	smpsAlterVol        $E3
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	nE5, $01, nD5, $01
	smpsAlterVol        $01
	dc.b	nC5, $01
	smpsAlterVol        $01
	dc.b	nB4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nG4, $01, nGs4, $01, nA4, $01, nAs4, $0F, nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nFs6, $03, nF6, $03
	smpsAlterVol        $08
	dc.b	nF6, $03
	smpsAlterVol        $F8
	dc.b	nDs6, $03
	smpsAlterVol        $08
	dc.b	nDs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nAs5, $03
	smpsAlterVol        $08
	dc.b	nAs5, $03
	smpsAlterVol        $F8
	dc.b	nG5, $03
	smpsAlterVol        $08
	dc.b	nG5, $03
	smpsAlterVol        $F8
	dc.b	nFs5, $03, nF5, $03, nDs5, $03, nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nFs6, $03, nF6, $03
	smpsAlterVol        $08
	dc.b	nF6, $03
	smpsAlterVol        $F8
	dc.b	nDs6, $03
	smpsAlterVol        $08
	dc.b	nDs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nAs5, $03
	smpsAlterVol        $08
	dc.b	nAs5, $03
	smpsAlterVol        $F8
	dc.b	nG5, $03
	smpsAlterVol        $08
	dc.b	nG5, $03
	smpsAlterVol        $F8
	dc.b	nFs5, $03, nF5, $03, nDs5, $03
	smpsAlterVol        $03
	dc.b	nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06, nAs4, $03
	dc.b	nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06
	dc.b	nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03
	dc.b	nDs5, $06, nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06
	dc.b	nAs4, $03, nDs5, $06, nAs4, $03, nCs5, $11
	smpsAlterVol        $FD
	dc.b	nA4, $01, nAs4, $09, nC5, $09, nD5, $06, nDs5, $09, nD5, $09
	dc.b	nDs5, $06, nF5, $09, nG5, $09, nF5, $06, nDs5, $0C, nD5, $06
	dc.b	nDs5, $0C, nC5, $5A
	smpsAlterVol        $03
	dc.b	nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06, nAs4, $03
	dc.b	nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06
	dc.b	nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03
	dc.b	nDs5, $06, nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06
	dc.b	nAs4, $03, nDs5, $06, nAs4, $03, nCs5, $11
	smpsAlterVol        $FD
	dc.b	nA4, $01, nAs4, $09, nC5, $09, nD5, $06, nDs5, $09, nD5, $09
	dc.b	nDs5, $06, nF5, $09, nG5, $09, nF5, $06, nDs5, $09, nF5, $09
	dc.b	nG5, $06, nGs5, $30, nB5, $30
	smpsAlterVol        $03
	dc.b	nE6, $0C, nD6, $06, nAs5, $0C, nAs6, $0C, nG6, $0C, nE6, $0C
	dc.b	nC6, $1E, nDs6, $0C, nD6, $06, nAs5, $0C, nD6, $0C, nC6, $0C
	dc.b	nG5, $0C, nE5, $1E, nRst, $60, $60, $60, $60, $60, $60, $01
	smpsAlterVol        $FD
	smpsJump            BGM_UGZ_Jump04

; FM3 Data
BGM_UGZ_FM3:
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsSetvoice        $03

BGM_UGZ_Jump03:
	dc.b	nRst, $7F, $7F, $10, nB3, $01, nC4, $01, nD4, $01, nRst, $6F
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nFs6, $03, nF6, $03
	smpsAlterVol        $08
	dc.b	nF6, $03
	smpsAlterVol        $F8
	dc.b	nDs6, $03
	smpsAlterVol        $08
	dc.b	nDs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nAs5, $03
	smpsAlterVol        $08
	dc.b	nAs5, $03
	smpsAlterVol        $F8
	dc.b	nG5, $03
	smpsAlterVol        $08
	dc.b	nG5, $03
	smpsAlterVol        $F8
	dc.b	nFs5, $03, nF5, $03, nDs5, $03, nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nA6, $03
	smpsAlterVol        $08
	dc.b	nA6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nC7, $03
	smpsAlterVol        $08
	dc.b	nC7, $03
	smpsAlterVol        $F8
	dc.b	nAs6, $03
	smpsAlterVol        $08
	dc.b	nAs6, $03
	smpsAlterVol        $F8
	dc.b	nG6, $03
	smpsAlterVol        $08
	dc.b	nG6, $03
	smpsAlterVol        $F8
	dc.b	nFs6, $03, nF6, $03
	smpsAlterVol        $08
	dc.b	nF6, $03
	smpsAlterVol        $F8
	dc.b	nDs6, $03
	smpsAlterVol        $08
	dc.b	nDs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nAs5, $03
	smpsAlterVol        $08
	dc.b	nAs5, $03
	smpsAlterVol        $F8
	dc.b	nG5, $03
	smpsAlterVol        $08
	dc.b	nG5, $03
	smpsAlterVol        $F8
	dc.b	nFs5, $03, nF5, $03, nDs5, $03
	smpsAlterVol        $03
	dc.b	nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06, nAs4, $03
	dc.b	nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06
	dc.b	nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03
	dc.b	nDs5, $06, nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06
	dc.b	nAs4, $03, nDs5, $06, nAs4, $03, nCs5, $11
	smpsAlterVol        $FD
	dc.b	nA4, $01, nAs4, $09, nC5, $09, nD5, $06, nDs5, $09, nD5, $09
	dc.b	nDs5, $06, nF5, $09, nG5, $09, nF5, $06, nDs5, $0C, nD5, $06
	dc.b	nDs5, $0C, nC5, $5A
	smpsAlterVol        $03
	dc.b	nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06, nAs4, $03
	dc.b	nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03, nDs5, $06
	dc.b	nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06, nAs4, $03
	dc.b	nDs5, $06, nAs4, $03, nCs5, $12, nAs4, $06, nAs4, $06, nCs5, $06
	dc.b	nAs4, $03, nDs5, $06, nAs4, $03, nCs5, $11
	smpsAlterVol        $FD
	dc.b	nA4, $01, nAs4, $09, nC5, $09, nD5, $06, nDs5, $09, nD5, $09
	dc.b	nDs5, $06, nF5, $09, nG5, $09, nF5, $06, nDs5, $09, nF5, $09
	dc.b	nG5, $06, nGs5, $30, nB5, $30
	smpsAlterVol        $03
	dc.b	nE6, $0C, nD6, $06, nAs5, $0C, nAs6, $0C, nG6, $0C, nE6, $0C
	dc.b	nC6, $1E, nDs6, $0C, nD6, $06, nAs5, $0C, nD6, $0C, nC6, $0C
	dc.b	nG5, $0C, nE5, $1E
	smpsAlterVol        $FD
	dc.b	nCs6, $03, nGs5, $03, nF5, $03, nCs5, $03
	smpsAlterVol        $08
	dc.b	nCs5, $03
	smpsAlterVol        $F8
	dc.b	nCs5, $03, nF5, $03, nGs5, $03, nCs6, $03
	smpsAlterVol        $08
	dc.b	nCs6, $03
	smpsAlterVol        $F8
	dc.b	nF5, $03
	smpsAlterVol        $08
	dc.b	nF5, $03
	smpsAlterVol        $F8
	dc.b	nGs5, $03
	smpsAlterVol        $08
	dc.b	nGs5, $03
	smpsAlterVol        $F8
	dc.b	nCs6, $03
	smpsAlterVol        $08
	dc.b	nCs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nG5, $03, nE5, $03, nC5, $03
	smpsAlterVol        $08
	dc.b	nC5, $03
	smpsAlterVol        $F8
	dc.b	nC5, $03, nE5, $03, nG5, $03, nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nE5, $03
	smpsAlterVol        $08
	dc.b	nE5, $03
	smpsAlterVol        $F8
	dc.b	nG5, $03
	smpsAlterVol        $08
	dc.b	nG5, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nD6, $03, nA5, $03, nFs5, $03, nD5, $03
	smpsAlterVol        $08
	dc.b	nD5, $03
	smpsAlterVol        $F8
	dc.b	nD5, $03, nFs5, $03, nA5, $03, nD6, $03
	smpsAlterVol        $08
	dc.b	nD6, $03
	smpsAlterVol        $F8
	dc.b	nFs5, $03
	smpsAlterVol        $08
	dc.b	nFs5, $03
	smpsAlterVol        $F8
	dc.b	nA5, $03
	smpsAlterVol        $08
	dc.b	nA5, $03
	smpsAlterVol        $F8
	dc.b	nD6, $03
	smpsAlterVol        $08
	dc.b	nD6, $03
	smpsAlterVol        $F8
	dc.b	nE6, $03, nB5, $03, nGs5, $03, nE5, $03
	smpsAlterVol        $08
	dc.b	nE5, $03
	smpsAlterVol        $F8
	dc.b	nE5, $03, nGs5, $03, nB5, $03, nE6, $03
	smpsAlterVol        $08
	dc.b	nE6, $03
	smpsAlterVol        $F8
	dc.b	nGs5, $03
	smpsAlterVol        $08
	dc.b	nGs5, $03
	smpsAlterVol        $F8
	dc.b	nB5, $03
	smpsAlterVol        $08
	dc.b	nB5, $03
	smpsAlterVol        $F8
	dc.b	nE6, $03
	smpsAlterVol        $08
	dc.b	nE6, $03
	smpsAlterVol        $FB
	dc.b	nE6, $0C, nD6, $06, nAs5, $0C, nAs6, $0C, nG6, $0C, nE6, $0C
	dc.b	nC6, $1E, nDs6, $0C, nD6, $06, nAs5, $0C, nD6, $0C, nC6, $0C
	dc.b	nG5, $0C, nE5, $1E
	smpsAlterVol        $FD
	dc.b	nCs6, $03, nGs5, $03, nF5, $03, nCs5, $03
	smpsAlterVol        $08
	dc.b	nCs5, $03
	smpsAlterVol        $F8
	dc.b	nCs5, $03, nF5, $03, nGs5, $03, nCs6, $03
	smpsAlterVol        $08
	dc.b	nCs6, $03
	smpsAlterVol        $F8
	dc.b	nF5, $03
	smpsAlterVol        $08
	dc.b	nF5, $03
	smpsAlterVol        $F8
	dc.b	nGs5, $03
	smpsAlterVol        $08
	dc.b	nGs5, $03
	smpsAlterVol        $F8
	dc.b	nCs6, $03
	smpsAlterVol        $08
	dc.b	nCs6, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03, nG5, $03, nE5, $03, nC5, $03
	smpsAlterVol        $08
	dc.b	nC5, $03
	smpsAlterVol        $F8
	dc.b	nC5, $03, nE5, $03, nG5, $03, nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nE5, $03
	smpsAlterVol        $08
	dc.b	nE5, $03
	smpsAlterVol        $F8
	dc.b	nG5, $03
	smpsAlterVol        $08
	dc.b	nG5, $03
	smpsAlterVol        $F8
	dc.b	nC6, $03
	smpsAlterVol        $08
	dc.b	nC6, $03
	smpsAlterVol        $F8
	dc.b	nE6, $03, nB5, $03, nGs5, $03, nE5, $03
	smpsAlterVol        $08
	dc.b	nE5, $03
	smpsAlterVol        $F8
	dc.b	nE5, $03, nGs5, $03, nB5, $03, nE6, $03
	smpsAlterVol        $08
	dc.b	nE6, $03
	smpsAlterVol        $F8
	dc.b	nGs5, $03
	smpsAlterVol        $08
	dc.b	nGs5, $03
	smpsAlterVol        $F8
	dc.b	nB5, $03
	smpsAlterVol        $08
	dc.b	nB5, $03
	smpsAlterVol        $F8
	dc.b	nE6, $03
	smpsAlterVol        $08
	dc.b	nE6, $03
	smpsAlterVol        $F8
	dc.b	nFs6, $03, nCs6, $03, nAs5, $03, nFs5, $03
	smpsAlterVol        $08
	dc.b	nFs5, $03
	smpsAlterVol        $F8
	dc.b	nFs5, $03, nAs5, $03, nCs6, $03, nFs6, $03
	smpsAlterVol        $08
	dc.b	nFs6, $03
	smpsAlterVol        $F8
	dc.b	nAs5, $03
	smpsAlterVol        $08
	dc.b	nAs5, $03
	smpsAlterVol        $F8
	dc.b	nCs6, $03
	smpsAlterVol        $08
	dc.b	nCs6, $03
	smpsAlterVol        $F8
	dc.b	nFs6, $03
	smpsAlterVol        $08
	dc.b	nFs6, $03, nRst, $01
	smpsAlterVol        $F8
	smpsJump            BGM_UGZ_Jump03

; FM4 Data
BGM_UGZ_FM4:
	smpsPan             panCenter, $00
	smpsAlterNote       $00
	smpsSetvoice        $01

BGM_UGZ_Jump02:
	dc.b	nC5, $06
	smpsAlterVol        $08
	dc.b	nC5, $01
	smpsAlterVol        $F9
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01, nC5, $06
	smpsAlterVol        $0A
	dc.b	nC5, $01
	smpsAlterVol        $F8
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0C
	dc.b	nC5, $01
	smpsAlterVol        $F6
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0F
	dc.b	nC5, $01
	smpsAlterVol        $F3
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $15
	dc.b	nC5, $01
	smpsAlterVol        $EE
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $21
	dc.b	nC5, $01
	smpsAlterVol        $E3
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01
	smpsAlterVol        $01
	dc.b	nE4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nE3, $01, nF3, $01, nG3, $01, nA3, $01, nAs3, $0E, nC5, $06
	smpsAlterVol        $08
	dc.b	nC5, $01
	smpsAlterVol        $F9
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01, nC5, $06
	smpsAlterVol        $0A
	dc.b	nC5, $01
	smpsAlterVol        $F8
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0C
	dc.b	nC5, $01
	smpsAlterVol        $F6
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0F
	dc.b	nC5, $01
	smpsAlterVol        $F3
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $15
	dc.b	nC5, $01
	smpsAlterVol        $EE
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $21
	dc.b	nC5, $01
	smpsAlterVol        $E3
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01
	smpsAlterVol        $01
	dc.b	nE4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nC4, $01, nCs4, $01, nD4, $01, nDs4, $0F, nC5, $06
	smpsAlterVol        $08
	dc.b	nC5, $01
	smpsAlterVol        $F9
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01, nC5, $06
	smpsAlterVol        $0A
	dc.b	nC5, $01
	smpsAlterVol        $F8
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0C
	dc.b	nC5, $01
	smpsAlterVol        $F6
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0F
	dc.b	nC5, $01
	smpsAlterVol        $F3
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $15
	dc.b	nC5, $01
	smpsAlterVol        $EE
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $21
	dc.b	nC5, $01
	smpsAlterVol        $E3
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01
	smpsAlterVol        $01
	dc.b	nE4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nE3, $01, nF3, $01, nG3, $01, nA3, $01, nAs3, $0E, nC5, $06
	smpsAlterVol        $08
	dc.b	nC5, $01
	smpsAlterVol        $F9
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01, nC5, $06
	smpsAlterVol        $0A
	dc.b	nC5, $01
	smpsAlterVol        $F8
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0C
	dc.b	nC5, $01
	smpsAlterVol        $F6
	dc.b	nB4, $01, nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $0F
	dc.b	nC5, $01
	smpsAlterVol        $F3
	dc.b	nB4, $01, nA4, $01
	smpsAlterVol        $01
	dc.b	nG4, $01, nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $15
	dc.b	nC5, $01
	smpsAlterVol        $EE
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01, nE4, $01
	smpsAlterVol        $01
	dc.b	nC5, $06
	smpsAlterVol        $21
	dc.b	nC5, $01
	smpsAlterVol        $E3
	dc.b	nB4, $01
	smpsAlterVol        $01
	dc.b	nA4, $01, nG4, $01
	smpsAlterVol        $01
	dc.b	nF4, $01
	smpsAlterVol        $01
	dc.b	nE4, $01, nRst, $06
	smpsAlterVol        $E5
	dc.b	nC4, $01, nCs4, $01, nD4, $01, nDs4, $0F, nC4, $0A, nG4, $01
	dc.b	nA4, $01, nAs4, $0C, nA4, $0C, nF4, $0C, nDs4, $03, nF4, $06
	dc.b	nG4, $06, nC4, $06, nC4, $09, nRst, $06, nAs3, $03, nC4, $03
	dc.b	nDs4, $06, nF4, $09, nFs4, $09, nG4, $4E, nRst, $0A, nG4, $01
	dc.b	nA4, $01, nAs4, $0C, nA4, $0C, nF4, $0C, nDs4, $03, nF4, $06
	dc.b	nG4, $06, nC4, $06, nC4, $09, nRst, $06, nAs3, $03, nC4, $03
	dc.b	nDs4, $06, nF4, $09, nDs4, $57, nC4, $0A, nG4, $01, nA4, $01
	dc.b	nAs4, $0C, nA4, $0C, nF4, $0C, nDs4, $03, nF4, $06, nG4, $06
	dc.b	nC4, $06, nC4, $09, nRst, $06, nAs3, $03, nC4, $03, nDs4, $06
	dc.b	nF4, $09, nFs4, $09, nG4, $4E, nRst, $0A, nG4, $01, nA4, $01
	dc.b	nAs4, $0C, nA4, $0C, nF4, $0C, nDs4, $03, nF4, $06, nG4, $06
	dc.b	nC4, $06, nC4, $09, nRst, $06, nAs3, $03, nC4, $03, nDs4, $06
	dc.b	nF4, $09, nDs4, $57, nAs4, $06, nCs5, $06, nDs5, $06, nAs4, $05
	dc.b	nC5, $01, nCs5, $09, nDs5, $09, nAs4, $05, nB4, $01, nC5, $09
	dc.b	nCs5, $09, nDs5, $05, nE5, $01, nF5, $09, nDs5, $09, nCs5, $05
	dc.b	nB4, $01, nC5, $09, nCs5, $09, nC5, $06, nAs4, $0C, nGs4, $05
	dc.b	nA4, $01, nAs4, $0C, nDs4, $29, nFs4, $01, nG4, $09, nA4, $09
	dc.b	nAs4, $05, nB4, $01, nC5, $09, nAs4, $09, nC5, $06, nD5, $08
	dc.b	nD5, $01, nDs5, $09, nD5, $06, nC5, $0C, nAs4, $06, nC5, $0C
	dc.b	nG4, $5A, nAs4, $06, nCs5, $06, nDs5, $06, nAs4, $05, nC5, $01
	dc.b	nCs5, $09, nDs5, $09, nAs4, $05, nB4, $01, nC5, $09, nCs5, $09
	dc.b	nDs5, $05, nE5, $01, nF5, $09, nDs5, $09, nCs5, $05, nB4, $01
	dc.b	nC5, $09, nCs5, $09, nC5, $06, nAs4, $0C, nGs4, $05, nA4, $01
	dc.b	nAs4, $0C, nDs4, $29, nFs4, $01, nG4, $09, nA4, $09, nAs4, $05
	dc.b	nB4, $01, nC5, $09, nAs4, $09, nC5, $06, nD5, $08, nD5, $01
	dc.b	nDs5, $09, nD5, $06, nC5, $09, nD5, $09, nDs5, $06, nF5, $30
	dc.b	nGs5, $2F, nAs4, $01, nC5, $0C, nAs4, $06, nG4, $09, nC5, $02
	dc.b	nE5, $01, nF5, $0C, nE5, $0C, nC5, $0B, nF4, $01, nG4, $1D
	dc.b	nA4, $01, nAs4, $0C, nA4, $06, nF4, $0B, nG4, $01, nA4, $0C
	dc.b	nG4, $0C, nC4, $0E, nB3, $01, nC4, $1B, nCs4, $0C, nF4, $06
	dc.b	nGs4, $0B, nC5, $01, nCs5, $0C, nC5, $0C, nG4, $0B, nCs4, $01
	dc.b	nDs4, $1D, nCs4, $01, nD4, $0C, nF4, $06, nAs4, $0B, nC5, $01
	dc.b	nD5, $0C, nC5, $0C, nE5, $0B, nFs5, $01, nG5, $1D, nAs4, $01
	dc.b	nC5, $0C, nAs4, $06, nG4, $09, nC5, $02, nE5, $01, nF5, $0C
	dc.b	nE5, $0C, nC5, $0B, nF4, $01, nG4, $1D, nA4, $01, nAs4, $0C
	dc.b	nA4, $06, nF4, $0B, nG4, $01, nA4, $0C, nG4, $0C, nC4, $0E
	dc.b	nB3, $01, nC4, $1B, nCs4, $0C, nF4, $06, nGs4, $0B, nC5, $01
	dc.b	nCs5, $0C, nC5, $0C, nG4, $0B, nCs4, $01, nDs4, $0C, nG4, $06
	dc.b	nC5, $06, nDs5, $06, nE5, $30, nFs5, $30, nRst, $01
	smpsJump            BGM_UGZ_Jump02

; FM5 Data
BGM_UGZ_FM5:
	smpsPan             panCenter, $00
	smpsAlterVol        $05
	smpsAlterNote       $00
	smpsSetvoice        $04

BGM_UGZ_Jump01:
	dc.b	nC3, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nDs4, $05, nRst, $01, nFs4, $05, nRst, $01
	dc.b	nDs4, $03, nGs4, $05, nRst, $01, nDs4, $05, nRst, $01, nDs4, $03
	dc.b	nA4, $05, nRst, $01, nAs4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nFs4, $05, nRst, $01, nDs4, $03, nGs4, $05
	dc.b	nRst, $01, nDs4, $05, nRst, $01, nDs4, $03, nA4, $05, nRst, $01
	dc.b	nAs4, $05, nRst, $01, nDs4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nFs4, $05, nRst, $01, nDs4, $03, nGs4, $05, nRst, $01, nDs4, $05
	dc.b	nRst, $01, nDs4, $03, nA4, $05, nRst, $01, nAs4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nDs4, $05, nRst, $01, nFs4, $05, nRst, $01
	dc.b	nDs4, $03, nGs4, $05, nRst, $01, nDs4, $05, nRst, $01, nDs4, $03
	dc.b	nA4, $05, nRst, $01, nAs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nDs4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nFs4, $05, nRst, $01, nDs4, $03, nGs4, $05, nRst, $01, nDs4, $05
	dc.b	nRst, $01, nDs4, $03, nA4, $05, nRst, $01, nAs4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nDs4, $05, nRst, $01, nFs4, $05, nRst, $01
	dc.b	nDs4, $03, nGs4, $05, nRst, $01, nDs4, $05, nRst, $01, nDs4, $03
	dc.b	nA4, $05, nRst, $01, nAs4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nFs4, $05, nRst, $01, nDs4, $03, nGs4, $05
	dc.b	nRst, $01, nDs4, $05, nRst, $01, nDs4, $03, nA4, $05, nRst, $01
	dc.b	nAs4, $05, nRst, $01, nDs4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nFs4, $05, nRst, $01, nDs4, $03, nGs4, $05, nRst, $01, nDs4, $05
	dc.b	nRst, $01, nDs4, $03, nA4, $05, nRst, $01, nAs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nCs4, $05, nRst, $01, nCs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nCs4, $03, nGs4, $05, nRst, $01, nCs4, $05
	dc.b	nRst, $01, nCs4, $03, nB4, $05, nRst, $01, nCs5, $05, nRst, $01
	dc.b	nCs4, $05, nRst, $01, nCs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nCs4, $03, nGs4, $05, nRst, $01, nCs4, $05, nRst, $01, nCs4, $03
	dc.b	nB4, $05, nRst, $01, nCs5, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nCs4, $05, nRst, $01, nCs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nCs4, $03, nGs4, $05, nRst, $01, nCs4, $03
	dc.b	nB4, $05, nRst, $01, nAs4, $05, nRst, $01, nGs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nD4, $05, nRst, $01
	dc.b	nD4, $05, nRst, $01, nF4, $05, nRst, $01, nD4, $03, nAs4, $05
	dc.b	nRst, $01, nD4, $05, nRst, $01, nD4, $03, nF4, $05, nRst, $01
	dc.b	nAs4, $05, nRst, $01, nE4, $05, nRst, $01, nE4, $05, nRst, $01
	dc.b	nG4, $05, nRst, $01, nE4, $03, nC5, $05, nRst, $01, nE4, $05
	dc.b	nRst, $01, nE4, $03, nG4, $05, nRst, $01, nC5, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nDs4, $05, nRst, $01, nC4, $03, nF4, $05
	dc.b	nRst, $01, nC4, $03, nFs4, $05, nRst, $01, nF4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nC4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nC4, $03, nF4, $05, nRst, $01, nC4, $03, nFs4, $05, nRst, $01
	dc.b	nF4, $05, nRst, $01, nDs4, $05, nRst, $01, nCs4, $05, nRst, $01
	dc.b	nCs4, $05, nRst, $01, nF4, $05, nRst, $01, nCs4, $03, nGs4, $05
	dc.b	nRst, $01, nCs4, $03, nB4, $05, nRst, $01, nAs4, $05, nRst, $01
	dc.b	nGs4, $05, nRst, $01, nC4, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nDs4, $05, nRst, $01, nC4, $03, nF4, $05, nRst, $01, nC4, $03
	dc.b	nFs4, $05, nRst, $01, nF4, $05, nRst, $01, nDs4, $05, nRst, $01
	dc.b	nE4, $05, nRst, $01, nE4, $05, nRst, $01, nGs4, $05, nRst, $01
	dc.b	nE4, $03, nB4, $05, nRst, $01, nE4, $05, nRst, $01, nE4, $03
	dc.b	nGs4, $05, nRst, $01, nB4, $05, nRst, $01, nFs4, $05, nRst, $01
	dc.b	nFs4, $05, nRst, $01, nAs4, $05, nRst, $01, nFs4, $03, nCs5, $05
	dc.b	nRst, $01, nFs4, $05, nRst, $01, nFs4, $03, nAs4, $05, nRst, $01
	dc.b	nCs5, $05, nRst, $02
	smpsJump            BGM_UGZ_Jump01

; PSG2 Data
BGM_UGZ_PSG2:
	smpsAlterNote       $00
	smpsPSGvoice        $00

BGM_UGZ_Jump07:
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nDs1, $05, nRst, $01, nFs1, $05, nRst, $01
	dc.b	nDs1, $03, nGs1, $05, nRst, $01, nDs1, $05, nRst, $01, nDs1, $03
	dc.b	nA1, $05, nRst, $01, nAs1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nFs1, $05, nRst, $01, nDs1, $03, nGs1, $05
	dc.b	nRst, $01, nDs1, $05, nRst, $01, nDs1, $03, nA1, $05, nRst, $01
	dc.b	nAs1, $05, nRst, $01, nDs1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nFs1, $05, nRst, $01, nDs1, $03, nGs1, $05, nRst, $01, nDs1, $05
	dc.b	nRst, $01, nDs1, $03, nA1, $05, nRst, $01, nAs1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nDs1, $05, nRst, $01, nFs1, $05, nRst, $01
	dc.b	nDs1, $03, nGs1, $05, nRst, $01, nDs1, $05, nRst, $01, nDs1, $03
	dc.b	nA1, $05, nRst, $01, nAs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nDs1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nFs1, $05, nRst, $01, nDs1, $03, nGs1, $05, nRst, $01, nDs1, $05
	dc.b	nRst, $01, nDs1, $03, nA1, $05, nRst, $01, nAs1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nDs1, $05, nRst, $01, nFs1, $05, nRst, $01
	dc.b	nDs1, $03, nGs1, $05, nRst, $01, nDs1, $05, nRst, $01, nDs1, $03
	dc.b	nA1, $05, nRst, $01, nAs1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nFs1, $05, nRst, $01, nDs1, $03, nGs1, $05
	dc.b	nRst, $01, nDs1, $05, nRst, $01, nDs1, $03, nA1, $05, nRst, $01
	dc.b	nAs1, $05, nRst, $01, nDs1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nFs1, $05, nRst, $01, nDs1, $03, nGs1, $05, nRst, $01, nDs1, $05
	dc.b	nRst, $01, nDs1, $03, nA1, $05, nRst, $01, nAs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nCs1, $05, nRst, $01, nCs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nCs1, $03, nGs1, $05, nRst, $01, nCs1, $05
	dc.b	nRst, $01, nCs1, $03, nB1, $05, nRst, $01, nCs2, $05, nRst, $01
	dc.b	nCs1, $05, nRst, $01, nCs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nCs1, $03, nGs1, $05, nRst, $01, nCs1, $05, nRst, $01, nCs1, $03
	dc.b	nB1, $05, nRst, $01, nCs2, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nCs1, $05, nRst, $01, nCs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nCs1, $03, nGs1, $05, nRst, $01, nCs1, $03
	dc.b	nB1, $05, nRst, $01, nAs1, $05, nRst, $01, nGs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nD1, $05, nRst, $01
	dc.b	nD1, $05, nRst, $01, nF1, $05, nRst, $01, nD1, $03, nAs1, $05
	dc.b	nRst, $01, nD1, $05, nRst, $01, nD1, $03, nF1, $05, nRst, $01
	dc.b	nAs1, $05, nRst, $01, nE1, $05, nRst, $01, nE1, $05, nRst, $01
	dc.b	nG1, $05, nRst, $01, nE1, $03, nC2, $05, nRst, $01, nE1, $05
	dc.b	nRst, $01, nE1, $03, nG1, $05, nRst, $01, nC2, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nDs1, $05, nRst, $01, nC1, $03, nF1, $05
	dc.b	nRst, $01, nC1, $03, nFs1, $05, nRst, $01, nF1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $05, nRst, $01, nC1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nC1, $03, nF1, $05, nRst, $01, nC1, $03, nFs1, $05, nRst, $01
	dc.b	nF1, $05, nRst, $01, nDs1, $05, nRst, $01, nCs1, $05, nRst, $01
	dc.b	nCs1, $05, nRst, $01, nF1, $05, nRst, $01, nCs1, $03, nGs1, $05
	dc.b	nRst, $01, nCs1, $03, nB1, $05, nRst, $01, nAs1, $05, nRst, $01
	dc.b	nGs1, $05, nRst, $01, nC1, $05, nRst, $01, nC1, $05, nRst, $01
	dc.b	nDs1, $05, nRst, $01, nC1, $03, nF1, $05, nRst, $01, nC1, $03
	dc.b	nFs1, $05, nRst, $01, nF1, $05, nRst, $01, nDs1, $05, nRst, $01
	dc.b	nE1, $05, nRst, $01, nE1, $05, nRst, $01, nGs1, $05, nRst, $01
	dc.b	nE1, $03, nB1, $05, nRst, $01, nE1, $05, nRst, $01, nE1, $03
	dc.b	nGs1, $05, nRst, $01, nB1, $05, nRst, $01, nFs1, $05, nRst, $01
	dc.b	nFs1, $05, nRst, $01, nAs1, $05, nRst, $01, nFs1, $03, nCs2, $05
	dc.b	nRst, $01, nFs1, $05, nRst, $01, nFs1, $03, nAs1, $05, nRst, $01
	dc.b	nCs2, $05, nRst, $02
	smpsJump            BGM_UGZ_Jump07

; PSG3 Data
BGM_UGZ_PSG3:
	smpsPSGform         $E7
	smpsPSGvoice        fTone_02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00

BGM_UGZ_Jump06:
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12
	dc.b	nMaxPSG, $06, nMaxPSG, $0C, nMaxPSG, $0C, nMaxPSG, $12, nMaxPSG, $06, nMaxPSG, $0C
	dc.b	nMaxPSG, $0C, nMaxPSG, $13
	smpsJump            BGM_UGZ_Jump06

; PSG1 Data
BGM_UGZ_PSG1:
	smpsStop

BGM_UGZ_Voices:
;	Voice $00
;	$04
;	$71, $41, $31, $31, 	$12, $12, $12, $12, 	$00, $00, $00, $00
;	$00, $00, $00, $00, 	$0F, $0F, $0F, $0F, 	$23, $00, $23, $00
	smpsVcAlgorithm     $04
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $04, $07
	smpsVcCoarseFreq    $01, $01, $01, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $12, $12, $12, $12
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $00, $00
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $00, $00, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $23, $00, $23

;	Voice $01
;	$3B
;	$51, $71, $61, $41, 	$51, $16, $18, $1A, 	$05, $01, $01, $00
;	$09, $01, $01, $01, 	$17, $97, $27, $47, 	$1C, $22, $15, $00
	smpsVcAlgorithm     $03
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $04, $06, $07, $05
	smpsVcCoarseFreq    $01, $01, $01, $01
	smpsVcRateScale     $00, $00, $00, $01
	smpsVcAttackRate    $1A, $18, $16, $11
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $01, $01, $05
	smpsVcDecayRate2    $01, $01, $01, $09
	smpsVcDecayLevel    $04, $02, $09, $01
	smpsVcReleaseRate   $07, $07, $07, $07
	smpsVcTotalLevel    $00, $15, $22, $1C

;	Voice $02
;	$3E
;	$38, $01, $7A, $34, 	$59, $D9, $5F, $9C, 	$0F, $04, $0F, $0A
;	$02, $02, $05, $05, 	$AF, $AF, $66, $66, 	$28, $00, $23, $00
	smpsVcAlgorithm     $06
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $07, $00, $03
	smpsVcCoarseFreq    $04, $0A, $01, $08
	smpsVcRateScale     $02, $01, $03, $01
	smpsVcAttackRate    $1C, $1F, $19, $19
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $0F, $04, $0F
	smpsVcDecayRate2    $05, $05, $02, $02
	smpsVcDecayLevel    $06, $06, $0A, $0A
	smpsVcReleaseRate   $06, $06, $0F, $0F
	smpsVcTotalLevel    $00, $23, $00, $28

;	Voice $03
;	$34
;	$33, $41, $7E, $74, 	$5B, $9F, $5F, $1F, 	$04, $07, $07, $08
;	$00, $00, $00, $00, 	$FF, $FF, $EF, $FF, 	$23, $00, $29, $07
	smpsVcAlgorithm     $04
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $04, $03
	smpsVcCoarseFreq    $04, $0E, $01, $03
	smpsVcRateScale     $00, $01, $02, $01
	smpsVcAttackRate    $1F, $1F, $1F, $1B
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $07, $07, $04
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $0E, $0F, $0F
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $07, $29, $00, $23

;	Voice $04
;	$28
;	$39, $35, $30, $31, 	$1F, $1F, $1F, $1F, 	$0C, $0A, $07, $0A
;	$07, $07, $07, $09, 	$26, $16, $16, $F6, 	$17, $32, $14, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $03
	smpsVcCoarseFreq    $01, $00, $05, $09
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $07, $0A, $0C
	smpsVcDecayRate2    $09, $07, $07, $07
	smpsVcDecayLevel    $0F, $01, $01, $02
	smpsVcReleaseRate   $06, $06, $06, $06
	smpsVcTotalLevel    $00, $14, $32, $17

