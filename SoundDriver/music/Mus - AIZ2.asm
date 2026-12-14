BGM_AIZ2_Header:
	smpsHeaderStartSong	3
	smpsHeaderVoice		BGM_AIZ2_Voices
	smpsHeaderChan		$06, $03
	smpsHeaderTempo		$01, $15

	smpsHeaderDAC		BGM_AIZ2_DAC
	smpsHeaderFM		BGM_AIZ2_FM1,	$18, $0F
	smpsHeaderFM		BGM_AIZ2_FM2,	$0C, $13
	smpsHeaderFM		BGM_AIZ2_FM3,	$0C, $13
	smpsHeaderFM		BGM_AIZ2_FM4,	$0C, $13
	smpsHeaderFM		BGM_AIZ2_FM5,	$0C, $13
	smpsHeaderPSG		BGM_AIZ2_PSG1,	$F4, $04, $00, fTone_09
	smpsHeaderPSG		BGM_AIZ2_PSG2,	$F4, $04, $00, fTone_09
	smpsHeaderPSG		BGM_AIZ2_PSG3,	$00, $03, $00, fTone_09

; Unreachable
	smpsStop
	smpsStop

BGM_AIZ2_Call00:
	dc.b	dKick, $0C, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick, $0C
	dc.b	dSnare, dKick, dKick, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick
	dc.b	dSnare, dSnare, $0C, dKick, $06, dSnare
	smpsReturn

BGM_AIZ2_Call01:
	dc.b	dKick, $0C, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick, $0C
	dc.b	dSnare, dKick
	smpsReturn

; DAC Data
BGM_AIZ2_DAC:
	smpsCall            BGM_AIZ2_Call00
	smpsLoop            $01, $03, BGM_AIZ2_DAC
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick, dSnare, dSnare
	dc.b	dSnare, dMidTom, $0C

BGM_AIZ2_Loop00:
	smpsCall            BGM_AIZ2_Call00
	smpsLoop            $01, $03, BGM_AIZ2_Loop00
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, $18, dKick, $15, dSnare, $02, dSnare, $01, dSnare, $06, dSnare, $0C
	dc.b	dSnare, dSnare, $06, dSnare, $0C

BGM_AIZ2_Loop01:
	smpsCall            BGM_AIZ2_Call00
	smpsLoop            $01, $03, BGM_AIZ2_Loop01
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, $06, dSnare, $0C, dSnare, $06, dMidTom, $0C, dKick, $06, dSnare, $0C
	dc.b	dSnare, $06, dHiTom, $0C, dSnare, $06, dSnare, dFloorTom, dSnare
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick, dSnare, dSnare
	dc.b	$0C, dKick, $06, dSnare
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick, dSnare, dSnare
	dc.b	dSnare, dMidTom, $0C
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick, dSnare, dSnare
	dc.b	$0C, dKick, $06, dSnare
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, dKick, dSnare, $06, dSnare, dKick, dSnare, $0C, dSnare, $06, dKick, dSnare
	dc.b	dSnare, dSnare, dSnare, dSnare
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, dKick, dSnare, dKick, $06, dSnare, $0C, dSnare, $06, dKick, dSnare, dSnare
	dc.b	$0C, dKick, $06, dSnare
	smpsCall            BGM_AIZ2_Call01
	dc.b	dKick, dKick, dSnare, $06, dKick, $0C, dKick, $06, dHiTom, dMidTom, $0C, dFloorTom
	dc.b	$06, dSnare, dSnare, dMidTom, $0C
	smpsJump            BGM_AIZ2_DAC

; Unreachable
	smpsStop

; FM1 Data
BGM_AIZ2_FM1:
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nC1, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nC2, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nA0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nA1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nBb0, $0C, nBb0, $03, nRst, nA0, $0C, nBb0, nG0, nC1
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nC2, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nA0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nA1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nBb0, $0C, nF0, $06, nRst
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nF1, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nG0, $06
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nG1, $0C
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nC1
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nC2, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nA0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nA1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nBb0, $0C, nBb0, $03, nRst, nA0, $0C, nBb0, nG0, nC1
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nC2, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nA0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nA1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nBb0, $0C, nF0, $06, nRst
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nF1, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nG0, $06
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nG1, $0C
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nC1
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nC2, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nA0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nA1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nBb0, $0C, nBb0, $03, nRst, nA0, $0C, nBb0, nG0, nC1
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nC2, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nA0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nA1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nBb0, $0C, nF0, $06, nRst
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nF1, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nG0, $06
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nG1, $0C
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nC1
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nC2, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nA0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nA1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nBb0, $0C, nBb0, $03, nRst, nA0, $0C, nBb0, nG0, nF0, $06
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nF1, $03, nRst, $09
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nF0, $0C
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nF1, $03, nRst
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nG0, $0C, nRst, $06
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	dc.b	nG1
	smpsSetvoice        $15
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nF1, nEb1, nF1, nEb1, nD1, nBb0, nC1, $18, nEb1, $12, nF1, $0C
	dc.b	nEb1, $03, nRst, nF1, $0C, nG1, nEb1, nC1, $18, nEb1, $12, nF1
	dc.b	$0C, nEb1, $03, nRst, nF1, $0C, nG1, nBb1, nC1, $18, nEb1, $12
	dc.b	nF1, $0C, nEb1, $03, nRst, nF1, $0C, nG1, nEb1, nC1, $18, nEb1
	dc.b	$12, nF1, $0C, nEb1, $03, nRst, nF1, $0C, nG0, nBb0, nC1, $18
	dc.b	nEb1, $12, nF1, $0C, nEb1, $03, nRst, nF1, $0C, nG1, nEb1, nC1
	dc.b	$18, nEb1, $12, nF1, $0C, nEb1, $03, nRst, nF1, $0C, nG1, nBb1
	dc.b	nC1, $18, nEb1, $12, nF1, $0C, nEb1, $03, nRst, nF1, $0C, nF1
	dc.b	nEb1, nG0, $18, nD1, $12, nF1, $0C, nFs1, $03, nRst, nG1, $0C
	dc.b	nG0, $18, nC1, nC1, $12, nEb1, $0C, nC1, $03, nRst, nEb1, $0C
	dc.b	nF1, nG1, nF0, $18, nF0, $12, nG0, $0C, nF0, $03, nRst, nG0
	dc.b	$0C, nBb0, nB0, nC1, $18, nC1, $12, nEb1, $0C, nC1, $03, nRst
	dc.b	nEb1, $0C, nF1, nG1, nF0, $18, nF0, $12, nG0, $0C, nF0, $03
	dc.b	nRst, nG0, $0C, nBb0, nB0, nC1, $18, nC1, $12, nEb1, $0C, nC1
	dc.b	$03, nRst, nEb1, $0C, nF1, nG1, nF0, $18, nF0, $12, nG0, $0C
	dc.b	nF0, $03, nRst, nG0, $0C, nBb0, nB0, nC1, $18, nC1, $12, nEb1
	dc.b	$0C, nC1, $03, nRst, nEb1, $0C, nF1, nG1, nF0, $12, nF1, $03
	dc.b	nRst, $09, nF0, $06, nG0, $18, nG1, $03, nRst, $09, nFs0, $0C
	dc.b	nFs1, $03, nRst, $09, nF0, $18, nF0, $12, nF0, $0C, nF0, $03
	dc.b	nRst, nC1, $0C, nF1, nF0, nG0, $18, nG0, $12, nG0, $0C, nG0
	dc.b	$03, nRst, nD1, $0C, nG1, nG0, nC1, nG0, nBb0, nG0, $06, nC1
	dc.b	$0C, nC1, $06, nG0, $0C, nBb0, nG0, nC1, nG0, nBb0, nG0, $06
	dc.b	nC1, $0C, nC1, $06, nG0, $0C, nBb0, nG0, nF0, $18, nF0, $12
	dc.b	nF0, $0C, nF0, $03, nRst, nC1, $0C, nF1, nF0, nG0, $18, nG0
	dc.b	$12, nG0, $0C, nG0, $03, nRst, nD1, $0C, nG1, nG0, nC1, nG0
	dc.b	nBb0, nG0, $06, nC1, $0C, nC1, $06, nG0, $0C, nBb0, nG0, nC1
	dc.b	nC1, nEb1, nEb1, $06, nF1, $0C, nEb1, $06, nF1, $0C, nG0, nFs0
	dc.b	nF0, $18, nF0, $12, nF0, $0C, nF0, $03, nRst, nC1, $0C, nF1
	dc.b	nF0, nG0, $18, nG0, $12, nG0, $0C, nG0, $03, nRst, nD1, $0C
	dc.b	nG1, nG0, nAb0, $18, nAb0, $12, nAb0, $0C, nAb0, $03, nRst, nEb1
	dc.b	$0C, nAb1, nAb0, nBb0, $18, nBb0, $12, nBb0, $0C, nBb0, $03, nRst
	dc.b	nD1, $0C, nEb1, nF1
	smpsJump            BGM_AIZ2_FM1

