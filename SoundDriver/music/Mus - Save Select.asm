BGM_Save_Header:
	smpsHeaderStartSong	1
	smpsHeaderVoice		BGM_Save_Voices
	smpsHeaderChan		$03, $03
	smpsHeaderTempo		$01, $0A

	smpsHeaderDAC		BGM_Save_DAC
	smpsHeaderFM		BGM_Save_FM1,	$00, $0B
	smpsHeaderFM		BGM_Save_FM2,	$00, $0D
	smpsHeaderPSG		BGM_Save_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG		BGM_Save_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG		BGM_Save_PSG3,	$00, $00, $00, fTone_02

; DAC Data
BGM_Save_DAC:
	smpsPan		panCenter, $00
	dc.b	dDanceSnare, $09, $09

BGM_Save_Loop01:
	dc.b	dDanceCrash, $12

BGM_Save_Loop00:
	dc.b	dDanceSnare, dDanceKick
	smpsLoop	$00, $0F, BGM_Save_Loop00
	dc.b	dDanceSnare
	smpsLoop	$01, $03, BGM_Save_Loop01
	dc.b	dDanceCrash

BGM_Save_Loop02:
	dc.b	dDanceSnare, dDanceKick
	smpsLoop	$00, $0F, BGM_Save_Loop02
	smpsPan	panCenter, $00
	smpsJump BGM_Save_DAC

; FM1 Data
BGM_Save_FM1:
	smpsPan		panCenter, $00
	smpsSetvoice	$00
	dc.b	nRst, $12

BGM_Save_Loop0A:
	dc.b	nF2

BGM_Save_Loop09:
	dc.b	$09, nBb2, nC3, nBb2, $12, nC3, nAb2, nBb2, nG2, $09, nAb2, $12
	dc.b	nF2
	smpsLoop	$00, $03, BGM_Save_Loop09
	dc.b	nF2, $09, nBb2, nC3, nBb2, $12, nC3, nAb2, $09, $24, nG2
	smpsLoop	$01, $02, BGM_Save_Loop0A
	dc.b	nRst

BGM_Save_Loop0B:
	dc.b	$7E
	smpsLoop	$00, $09, BGM_Save_Loop0B
	smpsPan		panCenter, $00
	smpsSetvoice	$00
	smpsJump	BGM_Save_FM1

; FM2 Data
BGM_Save_FM2:
	smpsPan		panCenter, $00
	smpsSetvoice	$01
	dc.b	nRst

BGM_Save_Loop07:
	dc.b	$12, nF2, nF2, nF2, $09, $12, $12

BGM_Save_Loop06:
	dc.b	$12, $09, $12, $12, nEb2
	smpsLoop	$00, $02, BGM_Save_Loop06
	dc.b	$09, $12, $12, nCs2, nCs2, nCs2, $09, $12, $12, $12, $09, $12
	dc.b	$12, nC2, nC2, nC2, $09, $12, nEb2, nEb2, nEb2, $09, $12
	smpsLoop	$01, $03, BGM_Save_Loop07
	dc.b	$12, nF2, nF2, nF2, $09, $12, $12

BGM_Save_Loop08:
	dc.b	$12, $09, $12, $12, nEb2
	smpsLoop	$00, $02, BGM_Save_Loop08
	dc.b	$09, $12, $12, nCs2, nCs2, nCs2, $09, $12, $12, $12, $09, $12
	dc.b	$12, nC2, nC2, nC2, $09, $12, nEb2, nEb2, nEb2, $09, nF2, $12
	smpsPan		panCenter, $00
	smpsSetvoice	$00
	smpsJump	BGM_Save_FM2

; PSG3 Data
BGM_Save_PSG3:
	smpsPSGform	$E7
	dc.b	nMaxPSG

BGM_Save_Loop0C:
	dc.b	$09
	smpsLoop	$00, $FF, BGM_Save_Loop0C
	smpsJump BGM_Save_Loop0C

; PSG1 Data
BGM_Save_PSG1:
; PSG2 Data
BGM_Save_PSG2:
	smpsStop

BGM_Save_Voices:
;	Voice $00
;	$3A
;	$08, $04, $24, $04, 	$1F, $1F, $1F, $1F, 	$1F, $15, $19, $1F
;	$00, $00, $0A, $00, 	$0F, $9F, $3F, $0F, 	$18, $00, $00, $00
	smpsVcAlgorithm		$02
	smpsVcFeedback		$07
	smpsVcUnusedBits	$00
	smpsVcDetune		$00, $02, $00, $00
	smpsVcCoarseFreq	$04, $04, $04, $08
	smpsVcRateScale		$00, $00, $00, $00
	smpsVcAttackRate	$1F, $1F, $1F, $1F
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$1F, $19, $15, $1F
	smpsVcDecayRate2	$00, $0A, $00, $00
	smpsVcDecayLevel	$00, $03, $09, $00
	smpsVcReleaseRate	$0F, $0F, $0F, $0F
	smpsVcTotalLevel	$00, $00, $00, $18

;	Voice $01
;	$38
;	$75, $32, $70, $30, 	$1F, $90, $1F, $1F, 	$00, $10, $00, $00
;	$00, $00, $00, $00, 	$08, $15, $08, $08, 	$15, $16, $19, $00
	smpsVcAlgorithm		$00
	smpsVcFeedback		$07
	smpsVcUnusedBits	$00
	smpsVcDetune		$03, $07, $03, $07
	smpsVcCoarseFreq	$00, $00, $02, $05
	smpsVcRateScale		$00, $00, $02, $00
	smpsVcAttackRate	$1F, $1F, $10, $1F
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$00, $00, $10, $00
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcDecayLevel	$00, $00, $01, $00
	smpsVcReleaseRate	$08, $08, $05, $08
	smpsVcTotalLevel	$00, $19, $16, $15

