BGM_AVZInt_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_AVZInt_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $02, $0F

	smpsHeaderDAC       BGM_AVZInt_DAC
	smpsHeaderFM        BGM_AVZInt_FM1,	$0C, $05
	smpsHeaderFM        BGM_AVZInt_FM2,	$0C, $0A
	smpsHeaderFM        BGM_AVZInt_FM3,	$0C, $13
	smpsHeaderFM        BGM_AVZInt_FM4,	$0C, $11
	smpsHeaderFM        BGM_AVZInt_FM5,	$0C, $11
	smpsHeaderPSG       BGM_AVZInt_PSG1,	$0C, $03, $00, $00
	smpsHeaderPSG       BGM_AVZInt_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_AVZInt_PSG3,	$00, $00, $00, fTone_02

; DAC Data
BGM_AVZInt_DAC:
	smpsPan             panCenter, $00

BGM_AVZInt_Loop00:
	dc.b	dDanceKick, $12, $06, $0C, $06, dDanceClap, dDanceKick, $12, $06, $0C, dMidTimpani, $06
	dc.b	dLowTimpani
	smpsLoop            $00, $03, BGM_AVZInt_Loop00
	dc.b	dDanceKick, $12, $06, $0C, $06, dDanceClap, dDanceKick, $18, $03, $03, $03, $03
	dc.b	dDanceSnare, $06, $06, dDanceCrash, $0C

BGM_AVZInt_Loop01:
	dc.b	dDanceSnare, dDanceKick
	smpsLoop            $00, $1F, BGM_AVZInt_Loop01
	dc.b	dDanceSnare

BGM_AVZInt_Loop02:
	dc.b	dDanceKick, $12, $06, $0C, $06, dDanceClap, dDanceKick, $12, $06, $0C, dMidTimpani, $06
	dc.b	dLowTimpani
	smpsLoop            $00, $02, BGM_AVZInt_Loop02
	dc.b	dDanceCrash, $0C

BGM_AVZInt_Loop03:
	dc.b	dDanceSnare, dDanceKick
	smpsLoop            $00, $0F, BGM_AVZInt_Loop03
	dc.b	dDanceSnare

BGM_AVZInt_Loop04:
	dc.b	dDanceKick, $12, $06, $0C, $06, dDanceClap, dDanceKick, $12, $06, $0C, dMidTimpani, $06
	dc.b	dLowTimpani
	smpsLoop            $00, $02, BGM_AVZInt_Loop04
	smpsJump            BGM_AVZInt_DAC

; FM1 Data
BGM_AVZInt_FM1:
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsAlterNote       $03

BGM_AVZInt_Loop0F:
	dc.b	nE1, $0C, $06, nF1, nRst, nF1, nD1, nRst, nE1, $0C, $06, nGs1
	dc.b	nRst, nGs1, nF1, nRst, nE1, $0C, $06, nF1, nRst, nF1, nD1, nRst
	dc.b	nE1, $0C, $06, nA1, nGs1, $03, nE1, nD1, nE1, nGs1, nD1, nAs1
	dc.b	nB1, nE1, $0C, $06, nF1, nRst, nF1, nD1, nRst, nE1, $0C, $06
	dc.b	nGs1, nRst, nGs1, nF1, nRst, nE1, $0C, $06, nF1, nRst, nF1, nD1
	dc.b	nRst, nE1, $0C, $06, nA1, nGs1, $03, nE1, nD1, nE1, nGs1, nE1
	dc.b	nAs1, nB1
	smpsLoop            $00, $02, BGM_AVZInt_Loop0F

BGM_AVZInt_Loop11:
	dc.b	nD1, $0C, $06, $0C, $06, $0C, nC1, nC1

BGM_AVZInt_Loop10:
	dc.b	$06, $0C, $06, $0C, nE1
	smpsLoop            $00, $02, BGM_AVZInt_Loop10
	dc.b	$06, $0C, $06, $0C
	smpsLoop            $01, $02, BGM_AVZInt_Loop11
	dc.b	$0C

BGM_AVZInt_Loop12:
	dc.b	$06, nF1, nRst, nF1, nD1, nRst, nE1, $0C, $06, nGs1, nRst, nGs1
	dc.b	nF1, nRst, nE1, $0C, $06, nF1, nRst, nF1, nD1, nRst, nE1, $0C
	dc.b	$06, nA1, nGs1, $03, nE1, nD1, nE1, nGs1, nD1, nAs1, nB1, nE1
	dc.b	$0C
	smpsLoop            $00, $03, BGM_AVZInt_Loop12
	dc.b	$06, nF1, nRst, nF1, nD1, nRst, nE1, $0C, $06, nGs1, nRst, nGs1
	dc.b	nF1, nRst, nE1, $0C, $06, nF1, nRst, nF1, nD1, nRst, nE1, $0C
	dc.b	$06, nA1, nGs1, $03, nE1, nD1, nE1, nGs1, nD1, nAs1, nB1
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsJump            BGM_AVZInt_FM1