; Unreachable
	smpsStop

; FM2 Data
BGM_AIZ2_FM2:
	dc.b	nRst, $0C
	smpsSetvoice        $12
	smpsAlterNote       $03
	smpsModSet          $00, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nG3, $06, nRst, $0C, nA3, $06, nRst, $0C, nBb3, $06, nRst, $36
	smpsSetvoice        $06
	smpsAlterNote       $03
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nC4, $06, nRst, $12, nD3, $06, nC3, $06, nRst, $30
	smpsSetvoice        $12
	smpsAlterNote       $03
	smpsModSet          $00, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nBb3, $06, nRst, $0C, nA3, $06, nRst, $0C, nG3, $06
	dc.b	nRst, $2A
	smpsSetvoice        $06
	smpsAlterNote       $03
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nRst, $30, nF3, $06, nA3, $06, nF4, $06, nEb4, $1D, nRst, $01
	smpsSetvoice        $12
	smpsAlterNote       $03
	smpsModSet          $00, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nG3, $06, nRst, $0C, nA3, $06, nRst, $0C, nBb3, $06
	dc.b	nRst, $2A
	smpsSetvoice        $06
	smpsAlterNote       $03
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, nC4, $06, nRst, $12, nD3, $06, nC3, $06, nRst, $30
	smpsSetvoice        $12
	smpsAlterNote       $03
	smpsModSet          $00, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nBb3, $06, nRst, $0C, nA3, $06, nRst, $0C, nG3, $06
	dc.b	nRst, $2A
	smpsSetvoice        $06
	smpsAlterNote       $03
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nA3, $06, nRst, $0C, nA3, $06, nRst, $0C, nB3, $17, nRst, $01
	smpsSetvoice        $17
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B, nRst, $01
	dc.b	nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nG2, $3B, nRst, $3D
	smpsSetvoice        $17
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B, nRst, $01
	dc.b	nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nC3, $3B, nRst, $3D
	smpsSetvoice        $17
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B, nRst, $01
	dc.b	nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nG2, $3B, nRst, $31
	smpsSetvoice        $17
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B
	dc.b	nRst, $01, nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nC3, $3B
	dc.b	nRst, $01
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nA3, $05, nRst, $01, nB3, $05, nRst, $07, nB3, $06
	dc.b	nB3, $06, nB3, $06, nB3, $06, nRst, $06, nC4, $05, nRst, $01
	dc.b	nB3, $1D, nRst, $0D, nBb3, $0B, nRst, $01, nBb3, $0B, nRst, $0D
	dc.b	nA3, $05, nRst, $0D, nBb3, $05, nRst, $19, nC3, $05, nRst, $01
	dc.b	nG3, $05, nRst, $01, nC4, $05, nRst, $01, nBb3, $05, nRst, $07
	dc.b	nBb3, $05, nRst, $07, nA3, $05, nRst, $07, nA3, $05, nRst, $07
	dc.b	nF3, $05, nRst, $01, nC3, $05, nRst, $1F, nBb3, $0B, nRst, $01
	dc.b	nBb3, $0B, nRst, $0D, nA3, $05, nRst, $0D, nBb3, $05, nRst, $19
	dc.b	nC3, $05, nRst, $01, nG3, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nBb3, $05, nRst, $07, nBb3, $05, nRst, $07, nA3, $05, nRst, $07
	dc.b	nA3, $05, nRst, $07, nBb3, $05, nRst, $01, nC4, $05, nRst, $1F
	dc.b	nBb3, $0B, nRst, $01, nBb3, $0B, nRst, $0D, nA3, $05, nRst, $0D
	dc.b	nBb3, $05, nRst, $19, nC3, $05, nRst, $01, nG3, $05, nRst, $01
	dc.b	nC4, $05, nRst, $01, nBb3, $05, nRst, $07, nBb3, $05, nRst, $07
	dc.b	nA3, $05, nRst, $07, nA3, $05, nRst, $07, nF3, $05, nRst, $01
	dc.b	nC3, $05, nRst, $1F, nBb3, $0B, nRst, $01, nBb3, $0B, nRst, $0D
	dc.b	nA3, $05, nRst, $0D, nBb3, $05, nRst, $19, nC3, $05, nRst, $01
	dc.b	nG3, $05, nRst, $01, nC4, $05, nRst, $01, nBb3, $05, nRst, $07
	dc.b	nBb3, $05, nRst, $07, nA3, $05, nRst, $07
	smpsSetvoice        $06
	smpsAlterNote       $03
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nA3, $06, nBb3, $06, nC4, $06, nEb4, $06, nD4, $06, nBb3, $06
	dc.b	nC4, $06
	smpsSetvoice        $12
	smpsAlterNote       $03
	smpsModSet          $00, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nAb3, $0B, nRst, $01, nC4, $0B, nRst, $01, nG4, $0B
	dc.b	nRst, $01, nF4, $05, nRst, $0D, nEb4, $05, nRst, $0D, nD4, $05
	dc.b	nRst, $07

BGM_AIZ2_Loop0B:
	dc.b	nB3, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop0B
	dc.b	nG3, $05, nRst, $07, nB3, $05, nRst, $0D, nC4, $05, nRst, $0D
	dc.b	nD4, $05, nRst, $07

BGM_AIZ2_Loop0C:
	dc.b	nEb4, $03, nRst, $01
	smpsLoop            $00, $0C, BGM_AIZ2_Loop0C

BGM_AIZ2_Loop0D:
	dc.b	nD4, $03, nRst, $01
	smpsLoop            $00, $0C, BGM_AIZ2_Loop0D

BGM_AIZ2_Loop0E:
	dc.b	nC4, $03, nRst, $01
	smpsLoop            $00, $0C, BGM_AIZ2_Loop0E

BGM_AIZ2_Loop0F:
	dc.b	nG3, $03, nRst, $01
	smpsLoop            $00, $0B, BGM_AIZ2_Loop0F
	dc.b	nG3, $03, nRst, $0D, nAb3, $0B, nRst, $01, nC4, $0B, nRst, $01
	dc.b	nG4, $0B, nRst, $01, nF4, $05, nRst, $0D, nEb4, $05, nRst, $0D
	dc.b	nD4, $05, nRst, $07

BGM_AIZ2_Loop10:
	dc.b	nB3, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop10
	dc.b	nG3, $05, nRst, $07, nB3, $05, nRst, $0D, nC4, $05, nRst, $0D
	dc.b	nD4, $05, nRst, $07

BGM_AIZ2_Loop11:
	dc.b	nEb4, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop11
	dc.b	nD4, $05, nRst, $01, nEb4, $05, nRst, $01

BGM_AIZ2_Loop12:
	dc.b	nF4, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop12
	dc.b	nEb4, $05, nRst, $01, nF4, $05, nRst, $01

BGM_AIZ2_Loop13:
	dc.b	nG4, $03, nRst, $01
	smpsLoop            $00, $15, BGM_AIZ2_Loop13
	dc.b	nG4, $03, nRst, $2D, nF3, $05, nRst, $01, nG3, $05, nRst, $01
	dc.b	nAb3, $05, nRst, $0D, nBb3, $05, nRst, $0D, nC4, $05, nRst, $2B
	dc.b	nG3, $05, nRst, $01, nAb3, $05, nRst, $01, nBb3, $05, nRst, $0D
	dc.b	nC4, $05, nRst, $0D, nD4, $05, nRst, $07, nAb2, $05, nRst, $01
	dc.b	nC3, $05, nRst, $01, nEb3, $05, nRst, $01, nAb3, $05, nRst, $01
	dc.b	nEb3, $05, nRst, $01, nAb3, $05, nRst, $01, nC4, $05, nRst, $01
	dc.b	nEb4, $05, nRst, $01, nC4, $05, nRst, $01, nEb4, $05, nRst, $01
	dc.b	nAb4, $05, nRst, $01, nC5, $05, nRst, $01, nAb4, $05, nRst, $01
	dc.b	nC5, $05, nRst, $01, nEb5, $05, nRst, $01, nAb5, $05, nRst, $01
	dc.b	nRst, $60
	smpsJump            BGM_AIZ2_FM2

; Unreachable
	smpsStop

