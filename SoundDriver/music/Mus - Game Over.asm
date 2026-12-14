BGM_GameOver_Header:
	smpsHeaderStartSong	1
	smpsHeaderVoice		BGM_GameOver_Voices
	smpsHeaderChan		$04, $03
	smpsHeaderTempo		$02, $08

	smpsHeaderDAC		BGM_GameOver_DAC
	smpsHeaderFM		BGM_GameOver_FM1,	$00, $0C
	smpsHeaderFM		BGM_GameOver_FM2,	$00, $07
	smpsHeaderFM		BGM_GameOver_FM3,	$00, $1C
	smpsHeaderPSG		BGM_GameOver_PSG1,	$00, $02, $00, fTone_02
	smpsHeaderPSG		BGM_GameOver_PSG2,	$00, $06, $00, fTone_02
	smpsHeaderPSG		BGM_GameOver_PSG3,	$00, $02, $00, fTone_02

BGM_GameOver_FM3:
	smpsAlterNote		$03
	dc.b	nRst, $03

BGM_GameOver_FM1:
	smpsSetvoice		$00
	smpsModSet		$1C, $01, $12, $05
	dc.b	nD4, $03, nRst, nD4, nG4, $06, nF4, $03, nRst, $06, nD4, $03, nDs4, $33
	smpsStop

BGM_GameOver_FM2:
	smpsSetvoice		$01
	dc.b	nA1, $06, nRst, $03
	smpsModSet		$01, $01, $60, $80
	dc.b	nA1, $03
	smpsModOff
	dc.b	smpsNoAttack, nA2, $03, nA1, $06, nRst, $03, nF1, nGs1, $33
	smpsStop

BGM_GameOver_PSG2:
	smpsAlterNote		$FE

BGM_GameOver_PSG1:
	dc.b	nA1, $03, $03, $03
	smpsPSGvoice		fTone_04
	smpsModSet		$01, $01, $E0, $80
	dc.b	nA1, $03
	smpsModOff
	dc.b	smpsNoAttack, nA2, $03
	smpsPSGvoice		fTone_02
	dc.b	nA1, $09
	smpsPSGvoice		fTone_04
	smpsModSet		$1C, $01, $04, $05
	dc.b	nF1, $03, nGs1, $33
	smpsStop

BGM_GameOver_PSG3:
	smpsPSGform		$E7
	dc.b	nMaxPSG, $03, $03, $03
	smpsPSGvoice		fTone_04
	dc.b	$06
	smpsPSGvoice		fTone_02
	dc.b	$09, $03

BGM_GameOver_PSG3_Loop:
	dc.b	$06
	smpsPSGAlterVol		$03
	smpsLoop		$00, $04, BGM_GameOver_PSG3_Loop
	smpsStop

BGM_GameOver_DAC:
	dc.b	dDanceCrash, $10
	smpsStop

; --- Voices (1 voice only) ---
BGM_GameOver_Voices:
	; Voice $00
;	$3A
;	$01, $07, $01, $01, 	$8E, $8E, $8D, $53, 	$0E, $0E, $0E, $03
;	$00, $00, $00, $00, 	$1F, $FF, $1F, $0F, 	$18, $28, $27, $80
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

	; Voice $01
;	$3A
;	$61, $3C, $14, $31, 	$9C, $DB, $9C, $DA, 	$04, $09, $04, $03
;	$03, $01, $03, $00, 	$1F, $0F, $0F, $AF, 	$21, $47, $31, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $01, $03, $06
	smpsVcCoarseFreq    $01, $04, $0C, $01
	smpsVcRateScale     $03, $02, $03, $02
	smpsVcAttackRate    $1A, $1C, $1B, $1C
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $04, $09, $04
	smpsVcDecayRate2    $00, $03, $01, $03
	smpsVcDecayLevel    $0A, $00, $00, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $31, $47, $21