; FM2 Data
BGM_AVZInt_FM2:
	smpsPan             panCenter, $00
	smpsSetvoice        $02
	smpsModSet          $01, $01, $02, $02
	smpsModOff
	smpsAlterNote       $03
	smpsAlterVol        $05

BGM_AVZInt_Loop0C:
	dc.b	nE4, $12, nRst, $06, nB3, nA3, nB3, nC4, nB3, $18, nA3, $0C

BGM_AVZInt_Loop0B:
	dc.b	nF3, nE3, $06, nD3, nE3
	smpsLoop            $00, $03, BGM_AVZInt_Loop0B
	dc.b	nF3, nE3, $0C, nD3
	smpsLoop            $01, $02, BGM_AVZInt_Loop0C
	smpsSetvoice        $01
	smpsModOn
	smpsAlterVol        $FB

BGM_AVZInt_Loop0D:
	dc.b	nE2, $06, nB2, $03, nRst, nE3, nRst, nB2, nRst, nA2, nRst, nB2
	dc.b	nRst, nC3, $06, nB2, nE2, nB2, $03, nRst, nE3, nRst, nB2, nRst
	dc.b	nA2, nRst, nE3, nRst, nG3, $06, nE3
	smpsLoop            $00, $03, BGM_AVZInt_Loop0D
	dc.b	nE2, nB2, $03, nRst, nE3, nRst, nB2, nRst, nA2, nRst, nB2, nRst
	dc.b	nC3, $06, nB2, nE2, nB2, $03, nRst, nE3, nRst, nB2, nRst, nA2
	dc.b	nRst, nA2, $06, $06, nF2, nE2
	smpsSetvoice        $04
	smpsAlterVol        $11
	dc.b	nRst, $02, nD4, $06, nRst, nE4, nF4, nRst, nD4, nE4, nRst, nC4
	dc.b	nRst, nA3, nRst, nF3, $12, nE3, $06, nD3, nE3, nGs3, nA3, nGs3
	dc.b	nA3, nB3, nC4, nB3, nC4, nE4, nF4, nRst, nE4, $0C, nRst, $06
	dc.b	nD4, nRst, nE4, nF4, nRst, nD4, nE4, nRst, nC4, nRst, nA3, nRst
	dc.b	nF3, $12, nE3, $06, nD3, nE3, nGs3, nA3, nGs3, nA3, nB3, nC4
	dc.b	nB3, nC4, nA3, nB3, nRst, nGs3, $0C, nA3, $24, nRst, $0A
	smpsSetvoice        $01
	smpsAlterVol        $EF
	dc.b	$7F, $11

BGM_AVZInt_Loop0E:
	dc.b	nE2, $06, nB2, $03, nRst, nE3, nRst, nB2, nRst, nA2, nRst, nB2
	dc.b	nRst, nC3, $06, nB2, nE2, nB2, $03, nRst, nE3, nRst, nB2, nRst
	dc.b	nA2, nRst, nE3, nRst, nG3, $06, nE3
	smpsLoop            $00, $03, BGM_AVZInt_Loop0E
	dc.b	nE2, nB2, $03, nRst, nE3, nRst, nB2, nRst, nA2, nRst, nB2, nRst
	dc.b	nC3, $06, nB2, nE2, nB2, $03, nRst, nE3, nRst, nB2, nRst, nA2
	dc.b	nRst, nA2, $06, $06, nF2, nE2, nRst, $7F, $3B
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsJump            BGM_AVZInt_FM2

; FM3 Data
BGM_AVZInt_FM3:
	smpsPan             panCenter, $00
	smpsModSet          $01, $01, $02, $02
	smpsSetvoice        $04
	smpsAlterNote       $07
	dc.b	nRst