; FM3 Data
BGM_AIZ2_FM3:
	smpsSetvoice        $12
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nRst, $0C, nEb3, $06, nRst, $0C, nF3, $06, nRst, $0C, nG3, $06
	dc.b	nRst, $36
	smpsSetvoice        $06
	smpsAlterNote       $FD
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nG3, $06, nRst, $12, nF2, $06, nG2, $06, nRst, $30
	smpsSetvoice        $12
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nRst, $0C, nG3, $06, nRst, $0C, nF3, $06, nRst, $0C, nEb3, $06
	dc.b	nRst, $2A
	smpsSetvoice        $06
	smpsAlterNote       $FD
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nRst, $30, nD3, $06, nF3, $06, nD4, $06, nC4, $1D, nRst, $01
	smpsSetvoice        $12
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nRst, $0C, nEb3, $06, nRst, $0C, nF3, $06, nRst, $0C, nG3, $06
	dc.b	nRst, $2A
	smpsSetvoice        $06
	smpsAlterNote       $FD
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, nG3, $06, nRst, $12, nF2, $06, nG2, $06, nRst, $30
	smpsSetvoice        $12
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nRst, $0C, nG3, $06, nRst, $0C, nF3, $06, nRst, $0C, nEb3, $06
	dc.b	nRst, $2A
	smpsSetvoice        $06
	smpsAlterNote       $FD
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nF3, $06, nRst, $0C, nF3, $06, nRst, $0C, nG3, $17, nRst, $01
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B, nRst, $01
	dc.b	nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nG2, $3B, nRst, $31
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B
	dc.b	nRst, $01, nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nC3, $3B
	dc.b	nRst, $3D
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B, nRst, $01
	dc.b	nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nG2, $3B, nRst, $3D
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nEb2, $0B, nRst, $01, nG2, $0B, nRst, $01, nEb3, $0B, nRst, $01
	dc.b	nD3, $05, nRst, $0D, nBb2, $05, nRst, $0D, nC3, $3B, nRst, $01
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nCs4, $05, nRst, $01, nD4, $05, nRst, $07, nD4, $06
	dc.b	nD4, $06, nD4, $06, nD4, $06, nRst, $06, nEb4, $05, nRst, $01
	dc.b	nD4, $1D, nRst, $0D, nG3, $0B, nRst, $01, nG3, $0B, nRst, $0D
	dc.b	nF3, $05, nRst, $0D, nG3, $05, nRst, $19
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nC5, $05, nRst, $07, nA4, $05, nRst, $01, nBb4, $05, nRst, $07
	dc.b	nG4, $05, nRst, $07, nC5, $05, nRst, $07, nA4, $05, nRst, $01
	dc.b	nBb4, $05, nRst, $07, nG4, $05, nRst, $1F, nG3, $0B, nRst, $01
	dc.b	nG3, $0B, nRst, $0D, nF3, $05, nRst, $0D, nG3, $05, nRst, $19
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nC5, $05, nRst, $07, nA4, $05, nRst, $01, nBb4, $05, nRst, $07
	dc.b	nG4, $05, nRst, $07, nC5, $05, nRst, $07, nA4, $05, nRst, $01
	dc.b	nBb4, $05, nRst, $07, nG4, $05, nRst, $1F, nG3, $0B, nRst, $01
	dc.b	nG3, $0B, nRst, $0D, nF3, $05, nRst, $0D, nG3, $05, nRst, $19
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nC5, $05, nRst, $07, nA4, $05, nRst, $01, nBb4, $05, nRst, $07
	dc.b	nG4, $05, nRst, $07, nC5, $05, nRst, $07, nA4, $05, nRst, $01
	dc.b	nBb4, $05, nRst, $07, nG4, $05, nRst, $1F, nG3, $0B, nRst, $01
	dc.b	nG3, $0B, nRst, $0D, nF3, $05, nRst, $0D, nG3, $05, nRst, $4F
	dc.b	nF3, $06, nG3, $06, nA3, $06, nC4, $06, nBb3, $06, nG3, $06
	dc.b	nA3, $06
	smpsSetvoice        $12
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nRst, $0C, nAb3, $0B, nRst, $01, nC4, $0B, nRst, $01, nG4, $0B
	dc.b	nRst, $01, nF4, $05, nRst, $0D, nEb4, $05, nRst, $0D, nD4, $05
	dc.b	nRst, $07

BGM_AIZ2_Loop02:
	dc.b	nB3, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop02
	dc.b	nG3, $05, nRst, $07, nB3, $05, nRst, $0D, nC4, $05, nRst, $0D
	dc.b	nD4, $05, nRst, $07

BGM_AIZ2_Loop03:
	dc.b	nEb4, $03, nRst, $01
	smpsLoop            $00, $0C, BGM_AIZ2_Loop03

BGM_AIZ2_Loop04:
	dc.b	nD4, $03, nRst, $01
	smpsLoop            $00, $0C, BGM_AIZ2_Loop04

BGM_AIZ2_Loop05:
	dc.b	nC4, $03, nRst, $01
	smpsLoop            $00, $0C, BGM_AIZ2_Loop05

BGM_AIZ2_Loop06:
	dc.b	nG3, $03, nRst, $01
	smpsLoop            $00, $0B, BGM_AIZ2_Loop06
	dc.b	nG3, $03, nRst, $0D, nAb3, $0B, nRst, $01, nC4, $0B, nRst, $01
	dc.b	nG4, $0B, nRst, $01, nF4, $05, nRst, $0D, nEb4, $05, nRst, $0D
	dc.b	nD4, $05, nRst, $07

BGM_AIZ2_Loop07:
	dc.b	nB3, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop07
	dc.b	nG3, $05, nRst, $07, nB3, $05, nRst, $0D, nC4, $05, nRst, $0D
	dc.b	nD4, $05, nRst, $07

BGM_AIZ2_Loop08:
	dc.b	nEb4, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop08
	dc.b	nD4, $05, nRst, $01, nEb4, $05, nRst, $01

BGM_AIZ2_Loop09:
	dc.b	nF4, $03, nRst, $01
	smpsLoop            $00, $09, BGM_AIZ2_Loop09
	dc.b	nEb4, $05, nRst, $01, nF4, $05, nRst, $01

BGM_AIZ2_Loop0A:
	dc.b	nG4, $03, nRst, $01
	smpsLoop            $00, $15, BGM_AIZ2_Loop0A
	dc.b	nG4, $03, nRst, $2D, nD3, $05, nRst, $01, nEb3, $05, nRst, $01
	dc.b	nF3, $05, nRst, $0D, nG3, $05, nRst, $0D, nAb3, $05, nRst, $2B
	dc.b	nEb3, $05, nRst, $01, nF3, $05, nRst, $01, nG3, $05, nRst, $0D
	dc.b	nAb3, $05, nRst, $0D, nBb3, $05, nRst, $07
	smpsSetvoice        $10
	smpsAlterNote       $FD
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nC5, $23, nRst, $01, nC5, $05, nRst, $01, nD5, $05, nRst, $01
	dc.b	nEb5, $11, nRst, $01, nD5, $11, nRst, $01, nC5, $0B, nRst, $01
	dc.b	nG5, $60
	smpsJump            BGM_AIZ2_FM3

; Unreachable
	smpsStop

; FM4 Data
BGM_AIZ2_FM4:
	smpsSetvoice        $16
	smpsAlterNote       $FF
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nG3, nRst, $06, nG3, $0C, nRst, $06, nG3, $0C, nRst
	dc.b	$06, nG3, $0C, nRst, $06, nG3, $0C, nRst, $60
	smpsSetvoice        $16
	smpsAlterNote       $FF
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nG3, nRst, $06, nG3, $0C, nRst, nA3, $03, nRst, $09
	dc.b	nG3, $06, nRst, $0C, nF3
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nC4, $01, nRst, $05, nC4, $01, nRst, $05, nC5, $01, nRst, $05
	dc.b	nC4, $01, nRst, $05, nBb4, $01, nRst, $05, nC4, $01, nRst, $05
	dc.b	nBb4, $01, nRst, $05, nC5, $01, nRst, $35
	smpsSetvoice        $16
	smpsAlterNote       $FF
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nG3, nRst, $06, nG3, $0C, nRst, $06, nG3, $0C, nRst
	dc.b	$06, nG3, $0C, nRst, $06, nG3, $0C, nRst, $60
	smpsSetvoice        $16
	smpsAlterNote       $FF
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nG3, nRst, $06, nG3, $0C, nRst, nA3, $03, nRst, $09
	dc.b	nG3, $06, nRst, $0C, nF3, nRst, $60
	smpsFMAlterVol      $08
	smpsSetvoice        $16
	smpsAlterNote       $FF
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nEb3, nRst, $06, nEb3, $0C, nRst, $06, nF3, $0C, nRst
	dc.b	$06, nF3, $0C, nRst, $06, nF3, $0C, nRst, nG3, nRst, $06, nG3
	dc.b	$0C, nRst, $06, nF3, $0C, nRst, $06, nF3, $0C, nRst, $06, nF3
	dc.b	$0C, nRst, nEb3, nRst, $06, nEb3, $0C, nRst, $06, nF3, $0C, nRst
	dc.b	$06, nF3, $0C, nRst, $06, nF3, $0C
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, nA4, $05, nRst, $01, nBb4, $05, nRst, $07, nBb4, $02, nRst
	dc.b	$04, nBb4, $02, nRst, $04, nBb4, $02, nRst, $04, nBb4, $02, nRst
	dc.b	$0A, nC5, $05, nRst, $01, nBb4, $1D, nRst, $01
	smpsSetvoice        $16
	smpsAlterNote       $FF
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nRst, $0C, nEb3, nRst, $06, nEb3, $0C, nRst, $06, nF3, $0C, nRst
	dc.b	$06, nF3, $0C, nRst, $06, nF3, $0C, nRst, nG3, nRst, $06, nG3
	dc.b	$0C, nRst, $06, nF3, $0C, nRst, $06, nF3, $0C, nRst, $06, nF3
	dc.b	$0C, nRst, nEb3, nRst, $06, nEb3, $0C, nRst, $06, nF3, $0C, nRst
	dc.b	$06, nF3, $0C, nRst, $06, nF3, $0C
	smpsFMAlterVol      $F8
	smpsSetvoice        $0F
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	smpsCall            BGM_AIZ2_Call02
	smpsCall            BGM_AIZ2_Call03
	dc.b	nA4, $11, nRst, $01, nBb4, $11, nRst, $01, nC5, $23, nRst, $19
	smpsSetvoice        $1E
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nEb3, $2F, nRst, $01, nC3, $2F, nRst, $01, nG3, $0F, nRst, $01
	dc.b	nF3, $0F, nRst, $01, nEb3, $0F, nRst, $01, nD3, $0F, nRst, $01
	dc.b	nEb3, $0F, nRst, $01, nF3, $0F, nRst, $01, nRst, $0C
	smpsSetvoice        $1E
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nG3, nBb3, $0B, nRst, $01, nEb4, $0B, nRst, $01, nD4, $05, nRst
	dc.b	$0D, nBb3, $05, nRst, $0D, nC4, $05, nRst, $07, nG3, $2F, nRst
	dc.b	$01
	smpsSetvoice        $06
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nBb3, $05, nRst, $0D, nAb3, $05, nRst, $0D, nG3, $05, nRst, $07
	smpsSetvoice        $1E
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nEb3, $2F, nRst, $01, nC3, $2F, nRst, $01, nG3, $0F, nRst, $01
	dc.b	nF3, $0F, nRst, $01, nEb3, $0F, nRst, $01, nD3, $0F, nRst, $01
	dc.b	nEb3, $0F, nRst, $01, nF3, $0F, nRst, $01, nG3, $0C
	smpsSetvoice        $1E
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nG3, nBb3, $0B, nRst, $01, nEb4, $0B, nRst, $01, nD4, $05, nRst
	dc.b	$0D, nBb3, $05, nRst, $0D, nC4, $05, nRst, $07, nG3, $2F, nRst
	dc.b	$01
	smpsSetvoice        $06
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nBb3, $05, nRst, $0D, nAb3, $05, nRst, $0D, nG3, $05, nRst, $07
	smpsSetvoice        $06
	smpsAlterNote       $03
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nAb3, $1D, nRst, $07, nAb3, $06, nBb3, $06, nC4, $11, nRst, $01
	dc.b	nBb3, $11, nRst, $01, nAb3, $0B, nRst, $01, nBb3, $1D, nRst, $07
	dc.b	nBb3, $06, nC4, $06, nD4, $11, nRst, $01, nC4, $11, nRst, $01
	dc.b	nBb3, $0B, nRst, $01, nC4, $2F, nRst, $01, nAb3, $2F, nRst, $01
	dc.b	nEb4, $17, nRst, $01, nD4, $17, nRst, $01, nEb4, $17, nRst, $01
	dc.b	nF4, $17, nRst, $01
	smpsJump            BGM_AIZ2_FM4

; Unreachable
	smpsStop

BGM_AIZ2_Call02:
	dc.b	nRst, $54, nEb4, $05, nRst, $01, nF4, $05, nRst, $01
	smpsReturn

BGM_AIZ2_Call03:
	dc.b	nG4, $05, nRst, $0D, nC4, $05, nRst, $0D, nBb4, $11, nRst, $07
	dc.b	nBb4, $05, nRst, $07, nBb4, $05, nRst, $07, nG4, $05, nRst, $07
	dc.b	nA4, $05, nRst, $0D, nF4, $05, nRst, $0D, nC4, $29, nRst, $07
	dc.b	nEb4, $05, nRst, $01, nF4, $05, nRst, $01, nG4, $05, nRst, $0D
	dc.b	nC4, $05, nRst, $0D, nBb4, $11, nRst, $07, nBb4, $05, nRst, $07
	dc.b	nBb4, $05, nRst, $07, nC5, $05, nRst, $07, nA4, $2F, nRst, $25
	dc.b	nEb4, $05, nRst, $01, nF4, $05, nRst, $01, nG4, $05, nRst, $0D
	dc.b	nC4, $05, nRst, $0D, nBb4, $0B, nRst, $07, nBb4, $06, nBb4, $06
	dc.b	nRst, $06, nBb4, $05, nRst, $07, nG4, $05, nRst, $07, nA4, $05
	dc.b	nRst, $0D, nF4, $05, nRst, $0D, nC4, $23, nRst, $0D, nEb4, $05
	dc.b	nRst, $01, nF4, $05, nRst, $01, nG4, $05, nRst, $0D, nC4, $05
	dc.b	nRst, $0D, nBb4, $11, nRst, $07, nBb4, $05, nRst, $07, nBb4, $05
	dc.b	nRst, $07, nC5, $05, nRst, $07
	smpsReturn

; FM5 Data
BGM_AIZ2_FM5:
	smpsSetvoice        $16
	smpsAlterNote       $02
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nC3, $0C, nBb3, nC3, $06, nBb3, $0C, nC3, $06, nBb3, $0C, nC3
	dc.b	$06, nBb3, $0C, nC3, $06, nBb3, $60, $0C
	smpsSetvoice        $16
	smpsAlterNote       $02
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nC3, nBb3, nC3, $06, nBb3, $0C, nC3, nC4, $06, nC3, nBb3, $0C
	dc.b	nC3, $06, nA3, $0C
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nC4, $03, nRst, nC4, nRst, nC5, nRst, nC4, nRst, nBb4, nRst, nC4
	dc.b	nRst, nBb4, nRst, nC5, $03, nRst, $33
	smpsSetvoice        $16
	smpsAlterNote       $02
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nC3, $0C, nBb3, nC3, $06, nBb3, $0C, nC3, $06, nBb3, $0C, nC3
	dc.b	$06, nBb3, $0C, nC3, $06, nBb3, $60, $0C
	smpsSetvoice        $16
	smpsAlterNote       $02
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nC3, nBb3, nC3, $06, nBb3, $0C, nC3, nC4, $06, nC3, nBb3, $0C
	dc.b	nC3, $06, nA3, $60, $0C
	smpsFMAlterVol      $08
	smpsSetvoice        $16
	smpsAlterNote       $02
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nC3, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3, $06
	dc.b	nA3, $0C, nC3, $06, nA3, $0C, nC3, nBb3, nC3, $06, nBb3, $0C
	dc.b	nC3, $06, nA3, $0C, nC3, $06, nA3, $0C, nC3, $06, nA3, $0C
	dc.b	nC3, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3, $06
	dc.b	nA3, $0C, nC3, $06, nA3, $0C
	smpsSetvoice        $17
	smpsAlterNote       $FE
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	smpsNoAttack, $0C, nD4, $06, nEb4, $0C, nEb4, $03, nRst, nEb4, nRst, nEb4
	dc.b	nRst, nEb4, $03, nRst, $09, nF4, $03, nRst, $03, nEb4, $1E
	smpsSetvoice        $16
	smpsAlterNote       $02
	smpsModSet          $0A, $01, $06, $06
	smpsPan             panLeft, $00
	dc.b	nC3, $0C, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3
	dc.b	$06, nA3, $0C, nC3, $06, nA3, $0C, nC3, nBb3, nC3, $06, nBb3
	dc.b	$0C, nC3, $06, nA3, $0C, nC3, $06, nA3, $0C, nC3, $06, nA3
	dc.b	$0C, nC3, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3
	dc.b	$06, nA3, $0C, nC3, $06, nC3, $0C
	smpsFMAlterVol      $F8
	smpsSetvoice        $0F
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	smpsCall            BGM_AIZ2_Call02
	smpsCall            BGM_AIZ2_Call03
	smpsAlterPitch      $F4
	smpsSetvoice        $1E
	smpsAlterNote       $FD
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panRight, $00
	dc.b	nC5, $0C, nA4, $06, nBb4, $0C, nG4, nC5, $42, nAb4, $0C, nC5
	dc.b	nG5, nF5, $12, nEb5, nD5, $0C, nB4, $24, nG4, $0C, nB4, $12
	dc.b	nC5, nD5, $0C, nEb5, $30, nD5, nC5, nG4, $3C, nAb4, $0C, nC5
	dc.b	nG5, nF5, $12, nEb5, nD5, $0C, nB4, $24, nG4, $0C, nB4, $12
	dc.b	nC5, nD5, $0C, nEb5, $24, nD5, $06, nEb5, nF5, $24, nEb5, $06
	dc.b	nF5, nRst, $60, $60
	smpsAlterPitch      $0C
	smpsSetvoice        $06
	smpsAlterNote       $FD
	smpsModSet          $0F, $01, $06, $06
	smpsPan             panCenter, $00
	dc.b	nD3, $24, nD3, $06, nEb3, nF3, $12, nEb3, nD3, $0C, nEb3, $30
	dc.b	nC3, nG3, $18, nF3, nG3, nAb3
	smpsJump            BGM_AIZ2_FM5