BGM_AVZInt_Loop09:
	dc.b	$56
	smpsLoop            $00, $09, BGM_AVZInt_Loop09
	dc.b	nD4, $06, nRst, nE4, nF4, nRst, nD4, nE4, nRst, nC4, nRst, nA3
	dc.b	nRst, nF3, $12, nE3, $06, nD3, nE3, nGs3, nA3, nGs3, nA3, nB3
	dc.b	nC4, nB3, nC4, nE4, nF4, nRst, nE4, $0C, nRst, $06, nD4, nRst
	dc.b	nE4, nF4, nRst, nD4, nE4, nRst, nC4, nRst, nA3, nRst, nF3, $12
	dc.b	nE3, $06, nD3, nE3, nGs3, nA3, nGs3, nA3, nB3, nC4, nB3, nC4
	dc.b	nA3, nB3, nRst, nGs3, $0C, nA3, $24, nRst, $7F, $1D

BGM_AVZInt_Loop0A:
	dc.b	nG4, $18, nGs4, nE4, $0C, nF4, nE4, nC4, nB3, $18, nRst, $12
	dc.b	nA3, $06, nB3, $18, nF3, $0C, nD3
	smpsLoop            $00, $02, BGM_AVZInt_Loop0A
	dc.b	nE3, $30, nRst, $7F, $11
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsJump            BGM_AVZInt_FM3

; FM4 Data
BGM_AVZInt_FM4:
	smpsPan             panLeft, $00
	smpsSetvoice        $03

BGM_AVZInt_Loop07:
	dc.b	nB2, $06, $06, nRst, nC3, $0C, $06, nRst, $0C, nB2, $06, $06
	dc.b	nRst, $0C, nD3, nC3
	smpsLoop            $00, $08, BGM_AVZInt_Loop07
	dc.b	nRst, $60, nB2, $06, $06, nRst, nB2, nRst, nB2, nRst, $0C, nB2
	dc.b	$06, $06, nRst, nB2, nRst, nB2, nRst, $6C, nB2, $06, $06, nRst
	dc.b	nB2, nRst, nB2, nRst, $0C, nB2, $06, $06, nRst, nB2, nRst, nGs2
	dc.b	$12, nRst, $7F, $41

BGM_AVZInt_Loop08:
	dc.b	nB2, $06, $06, nRst, nC3, $0C, $06, nRst, $0C, nB2, $06, $06
	dc.b	nRst, $0C, nD3, nC3
	smpsLoop            $00, $04, BGM_AVZInt_Loop08
	dc.b	nRst, $7F, $41
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsJump            BGM_AVZInt_FM4

; FM5 Data
BGM_AVZInt_FM5:
	smpsPan             panRight, $00
	smpsSetvoice        $03
	smpsAlterNote       $04

BGM_AVZInt_Loop05:
	dc.b	nGs2, $06, $06, nRst, nA2, $0C, $06, nRst, $0C, nGs2, $06, $06
	dc.b	nRst, $0C, nB2, nA2
	smpsLoop            $00, $08, BGM_AVZInt_Loop05
	dc.b	nRst, $60, nGs2, $06, $06, nRst, nGs2, nRst, nGs2, nRst, $0C, nGs2
	dc.b	$06, $06, nRst, nGs2, nRst, nGs2, nRst, $6C, nGs2, $06, $06, nRst
	dc.b	nGs2, nRst, nGs2, nRst, $0C, nGs2, $06, $06, nRst, nGs2, nRst, nE2
	dc.b	$12, nRst, $7F, $41

BGM_AVZInt_Loop06:
	dc.b	nGs2, $06, $06, nRst, nA2, $0C, $06, nRst, $0C, nGs2, $06, $06
	dc.b	nRst, $0C, nB2, nA2
	smpsLoop            $00, $04, BGM_AVZInt_Loop06
	dc.b	nRst, $7F, $41
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsPan             panCenter, $00
	smpsSetvoice        $00
	smpsJump            BGM_AVZInt_FM5

; PSG1 Data
BGM_AVZInt_PSG1:
	dc.b	nRst, $7F, $7F, $7F, $03, nE1

BGM_AVZInt_Loop18:
	dc.b	nRst, nE1, nRst, $09, nE1, $03, nRst, $4B, nE1, $03
	smpsLoop            $00, $03, BGM_AVZInt_Loop18
	dc.b	nRst, nE1, nRst, $09, nE1, $03, nRst, $70, $70, $70, $70, $70
	dc.b	$01, nE0, nE1, nE0, nE1, nE0, nE1, nRst, $0C, nE0, $01, nE1
	dc.b	nE0, nE1, nE0, nE1, nRst, $42