; Unreachable
	smpsStop

; PSG1 Data
BGM_AIZ2_PSG1:
	smpsPSGvoice        fTone_05
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $00, $06
	dc.b	nRst, $0C, nG3

BGM_AIZ2_Loop1A:
	dc.b	nRst, $06, nG3, $0C
	smpsLoop            $00, $04, BGM_AIZ2_Loop1A
	dc.b	nRst, $60
	smpsPSGvoice        fTone_05
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $00, $06
	dc.b	nRst, $0C, nG3, nRst, $06, nG3, $0C, nRst, nA3, $06, nRst, $06
	dc.b	nG3, $06, nRst, $0C, nF3
	smpsPSGvoice        fTone_09
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $01, $06
	dc.b	nC4, $03, nRst, $03, nC4, $03, nRst, $03, nC5, $03, nRst, $03
	dc.b	nC4, $03, nRst, $03, nBb4, $03, nRst, $03, nC4, $03, nRst, $03
	dc.b	nBb4, $03, nRst, $03, nC5, $03, nRst, $33
	smpsPSGvoice        fTone_05
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $00, $06
	dc.b	nRst, $0C, nG3

BGM_AIZ2_Loop1B:
	dc.b	nRst, $06, nG3, $0C
	smpsLoop            $00, $04, BGM_AIZ2_Loop1B
	dc.b	nRst, $60
	smpsPSGvoice        fTone_05
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $00, $06
	dc.b	nRst, $0C, nG3, nRst, $06, nG3, $0C, nRst, nA3, $06, nRst, $06
	dc.b	nG3, $06, nRst, $0C, nF3, nRst, $60
	smpsPSGvoice        fTone_05
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $00, $06
	dc.b	nRst, $0C, nEb3, nRst, $06, nEb3, $0C, nRst, $06, nF3, $0C, nRst
	dc.b	$06, nF3, $0C, nRst, $06, nF3, $0C, nRst, nG3, nRst, $06, nG3
	dc.b	$0C, nRst, $06, nF3, $0C, nRst, $06, nF3, $0C, nRst, $06, nF3
	dc.b	$0C, nRst, nEb3, nRst, $06, nEb3, $0C, nRst, $06, nF3, $0C, nRst
	dc.b	$06, nF3, $0C, nRst, $06, nF3, $0C
	smpsPSGvoice        fTone_09
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $01, $06
	dc.b	nRst, nA4, $05, nRst, $01, nBb4, $05, nRst, $07, nBb4, $06, nBb4
	dc.b	nBb4, nBb4, $06, nRst, $06, nC5, $05, nRst, $01, nBb4, $1E
	smpsCall            BGM_AIZ2_Call04
	smpsPSGvoice        fTone_09
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $01, $06
	dc.b	nRst, $0C, nA3, $05, nRst, $01, nB3, $05, nRst, $07, nB3, $06
	dc.b	nB3, nB3, nB3, $06, nRst, $06, nC4, $05, nRst, $01, nB3, $1E
	smpsPSGvoice        fTone_05
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $00, $06
	smpsAlterPitch      $0C
	smpsCall            BGM_AIZ2_Call03
	smpsAlterPitch      $F4
	dc.b	nRst, $60
	smpsPSGvoice        fTone_09
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $01, $06
	smpsNoteFill        $03
	dc.b	nEb5, $06, nC5, nAb4, nEb4, nC4, nAb3, nEb3, nC3, nC5, nAb4, nEb4
	dc.b	nC4, nAb3, nEb3, nC3, nAb2, nD5, nBb4, nF4, nD4, nBb3, nF3, nD3
	dc.b	nBb2, nBb4, nF4, nD4, nBb3, nF3, nD3, nBb2
	smpsNoteFill        $00
	dc.b	nF2, $03, nRst, $60, nRst, nRst, $03
	smpsPSGvoice        fTone_09
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $01, $06
	smpsNoteFill        $03
	dc.b	nEb5, $06, nC5, nAb4, nEb4, nC4, nAb3, nEb3, nC3, nC5, nAb4, nEb4
	dc.b	nC4, nAb3, nEb3, nC3, nAb2, nD5, nBb4, nF4, nD4, nBb3, nF3, nD3
	dc.b	nBb2, nBb4, nF4, nD4, nBb3, nF3, nD3, nBb2
	smpsNoteFill        $00
	dc.b	nF2, $03, nRst, $60, nRst, nRst, $03
	smpsFMAlterVol      $FE
	smpsPSGvoice        fTone_09
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $01, $06
	dc.b	nEb4, $0B, nRst, $07, nEb4, $06, nRst, $48, nF4, $0B, nRst, $07
	dc.b	nF4, $06
	smpsFMAlterVol      $02
	dc.b	nRst, $48, nC4, $2F, nRst, $01, nAb3, $2F, nRst, $01, nEb4, $17
	dc.b	nRst, $01, nD4, $17, nRst, $01, nEb4, $17, nRst, $01, nF4, $17
	dc.b	nRst, $01
	smpsJump            BGM_AIZ2_PSG1

; Unreachable
	smpsStop

BGM_AIZ2_Call04:
	smpsPSGvoice        fTone_05
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $00, $06
	dc.b	nC3, $0C, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3
	dc.b	$06, nA3, $0C, nC3, $06, nA3, $0C, nC3, nBb3, nC3, $06, nBb3
	dc.b	$0C, nC3, $06, nA3, $0C, nC3, $06, nA3, $0C, nC3, $06, nA3
	dc.b	$0C, nC3, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3
	dc.b	$06, nA3, $0C, nC3, $06, nC3, $0C
	smpsReturn

; PSG2 Data
BGM_AIZ2_PSG2:
	smpsPSGvoice        fTone_05
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $00, $06
	dc.b	nC3, $0C, nBb3

BGM_AIZ2_Loop18:
	dc.b	nC3, $06, nBb3, $0C
	smpsLoop            $00, $04, BGM_AIZ2_Loop18
	dc.b	nRst, $60
	smpsPSGvoice        fTone_05
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $00, $06
	dc.b	nC3, $0C, nBb3, nC3, $06, nBb3, $0C, nC3, $06, nRst, nC4, $06
	dc.b	nC3, $06, nBb3, nRst, nC3, nA3, $0C
	smpsPSGvoice        fTone_09
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $01, $06
	smpsNoteFill        $03
	dc.b	nC4, $06, nC4, nC5, nC4, nBb4, nC4, nBb4, nC5, $03
	smpsNoteFill        $00
	dc.b	nRst, $33
	smpsPSGvoice        fTone_05
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $00, $06
	dc.b	nC3, $0C, nBb3