BGM_AVZInt_Loop19:
	dc.b	nE1, $03, nRst, nE1, nRst, $09, nE1, $03, nRst, $4B
	smpsLoop            $00, $02, BGM_AVZInt_Loop19
	dc.b	nE1, $03, nRst, nE1, nRst, $09, nE1, $03, nRst, $7F, $7F, $13
	dc.b	nE0, $01, nE1, nE0, nE1, nE0, nE1, nRst, $0C, nE0, $01, nE1
	dc.b	nE0, nE1, nE0, nE1, nRst, $42
	smpsPSGvoice        $00
	smpsPSGvoice        $00
	smpsJump            BGM_AVZInt_PSG1

; PSG3 Data
BGM_AVZInt_PSG3:
	smpsPSGform         $E7
	dc.b	nMaxPSG

BGM_AVZInt_Loop13:
	dc.b	$0C
	smpsLoop            $00, $1C, BGM_AVZInt_Loop13
	smpsPSGvoice        fTone_01
	dc.b	$0C
	smpsPSGvoice        fTone_02
	dc.b	$0C, $0C, $0C

BGM_AVZInt_Loop14:
	dc.b	$06
	smpsLoop            $00, $80, BGM_AVZInt_Loop14

BGM_AVZInt_Loop15:
	dc.b	$0C
	smpsLoop            $00, $10, BGM_AVZInt_Loop15

BGM_AVZInt_Loop16:
	dc.b	$06
	smpsLoop            $00, $40, BGM_AVZInt_Loop16

BGM_AVZInt_Loop17:
	dc.b	$0C
	smpsLoop            $00, $0F, BGM_AVZInt_Loop17
	smpsJump            BGM_AVZInt_PSG3

; PSG2 Data
BGM_AVZInt_PSG2:
	smpsStop

BGM_AVZInt_Voices:
;	Voice $00
;	$3A
;	$60, $66, $60, $61, 	$5F, $99, $5F, $1F, 	$0F, $10, $05, $0D
;	$07, $06, $06, $07, 	$2F, $4F, $1F, $5F, 	$21, $14, $28, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $06, $06, $06, $06
	smpsVcCoarseFreq    $01, $00, $06, $00
	smpsVcRateScale     $00, $01, $02, $01
	smpsVcAttackRate    $1F, $1F, $19, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0D, $05, $10, $0F
	smpsVcDecayRate2    $07, $06, $06, $07
	smpsVcDecayLevel    $05, $01, $04, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $80, $28, $14, $21

;	Voice $01
;	$3A
;	$51, $08, $51, $02, 	$1E, $1E, $1E, $10, 	$1F, $1F, $1F, $0F
;	$00, $00, $00, $02, 	$0F, $0F, $0F, $1F, 	$18, $24, $22, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $05, $00, $05
	smpsVcCoarseFreq    $02, $01, $08, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $10, $1E, $1E, $1E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0F, $1F, $1F, $1F
	smpsVcDecayRate2    $02, $00, $00, $00
	smpsVcDecayLevel    $01, $00, $00, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $80, $22, $24, $18

;	Voice $02
;	$29
;	$33, $02, $02, $01, 	$1F, $1F, $1F, $19, 	$00, $02, $00, $0B
;	$03, $02, $00, $03, 	$00, $11, $00, $16, 	$1A, $1D, $20, $80
	smpsVcAlgorithm     $01
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $03
	smpsVcCoarseFreq    $01, $02, $02, $03
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $19, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0B, $00, $02, $00
	smpsVcDecayRate2    $03, $00, $02, $03
	smpsVcDecayLevel    $01, $00, $01, $00
	smpsVcReleaseRate   $06, $00, $01, $00
	smpsVcTotalLevel    $80, $20, $1D, $1A

;	Voice $03
;	$02
;	$31, $26, $12, $02, 	$17, $17, $10, $1F, 	$05, $08, $02, $08
;	$00, $00, $00, $00, 	$9F, $0F, $0F, $1F, 	$2B, $26, $16, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $01, $02, $03
	smpsVcCoarseFreq    $02, $02, $06, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $10, $17, $17
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $02, $08, $05
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $01, $00, $00, $09
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $80, $16, $26, $2B

;	Voice $04
;	$34
;	$33, $11, $7E, $74, 	$5B, $9F, $5F, $1F, 	$04, $07, $07, $08
;	$00, $00, $00, $00, 	$FF, $FF, $FF, $FF, 	$23, $80, $29, $80
	smpsVcAlgorithm     $04
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $01, $03
	smpsVcCoarseFreq    $04, $0E, $01, $03
	smpsVcRateScale     $00, $01, $02, $01
	smpsVcAttackRate    $1F, $1F, $1F, $1B
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $07, $07, $04
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $0F, $0F, $0F
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $80, $29, $80, $23