BGM_AIZ2_Loop19:
	dc.b	nC3, $06, nBb3, $0C
	smpsLoop            $00, $04, BGM_AIZ2_Loop19
	dc.b	nRst, $60
	smpsPSGvoice        fTone_05
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $00, $06
	dc.b	nC3, $0C, nBb3, nC3, $06, nBb3, $0C, nC3, $06, nRst, nC4, $06
	dc.b	nC3, $06, nBb3, nRst, nC3, nA3, $0C, nRst, $60
	smpsPSGvoice        fTone_05
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $00, $06
	dc.b	nC3, $0C, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3
	dc.b	$06, nA3, $0C, nC3, $06, nA3, $0C, nC3, nBb3, nC3, $06, nBb3
	dc.b	$0C, nC3, $06, nA3, $0C, nC3, $06, nA3, $0C, nC3, $06, nA3
	dc.b	$0C, nC3, nG3, nC3, $06, nG3, $0C, nC3, $06, nA3, $0C, nC3
	dc.b	$06, nA3, $0C, nC3, $06, nA3, $0C
	smpsPSGvoice        fTone_09
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $01, $06
	dc.b	nRst, nD4, $05, nRst, $01, nEb4, $05, nRst, $07, nEb4, $02, nRst
	dc.b	$04, nEb4, $02, nRst, $04, nEb4, $02, nRst, $04, nEb4, $02, nRst
	dc.b	$0A, nF4, $05, nRst, $01, nEb4, $1E
	smpsCall            BGM_AIZ2_Call04
	smpsPSGvoice        fTone_09
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $01, $06
	dc.b	nRst, $0C, nCs4, $05, nRst, $01, nD4, $05, nRst, $07, nD4, $02
	dc.b	nRst, $04, nD4, $02, nRst, $04, nD4, $02, nRst, $04, nD4, $02
	dc.b	nRst, $0A, nEb4, $05, nRst, $01, nD4, $1E
	smpsPSGvoice        fTone_05
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $00, $06
	smpsAlterPitch      $0C
	smpsCall            BGM_AIZ2_Call03
	smpsAlterPitch      $F4
	dc.b	nRst, $60
	smpsPSGvoice        fTone_09
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $01, $06
	smpsNoteFill        $03
	dc.b	nEb5, $06, nC5, nAb4, nEb4, nC4, nAb3, nEb3, nC3, nC5, nAb4, nEb4
	dc.b	nC4, nAb3, nEb3, nC3, nAb2, nD5, nBb4, nF4, nD4, nBb3, nF3, nD3
	dc.b	nBb2, nBb4, nF4, nD4, nBb3, nF3, nD3, nBb2
	smpsNoteFill        $00
	dc.b	nF2, $03, nRst, $60, nRst, nRst, $03
	smpsPSGvoice        fTone_09
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $01, $06
	smpsNoteFill        $03
	dc.b	nEb5, $06, nC5, nAb4, nEb4, nC4, nAb3, nEb3, nC3, nC5, nAb4, nEb4
	dc.b	nC4, nAb3, nEb3, nC3, nAb2, nD5, nBb4, nF4, nD4, nBb3, nF3, nD3
	dc.b	nBb2, nBb4, nF4, nD4, nBb3, nF3, nD3, nBb2
	smpsNoteFill        $00
	dc.b	nF2, $03, nRst, $60, nRst, nRst, $03
	smpsFMAlterVol      $FE
	smpsPSGvoice        fTone_09
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $01, $06
	dc.b	nC4, $0B, nRst, $07, nC4, $02, nRst, $4C, nD4, $0B, nRst, $07
	dc.b	nD4, $02
	smpsFMAlterVol      $02
	dc.b	nRst, $4C, nC4, $2F, nRst, $01, nAb3, $2F, nRst, $01, nEb4, $17
	dc.b	nRst, $01, nD4, $17, nRst, $01, nEb4, $17, nRst, $01, nF4, $17
	dc.b	nRst, $01
	smpsJump            BGM_AIZ2_PSG2

; Unreachable
	smpsStop

; PSG3 Data
BGM_AIZ2_PSG3:
	smpsPSGvoice        fTone_02
	smpsPSGform         $E7

BGM_AIZ2_Loop14:
	smpsPSGvoice        fTone_02
	dc.b	nBb6, $06, nBb6
	smpsPSGvoice        fTone_05
	dc.b	nBb6, $06, nRst, $06
	smpsLoop            $01, $1C, BGM_AIZ2_Loop14
	smpsPSGvoice        fTone_02
	dc.b	nBb6, $0C
	smpsPSGvoice        fTone_01
	dc.b	nBb6
	smpsPSGvoice        fTone_01
	dc.b	nBb6
	smpsPSGvoice        fTone_02
	dc.b	nBb6, $3C

BGM_AIZ2_Loop15:
	dc.b	nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C
	dc.b	nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, nBb6, nBb6, $0C
	dc.b	nBb6, $06, nBb6, nBb6, $0C, nBb6, nBb6, $06, nBb6, nBb6, $0C, nBb6
	dc.b	$06, nBb6
	smpsLoop            $01, $03, BGM_AIZ2_Loop15
	dc.b	nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C
	dc.b	nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, $60, $06

BGM_AIZ2_Loop16:
	dc.b	nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C
	dc.b	nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, nBb6, nBb6, $0C
	dc.b	nBb6, $06, nBb6, nBb6, $0C, nBb6, nBb6, $06, nBb6, nBb6, $0C, nBb6
	dc.b	$06, nBb6
	smpsLoop            $01, $04, BGM_AIZ2_Loop16

BGM_AIZ2_Loop17:
	dc.b	nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C, nBb6, $06
	dc.b	nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C
	smpsLoop            $01, $0A, BGM_AIZ2_Loop17
	dc.b	nBb6, $06, nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, $0C, nBb6, $06
	dc.b	nBb6, nBb6, $0C, nBb6, $06, nBb6, nBb6, $60, $0C
	smpsJump            BGM_AIZ2_Loop14

BGM_AIZ2_Voices:
; Synth Bass 2
;	Voice $00
;	$3C
;	$01, $00, $00, $00, 	$1F, $1F, $15, $1F, 	$11, $0D, $12, $05
;	$07, $04, $09, $02, 	$55, $3A, $25, $1A, 	$1A, $80, $07, $80
	smpsVcAlgorithm     $04
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $00, $00, $00, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $15, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $12, $0D, $11
	smpsVcDecayRate2    $02, $09, $04, $07
	smpsVcDecayLevel    $01, $02, $03, $05
	smpsVcReleaseRate   $0A, $05, $0A, $05
	smpsVcTotalLevel    $00, $07, $00, $1A

; Trumpet 1
;	Voice $01
;	$3D
;	$01, $01, $01, $01, 	$94, $19, $19, $19, 	$0F, $0D, $0D, $0D
;	$07, $04, $04, $04, 	$25, $1A, $1A, $1A, 	$15, $80, $80, $80
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $01, $01, $01
	smpsVcRateScale     $00, $00, $00, $02
	smpsVcAttackRate    $19, $19, $19, $14
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0D, $0D, $0D, $0F
	smpsVcDecayRate2    $04, $04, $04, $07
	smpsVcDecayLevel    $01, $01, $01, $02
	smpsVcReleaseRate   $0A, $0A, $0A, $05
	smpsVcTotalLevel    $00, $00, $00, $15

; Slap Bass 2
;	Voice $02
;	$03
;	$00, $D7, $33, $02, 	$5F, $9F, $5F, $1F, 	$13, $0F, $0A, $0A
;	$10, $0F, $02, $09, 	$35, $15, $25, $1A, 	$13, $16, $15, $80
	smpsVcAlgorithm     $03
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $03, $0D, $00
	smpsVcCoarseFreq    $02, $03, $07, $00
	smpsVcRateScale     $00, $01, $02, $01
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $0A, $0F, $13
	smpsVcDecayRate2    $09, $02, $0F, $10
	smpsVcDecayLevel    $01, $02, $01, $03
	smpsVcReleaseRate   $0A, $05, $05, $05
	smpsVcTotalLevel    $00, $15, $16, $13

; Synth Bass 1
;	Voice $03
;	$34
;	$70, $72, $31, $31, 	$1F, $1F, $1F, $1F, 	$10, $06, $06, $06
;	$01, $06, $06, $06, 	$35, $1A, $15, $1A, 	$10, $83, $18, $83
	smpsVcAlgorithm     $04
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $01, $01, $02, $00
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $06, $06, $06, $10
	smpsVcDecayRate2    $06, $06, $06, $01
	smpsVcDecayLevel    $01, $01, $01, $03
	smpsVcReleaseRate   $0A, $05, $0A, $05
	smpsVcTotalLevel    $03, $18, $03, $10

; Bell Synth 1
;	Voice $04
;	$3E
;	$77, $71, $32, $31, 	$1F, $1F, $1F, $1F, 	$0D, $06, $00, $00
;	$08, $06, $00, $00, 	$15, $0A, $0A, $0A, 	$1B, $80, $80, $80
	smpsVcAlgorithm     $06
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $01, $02, $01, $07
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $06, $0D
	smpsVcDecayRate2    $00, $00, $06, $08
	smpsVcDecayLevel    $00, $00, $00, $01
	smpsVcReleaseRate   $0A, $0A, $0A, $05
	smpsVcTotalLevel    $00, $00, $00, $1B

; Bell Synth 2
;	Voice $05
;	$34
;	$33, $41, $7E, $74, 	$5B, $9F, $5F, $1F, 	$04, $07, $07, $08
;	$00, $00, $00, $00, 	$FF, $FF, $EF, $FF, 	$23, $80, $29, $87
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

; Synth Brass 1
;	Voice $06
;	$3A
;	$01, $07, $31, $71, 	$8E, $8E, $8D, $53, 	$0E, $0E, $0E, $03
;	$00, $00, $00, $07, 	$1F, $FF, $1F, $0F, 	$18, $28, $27, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $03, $00, $00
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $0D, $0E, $0E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $0E
	smpsVcDecayRate2    $07, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $27, $28, $18

; Synth like Bassoon
;	Voice $07
;	$3C
;	$32, $32, $71, $42, 	$1F, $18, $1F, $1E, 	$07, $1F, $07, $1F
;	$00, $00, $00, $00, 	$1F, $0F, $1F, $0F, 	$1E, $80, $0C, $80
	smpsVcAlgorithm     $04
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $04, $07, $03, $03
	smpsVcCoarseFreq    $02, $01, $02, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1E, $1F, $18, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $1F, $07, $1F, $07
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $00, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $0C, $00, $1E

; Bell Horn type thing
;	Voice $08
;	$3C
;	$71, $72, $3F, $34, 	$8D, $52, $9F, $1F, 	$09, $00, $00, $0D
;	$00, $00, $00, $00, 	$23, $08, $02, $F7, 	$15, $80, $1D, $87
	smpsVcAlgorithm     $04
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $04, $0F, $02, $01
	smpsVcRateScale     $00, $02, $01, $02
	smpsVcAttackRate    $1F, $1F, $12, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0D, $00, $00, $09
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $00, $00, $02
	smpsVcReleaseRate   $07, $02, $08, $03
	smpsVcTotalLevel    $07, $1D, $00, $15

; Synth Bass 3
;	Voice $09
;	$3D
;	$01, $01, $00, $00, 	$8E, $52, $14, $4C, 	$08, $08, $0E, $03
;	$00, $00, $00, $00, 	$1F, $1F, $1F, $1F, 	$1B, $80, $80, $9B
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $00, $00, $01, $01
	smpsVcRateScale     $01, $00, $01, $02
	smpsVcAttackRate    $0C, $14, $12, $0E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $08, $08
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $01, $01, $01, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $1B, $00, $00, $1B

; Synth Trumpet
;	Voice $0A
;	$3A
;	$01, $01, $01, $02, 	$8D, $07, $07, $52, 	$09, $00, $00, $03
;	$01, $02, $02, $00, 	$52, $02, $02, $28, 	$18, $22, $18, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $02, $01, $01, $01
	smpsVcRateScale     $01, $00, $00, $02
	smpsVcAttackRate    $12, $07, $07, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $00, $00, $09
	smpsVcDecayRate2    $00, $02, $02, $01
	smpsVcDecayLevel    $02, $00, $00, $05
	smpsVcReleaseRate   $08, $02, $02, $02
	smpsVcTotalLevel    $00, $18, $22, $18

; Wood Block
;	Voice $0B
;	$3C
;	$36, $31, $76, $71, 	$94, $9F, $96, $9F, 	$12, $00, $14, $0F
;	$04, $0A, $04, $0D, 	$2F, $0F, $4F, $2F, 	$33, $80, $1A, $80
	smpsVcAlgorithm     $04
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $03, $03
	smpsVcCoarseFreq    $01, $06, $01, $06
	smpsVcRateScale     $02, $02, $02, $02
	smpsVcAttackRate    $1F, $16, $1F, $14
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0F, $14, $00, $12
	smpsVcDecayRate2    $0D, $04, $0A, $04
	smpsVcDecayLevel    $02, $04, $00, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $1A, $00, $33

; Tubular Bell
;	Voice $0C
;	$34
;	$33, $41, $7E, $74, 	$5B, $9F, $5F, $1F, 	$04, $07, $07, $08
;	$00, $00, $00, $00, 	$FF, $FF, $EF, $FF, 	$23, $90, $29, $97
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
	smpsVcTotalLevel    $17, $29, $10, $23

; Strike Bass
;	Voice $0D
;	$38
;	$63, $31, $31, $31, 	$10, $13, $1A, $1B, 	$0E, $00, $00, $00
;	$00, $00, $00, $00, 	$3F, $0F, $0F, $0F, 	$1A, $19, $1A, $80
	smpsVcAlgorithm     $00
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $06
	smpsVcCoarseFreq    $01, $01, $01, $03
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1B, $1A, $13, $10
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $00, $0E
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $00, $00, $03
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $1A, $19, $1A

; Elec Piano
;	Voice $0E
;	$3A
;	$31, $25, $73, $41, 	$5F, $1F, $1F, $9C, 	$08, $05, $04, $05
;	$03, $04, $02, $02, 	$2F, $2F, $1F, $2F, 	$29, $27, $1F, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $04, $07, $02, $03
	smpsVcCoarseFreq    $01, $03, $05, $01
	smpsVcRateScale     $02, $00, $00, $01
	smpsVcAttackRate    $1C, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $04, $05, $08
	smpsVcDecayRate2    $02, $02, $04, $03
	smpsVcDecayLevel    $02, $01, $02, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $1F, $27, $29

; Bright Piano
;	Voice $0F
;	$04
;	$71, $41, $31, $31, 	$12, $12, $12, $12, 	$00, $00, $00, $00
;	$00, $00, $00, $00, 	$0F, $0F, $0F, $0F, 	$23, $80, $23, $80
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

; Church Bell
;	Voice $10
;	$14
;	$75, $72, $35, $32, 	$9F, $9F, $9F, $9F, 	$05, $05, $00, $0A
;	$05, $05, $07, $05, 	$2F, $FF, $0F, $2F, 	$1E, $80, $14, $80
	smpsVcAlgorithm     $04
	smpsVcFeedback      $02
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $02, $05, $02, $05
	smpsVcRateScale     $02, $02, $02, $02
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $00, $05, $05
	smpsVcDecayRate2    $05, $07, $05, $05
	smpsVcDecayLevel    $02, $00, $0F, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $14, $00, $1E

; Synth Brass 2
;	Voice $11
;	$3D
;	$01, $00, $01, $02, 	$12, $1F, $1F, $14, 	$07, $02, $02, $0A
;	$05, $05, $05, $05, 	$2F, $2F, $2F, $AF, 	$1C, $80, $82, $80
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $02, $01, $00, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $14, $1F, $1F, $12
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $02, $02, $07
	smpsVcDecayRate2    $05, $05, $05, $05
	smpsVcDecayLevel    $0A, $02, $02, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $02, $00, $1C

; Bell Piano
;	Voice $12
;	$1C
;	$73, $72, $33, $32, 	$94, $99, $94, $99, 	$08, $0A, $08, $0A
;	$00, $05, $00, $05, 	$3F, $4F, $3F, $4F, 	$1E, $80, $19, $80
	smpsVcAlgorithm     $04
	smpsVcFeedback      $03
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $02, $03, $02, $03
	smpsVcRateScale     $02, $02, $02, $02
	smpsVcAttackRate    $19, $14, $19, $14
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $08, $0A, $08
	smpsVcDecayRate2    $05, $00, $05, $00
	smpsVcDecayLevel    $04, $03, $04, $03
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $19, $00, $1E

; Wet Wood Bass
;	Voice $13
;	$31
;	$33, $01, $00, $00, 	$9F, $1F, $1F, $1F, 	$0D, $0A, $0A, $0A
;	$0A, $07, $07, $07, 	$FF, $AF, $AF, $AF, 	$1E, $1E, $1E, $80
	smpsVcAlgorithm     $01
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $03
	smpsVcCoarseFreq    $00, $00, $01, $03
	smpsVcRateScale     $00, $00, $00, $02
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $0A, $0A, $0D
	smpsVcDecayRate2    $07, $07, $07, $0A
	smpsVcDecayLevel    $0A, $0A, $0A, $0F
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $1E, $1E, $1E

; Silent Bass
;	Voice $14
;	$3A
;	$70, $76, $30, $71, 	$1F, $95, $1F, $1F, 	$0E, $0F, $05, $0C
;	$07, $06, $06, $07, 	$2F, $4F, $1F, $5F, 	$21, $12, $28, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $03, $07, $07
	smpsVcCoarseFreq    $01, $00, $06, $00
	smpsVcRateScale     $00, $00, $02, $00
	smpsVcAttackRate    $1F, $1F, $15, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0C, $05, $0F, $0E
	smpsVcDecayRate2    $07, $06, $06, $07
	smpsVcDecayLevel    $05, $01, $04, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $28, $12, $21

; Picked Bass
;	Voice $15
;	$28
;	$71, $00, $30, $01, 	$1F, $1F, $1D, $1F, 	$13, $13, $06, $05
;	$03, $03, $02, $05, 	$4F, $4F, $2F, $3F, 	$0E, $14, $1E, $80
	smpsVcAlgorithm     $00
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $03, $00, $07
	smpsVcCoarseFreq    $01, $00, $00, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1D, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $06, $13, $13
	smpsVcDecayRate2    $05, $02, $03, $03
	smpsVcDecayLevel    $03, $02, $04, $04
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $1E, $14, $0E

; Xylophone
;	Voice $16
;	$3E
;	$38, $01, $7A, $34, 	$59, $D9, $5F, $9C, 	$0F, $04, $0F, $0A
;	$02, $02, $05, $05, 	$AF, $AF, $66, $66, 	$28, $80, $A3, $80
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

; Sine Flute
;	Voice $17
;	$39
;	$32, $31, $72, $71, 	$1F, $1F, $1F, $1F, 	$00, $00, $00, $00
;	$00, $00, $00, $00, 	$0F, $0F, $0F, $0F, 	$1B, $32, $28, $80
	smpsVcAlgorithm     $01
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $03, $03
	smpsVcCoarseFreq    $01, $02, $01, $02
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $00, $00
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $00, $00, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $28, $32, $1B

; Pipe Organ
;	Voice $18
;	$07
;	$34, $74, $32, $71, 	$1F, $1F, $1F, $1F, 	$0A, $0A, $05, $03
;	$00, $00, $00, $00, 	$3F, $3F, $2F, $2F, 	$8A, $8A, $80, $80
	smpsVcAlgorithm     $07
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $03, $07, $03
	smpsVcCoarseFreq    $01, $02, $04, $04
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $05, $0A, $0A
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $02, $02, $03, $03
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $00, $0A, $0A

; Synth Brass 2
;	Voice $19
;	$3A
;	$31, $37, $31, $31, 	$8D, $8D, $8E, $53, 	$0E, $0E, $0E, $03
;	$00, $00, $00, $00, 	$1F, $FF, $1F, $0F, 	$17, $28, $26, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $03
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $0E, $0D, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $0E
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $26, $28, $17

; Harpischord
;	Voice $1A
;	$3B
;	$3A, $31, $71, $74, 	$DF, $1F, $1F, $DF, 	$00, $0A, $0A, $05
;	$00, $05, $05, $03, 	$0F, $5F, $1F, $5F, 	$32, $1E, $0F, $80
	smpsVcAlgorithm     $03
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $03, $03
	smpsVcCoarseFreq    $04, $01, $01, $0A
	smpsVcRateScale     $03, $00, $00, $03
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $05, $0A, $0A, $00
	smpsVcDecayRate2    $03, $05, $05, $00
	smpsVcDecayLevel    $05, $01, $05, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $0F, $1E, $32

; Metallic Bass
;	Voice $1B
;	$05
;	$04, $01, $02, $04, 	$8D, $1F, $15, $52, 	$06, $00, $00, $04
;	$02, $08, $00, $00, 	$1F, $0F, $0F, $2F, 	$16, $90, $84, $8C
	smpsVcAlgorithm     $05
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $04, $02, $01, $04
	smpsVcRateScale     $01, $00, $00, $02
	smpsVcAttackRate    $12, $15, $1F, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $04, $00, $00, $06
	smpsVcDecayRate2    $00, $00, $08, $02
	smpsVcDecayLevel    $02, $00, $00, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $0C, $04, $10, $16

; Alternate Metallic Bass
;	Voice $1C
;	$2C
;	$71, $74, $32, $32, 	$1F, $12, $1F, $12, 	$00, $0A, $00, $0A
;	$00, $00, $00, $00, 	$0F, $1F, $0F, $1F, 	$16, $80, $17, $80
	smpsVcAlgorithm     $04
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $02, $02, $04, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $12, $1F, $12, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $00, $0A, $00
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $01, $00, $01, $00
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $17, $00, $16

; Backdropped Metallic Bass
;	Voice $1D
;	$3A
;	$01, $07, $01, $01, 	$8E, $8E, $8D, $53, 	$0E, $0E, $0E, $03
;	$00, $00, $00, $07, 	$1F, $FF, $1F, $0F, 	$18, $28, $27, $8F
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $0D, $0E, $0E
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $0E
	smpsVcDecayRate2    $07, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $0F, $27, $28, $18

; Sine like Bell
;	Voice $1E
;	$36
;	$7A, $32, $51, $11, 	$1F, $1F, $59, $1C, 	$0A, $0D, $06, $0A
;	$07, $00, $02, $02, 	$AF, $5F, $5F, $5F, 	$1E, $8B, $81, $80
	smpsVcAlgorithm     $06
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $01, $05, $03, $07
	smpsVcCoarseFreq    $01, $01, $02, $0A
	smpsVcRateScale     $00, $01, $00, $00
	smpsVcAttackRate    $1C, $19, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $06, $0D, $0A
	smpsVcDecayRate2    $02, $02, $00, $07
	smpsVcDecayLevel    $05, $05, $05, $0A
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $01, $0B, $1E

; Synth like Metallic with Small Bell
;	Voice $1F
;	$3C
;	$71, $72, $3F, $34, 	$8D, $52, $9F, $1F, 	$09, $00, $00, $0D
;	$00, $00, $00, $00, 	$23, $08, $02, $F7, 	$15, $85, $1D, $8A
	smpsVcAlgorithm     $04
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $04, $0F, $02, $01
	smpsVcRateScale     $00, $02, $01, $02
	smpsVcAttackRate    $1F, $1F, $12, $0D
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0D, $00, $00, $09
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $00, $00, $02
	smpsVcReleaseRate   $07, $02, $08, $03
	smpsVcTotalLevel    $0A, $1D, $05, $15

; Nice Synth like lead
;	Voice $20
;	$3E
;	$77, $71, $32, $31, 	$1F, $1F, $1F, $1F, 	$0D, $06, $00, $00
;	$08, $06, $00, $00, 	$15, $0A, $0A, $0A, 	$1B, $8F, $8F, $8F
	smpsVcAlgorithm     $06
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $07, $07
	smpsVcCoarseFreq    $01, $02, $01, $07
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $00, $00, $06, $0D
	smpsVcDecayRate2    $00, $00, $06, $08
	smpsVcDecayLevel    $00, $00, $00, $01
	smpsVcReleaseRate   $0A, $0A, $0A, $05
	smpsVcTotalLevel    $0F, $0F, $0F, $1B

; Rock Organ
;	Voice $21
;	$07
;	$34, $74, $32, $71, 	$1F, $1F, $1F, $1F, 	$0A, $0A, $05, $03
;	$00, $00, $00, $00, 	$3F, $3F, $2F, $2F, 	$8A, $8A, $8A, $8A
	smpsVcAlgorithm     $07
	smpsVcFeedback      $00
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $03, $07, $03
	smpsVcCoarseFreq    $01, $02, $04, $04
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $05, $0A, $0A
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $02, $02, $03, $03
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $0A, $0A, $0A, $0A

; Strike like Slap Bass
;	Voice $22
;	$20
;	$36, $35, $30, $31, 	$DF, $DF, $9F, $9F, 	$07, $06, $09, $06
;	$07, $06, $06, $08, 	$20, $10, $10, $F8, 	$19, $37, $13, $80
	smpsVcAlgorithm     $00
	smpsVcFeedback      $04
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $03, $03, $03
	smpsVcCoarseFreq    $01, $00, $05, $06
	smpsVcRateScale     $02, $02, $03, $03
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $06, $09, $06, $07
	smpsVcDecayRate2    $08, $06, $06, $07
	smpsVcDecayLevel    $0F, $01, $01, $02
	smpsVcReleaseRate   $08, $00, $00, $00
	smpsVcTotalLevel    $00, $13, $37, $19
