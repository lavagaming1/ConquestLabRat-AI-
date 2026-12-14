BGM_LRZ2_Header:
	smpsHeaderStartSong	3
	smpsHeaderVoice		BGM_LRZ2_Voices
	smpsHeaderChan		$06, $03
	smpsHeaderTempo		$01, $33

	smpsHeaderDAC		BGM_LRZ2_DAC
	smpsHeaderFM		BGM_LRZ2_FM1,	$0C, $15
	smpsHeaderFM		BGM_LRZ2_FM2,	$00, $11
	smpsHeaderFM		BGM_LRZ2_FM3,	$0C, $18
	smpsHeaderFM		BGM_LRZ2_FM4,	$0C, $15
	smpsHeaderFM		BGM_LRZ2_FM5,	$0C, $1A
	smpsHeaderPSG		BGM_LRZ2_PSG1,	$F4, $04, $00, fTone_09
	smpsHeaderPSG		BGM_LRZ2_PSG2,	$F4, $03, $00, fTone_09
	smpsHeaderPSG		BGM_LRZ2_PSG3,	$00, $02, $00, fTone_09

; DAC Data
BGM_LRZ2_DAC:
	dc.b	nRst, $18, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $18, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $18, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18

BGM_LRZ2_Jump00:
	dc.b	dKick, $18, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $0C, dKick, $0C, dKick, $18, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $0C, dKick, $0C, dKick, $18, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, dSnare, $0C, dKick, $18, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $0C, dKick, $0C, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $18, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $18, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $18, nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06, dSnare, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06, dKick, $12, nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06
	dc.b	nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $0C
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $06
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06, dKick, $0C, dKick, $06, nRst, $0C, dSnare, $0C, dKick, $12
	dc.b	dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06, dSnare, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06, dKick, $12, nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06
	dc.b	nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, dSnare, $0C, dKick, $12, dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06, dKick, $0C, dKick, $06, nRst, $0C, dSnare, $0C, dKick, $12
	dc.b	dKick, $06, nRst, $0C
	smpsPan             panRight, $00
	dc.b	dHiTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $06
	smpsPan             panCenter, $00
	dc.b	dLowTom, $06
	smpsPan             panLeft, $00
	dc.b	dFloorTom, $0C
	smpsPan             panCenter, $00
	dc.b	nRst, $0C, dSnare, $06, nRst, $06
	smpsJump            BGM_LRZ2_Jump00

; Unreachable
	smpsStop

; FM1 Data
BGM_LRZ2_FM1:
	smpsPan             panRight, $00
	smpsSetvoice        $04
	smpsAlterNote       $05
	smpsModSet          $0A, $01, $06, $06

BGM_LRZ2_Jump03:
	dc.b	nA4, $18, smpsNoAttack, $18, smpsNoAttack, $18, nF4, $18, smpsNoAttack, $18, smpsNoAttack, $18
	dc.b	nG4, $18, smpsNoAttack, $18, smpsNoAttack, $18, nE4, $18, smpsNoAttack, $18, smpsNoAttack, $18

BGM_LRZ2_Jump05:
	dc.b	nA4, $18, smpsNoAttack, $18, smpsNoAttack, $18, smpsNoAttack, $18, smpsNoAttack, $18, smpsNoAttack, $18
	dc.b	smpsNoAttack, $18, smpsNoAttack, $18, nRst, $18, nRst, $18, nRst, $18, nRst, $18
	dc.b	nRst, $18, nRst, $18, nRst, $18, nA4, $18, nG4, $18, smpsNoAttack, $18
	dc.b	smpsNoAttack, $0C, nC5, $0C, smpsNoAttack, $0C, nB4, $0C, nG4, $18, smpsNoAttack, $18
	dc.b	nRst, $18, nRst, $18, nG4, $18, smpsNoAttack, $18, smpsNoAttack, $0C, nC5, $0C
	dc.b	smpsNoAttack, $0C, nB4, $0C, nG4, $18, smpsNoAttack, $18, smpsNoAttack, $18, nRst, $18
	dc.b	nG4, $18, smpsNoAttack, $18, smpsNoAttack, $0C, nB4, $0C, smpsNoAttack, $0C, nC5, $0C
	dc.b	nD5, $18, smpsNoAttack, $18, smpsNoAttack, $18, smpsNoAttack, $18, nG4, $18, smpsNoAttack, $18
	dc.b	smpsNoAttack, $0C, nC5, $0C, smpsNoAttack, $0C, nB4, $0C, nG4, $18, smpsNoAttack, $18
	dc.b	nRst, $18, nRst, $18, nRst, $18, nRst, $18, nRst, $18, nRst, $18
	dc.b	nRst, $18, nRst, $18, nRst, $18, nRst, $18, nE5, $18, smpsNoAttack, $0C
	dc.b	nA4, $0C, smpsNoAttack, $18, nC5, $18, nB4, $18, smpsNoAttack, $18, smpsNoAttack, $18
	dc.b	smpsNoAttack, $0C, nG4, $0C, nA4, $18, smpsNoAttack, $18, smpsNoAttack, $0C, nRst, $0C
	dc.b	nRst, $18, nRst, $18, nRst, $18, nRst, $18, nRst, $18, nE5, $18
	dc.b	smpsNoAttack, $0C, nA4, $0C, smpsNoAttack, $18, nC5, $18, nB4, $18, smpsNoAttack, $18
	dc.b	smpsNoAttack, $18, smpsNoAttack, $18
	smpsJump            BGM_LRZ2_Jump05

; Unreachable
	smpsStop

; FM2 Data
BGM_LRZ2_FM2:
	smpsSetvoice        $03
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	dc.b	nF2, $48, nCs2, nEb2, nC2

BGM_LRZ2_Jump04:
	smpsSetvoice        $0B
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $06, $06
	smpsFMAlterVol      $08
	dc.b	nG2, $06, nA2, nC3, nA2, nD3, nA2, nE3, nA2, nG3, nD3, nA3
	dc.b	nC4, nG3, nD3, nE3, nG3, nG2, nA2, nC3, nA2, nD3, nA2, nE3
	dc.b	nA2, nG3, nD3, nA3, nE3, nG3, nE3, nD3, nE3, nG2, nA2, nC3
	dc.b	nA2, nD3, nA2, nE3, nA2, nG3, nD3, nA3, nC4, nG3, nD3, nE3
	dc.b	nG3, nG2, nA2, nC3, nA2, nD3, nA2, nE3, nA2, nG3, nD3, nA3
	dc.b	nE3
	smpsSetvoice        $03
	smpsAlterNote       $00
	smpsModSet          $03, $01, $02, $05
	smpsFMAlterVol      $F8
	dc.b	nE2, $18, nA2, $0A, nRst, $02, nA2, nRst, $04, nA2, $48, nRst
	dc.b	$06, nA2, $0A, nRst, $02, nA2, nRst, $04, nA3, $48, nRst, $06
	dc.b	nA2, $0A, nRst, $02, nA2, nRst, $04, nA2, $48, nRst, $06, nA2
	dc.b	$0A, nRst, $02, nA2, nRst, $04, nA3, $48, nRst, $06, nF2, $0A
	dc.b	nRst, $02, nF2, nRst, $04, nF2, $48, nRst, $06, nF2, $0A, nRst
	dc.b	$02, nF2, nRst, $04, nF3, $48, nRst, $06, nF2, $0A, nRst, $02
	dc.b	nF2, nRst, $04, nF2, $48, nRst, $06, nF2, $0A, nRst, $02, nF2
	dc.b	nRst, $04, nF3, $30
	smpsSetvoice        $14
	smpsAlterNote       $00
	smpsModSet          $02, $01, $01, $02
	smpsFMAlterVol      $FC
	dc.b	nF3, $0C, nC3, nG2, $06, nA2, $0A, nRst, $02, nA2, nRst, $04
	dc.b	nA2, $30, nG2, $0C, nG2, $02, nRst, $04, nAb2, $0C, nA2, $0A
	dc.b	nRst, $02, nA2, nRst, $04, nA3, $3A, nRst, $02, nG3, nRst, $04
	dc.b	nE3, $0C, nA2, $0A, nRst, $02, nA2, nRst, $04, nA2, $2E, nRst
	dc.b	$02, nG2, $0C, nG2, $02, nRst, $04, nAb2, $0C, nA2, $0A, nRst
	dc.b	$02, nA2, nRst, $04, nA3, $3A, nRst, $02, nG3, nRst, $04, nE3
	dc.b	$0C, nA2, $0A, nRst, $02, nA2, nRst, $04, nA2, $2E, nRst, $02
	dc.b	nG2, $0C, nG2, $02, nRst, $04, nAb2, $0C, nA2, $0A, nRst, $02
	dc.b	nA2, nRst, $04, nA3, $2E, nRst, $02, nA3, $0C, nE3, $0C, nG2
	dc.b	$06, nA2, $0A, nRst, $02, nA2, nRst, $04, nA2, $2E, nRst, $02
	dc.b	nG2, $0C, nG2, $02, nRst, $04, nAb2, $0C, nA2, $0A, nRst, $02
	dc.b	nA2, nRst, $04, nA3, $3A, nRst, $02, nG3, nRst, $04, nE3, $0C
	smpsFMAlterVol      $04
	smpsJump            BGM_LRZ2_Jump04

; Unreachable
	smpsStop

; FM3 Data
BGM_LRZ2_FM3:
	dc.b	nRst, $07
	smpsPan             panLeft, $00
	smpsSetvoice        $1F
	smpsAlterNote       $01
	smpsModSet          $0F, $01, $06, $06
	smpsJump            BGM_LRZ2_Jump03

; Unreachable
	smpsStop

; FM4 Data
BGM_LRZ2_FM4:
	smpsAlterNote       $01
	smpsSetvoice        $0B
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $06, $06
	dc.b	nF4, $06, nG4, $06, nF4, $06, nG4, $06, nF4, $06, nG4, $06
	dc.b	nF4, $06, nG4, $06, nF4, $06, nG4, $06, nF4, $06, nG4, $06
	dc.b	nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06
	dc.b	nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06
	dc.b	nEb4, $06, nF4, $06, nEb4, $06, nF4, $06, nEb4, $06, nF4, $06
	dc.b	nEb4, $06, nF4, $06, nEb4, $06, nF4, $06, nEb4, $06, nF4, $06
	dc.b	nC4, $06, nD4, $06, nC4, $06, nD4, $06, nC4, $06, nD4, $06
	dc.b	nC4, $06, nD4, $06, nC4, $06, nD4, $06, nC4, $06, nD4, $06

BGM_LRZ2_Jump02:
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nC4, $06
	dc.b	nG3, $06, nD3, $06, nE3, $06, nG3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nE3, $06, nG3, $06, nE3, $06
	dc.b	nD3, $06, nE3, $06, nG2, $06, nA2, $06, nC3, $06, nA2, $06
	dc.b	nD3, $06, nA2, $06, nE3, $06, nA2, $06, nG3, $06, nD3, $06
	dc.b	nA3, $06, nC4, $06, nG3, $06, nD3, $06, nE3, $06, nG3, $06
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nE3, $06
	dc.b	nG3, $06, nE3, $06, nD3, $06, nE3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nC4, $06, nG3, $06, nD3, $06
	dc.b	nE3, $06, nG3, $06, nG2, $06, nA2, $06, nC3, $06, nA2, $06
	dc.b	nD3, $06, nA2, $06, nE3, $06, nA2, $06, nG3, $06, nD3, $06
	dc.b	nA3, $06, nE3, $06, nG3, $06, nE3, $06, nD3, $06, nE3, $06
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nC4, $06
	dc.b	nG3, $06, nD3, $06, nE3, $06, nG3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nE3, $06, nG3, $06, nE3, $06
	dc.b	nD3, $06, nE3, $06, nG2, $06, nA2, $06, nC3, $06, nA2, $06
	dc.b	nD3, $06, nA2, $06, nE3, $06, nA2, $06, nG3, $06, nD3, $06
	dc.b	nA3, $06, nC4, $06, nG3, $06, nD3, $06, nE3, $06, nG3, $06
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nE3, $06
	dc.b	nG3, $06, nE3, $06, nD3, $06, nE3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nC4, $06, nG3, $06, nD3, $06
	dc.b	nE3, $06, nG3, $06, nG2, $06, nA2, $06, nC3, $06, nA2, $06
	dc.b	nD3, $06, nA2, $06, nE3, $06, nA2, $06, nG3, $06, nD3, $06
	dc.b	nA3, $06, nE3, $06, nG3, $06, nE3, $06, nD3, $06, nE3, $06
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nC4, $06
	dc.b	nG3, $06, nD3, $06, nE3, $06, nG3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nE3, $06, nG3, $06, nE3, $06
	dc.b	nD3, $06, nE3, $06, nG2, $06, nA2, $06, nC3, $06, nA2, $06
	dc.b	nD3, $06, nA2, $06, nE3, $06, nA2, $06, nG3, $06, nD3, $06
	dc.b	nA3, $06, nC4, $06, nG3, $06, nD3, $06, nE3, $06, nG3, $06
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nE3, $06
	dc.b	nG3, $06, nE3, $06, nD3, $06, nE3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nC4, $06, nG3, $06, nD3, $06
	dc.b	nE3, $06, nG3, $06, nG2, $06, nA2, $06, nC3, $06, nA2, $06
	dc.b	nD3, $06, nA2, $06, nE3, $06, nA2, $06, nG3, $06, nD3, $06
	dc.b	nA3, $06, nE3, $06, nG3, $06, nE3, $06, nD3, $06, nE3, $06
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nC4, $06
	dc.b	nG3, $06, nD3, $06, nE3, $06, nG3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nE3, $06, nG3, $06, nE3, $06
	dc.b	nD3, $06, nE3, $06
	smpsJump            BGM_LRZ2_Jump02

; Unreachable
	smpsStop

; FM5 Data
BGM_LRZ2_FM5:
	smpsPan             panRight, $00
	smpsAlterNote       $FF
	smpsSetvoice        $08
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $06, $06
	dc.b	nC3, $06, nF3, $06, nA3, $06, nC4, $06, nF4, $06, nA4, $06
	dc.b	nC5, $06, nA4, $06, nF4, $06, nC4, $06, nA3, $06, nF3, $06
	dc.b	nAb2, $06, nCs3, $06, nF3, $06, nAb3, $06, nCs4, $06, nF4, $06
	dc.b	nAb4, $06, nF4, $06, nCs4, $06, nAb3, $06, nF3, $06, nCs3, $06
	dc.b	nBb2, $06, nEb3, $06, nG3, $06, nBb3, $06, nEb4, $06, nG4, $06
	dc.b	nBb4, $06, nG4, $06, nEb4, $06, nBb3, $06, nG3, $06, nEb3, $06
	dc.b	nG2, $06, nC3, $06, nE3, $06, nG3, $06, nC4, $06, nE4, $06
	dc.b	nG4, $06, nE4, $06, nC4, $06, nG3, $06, nE3, $06, nC3, $06

BGM_LRZ2_Jump01:
	smpsSetvoice        $0B
	smpsAlterNote       $00
	smpsModSet          $0F, $01, $06, $06
	dc.b	nA4, $06, nA5, $06, nRst, $06, nA4, $06, nRst, $06, nA4, $06
	dc.b	nA5, $06, nA4, $06, nRst, $06, nE5, $06, nA4, $06, nD5, $06
	dc.b	nA4, $06, nG4, $06, nE5, $06, nG5, $06, nA4, $06, nA5, $06
	dc.b	nRst, $06, nA4, $06, nRst, $06, nA4, $06, nA5, $06, nA4, $06
	dc.b	nRst, $06, nE5, $06, nA4, $06, nD5, $06, nA4, $06, nG4, $06
	dc.b	nE5, $06, nG5, $06
	smpsSetvoice        $08
	smpsAlterNote       $FF
	smpsModSet          $0F, $01, $06, $06
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nG4, $04, nRst, $02, nF4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nD4, $04, nRst, $02
	dc.b	nG4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nG4, $04, nRst, $02, nF4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nD4, $04, nRst, $02, nG4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nG4, $04, nRst, $02
	dc.b	nF4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nD4, $04, nRst, $02, nG4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nG4, $04, nRst, $02, nF4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nD4, $04, nRst, $02
	dc.b	nG4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nG4, $04, nRst, $02, nF4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nD4, $04, nRst, $02, nG4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nG4, $04, nRst, $02
	dc.b	nA4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nD4, $04, nRst, $02, nG4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nG4, $04, nRst, $02, nA4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nD4, $04, nRst, $02
	dc.b	nG4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nG4, $04, nRst, $02, nA4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nD4, $04, nRst, $02, nG4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nG4, $04, nRst, $02
	dc.b	nA4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nD4, $04, nRst, $02, nG4, $04, nRst, $08, nE4, $04, nRst, $08
	smpsJump            BGM_LRZ2_Jump01

; Unreachable
	smpsStop

; PSG1 Data
BGM_LRZ2_PSG1:
	smpsPSGvoice        fTone_09
	dc.b	nC3, $06, nF3, $06, nA3, $06, nC4, $06, nF4, $06, nA4, $06
	dc.b	nC5, $06, nA4, $06, nF4, $06, nC4, $06, nA3, $06, nF3, $06
	dc.b	nAb2, $06, nCs3, $06, nF3, $06, nAb3, $06, nCs4, $06, nF4, $06
	dc.b	nAb4, $06, nF4, $06, nCs4, $06, nAb3, $06, nF3, $06, nCs3, $06
	dc.b	nBb2, $06, nEb3, $06, nG3, $06, nBb3, $06, nEb4, $06, nG4, $06
	dc.b	nBb4, $06, nG4, $06, nEb4, $06, nBb3, $06, nG3, $06, nEb3, $06
	dc.b	nG2, $06, nC3, $06, nE3, $06, nG3, $06, nC4, $06, nE4, $06
	dc.b	nG4, $06, nE4, $06, nC4, $06, nG3, $06, nE3, $06, nC3, $06

BGM_LRZ2_Jump08:
	dc.b	nA4, $06, nA5, $06, nRst, $06, nA4, $06, nRst, $06, nA4, $06
	dc.b	nA5, $06, nA4, $06, nRst, $06, nE5, $06, nA4, $06, nD5, $06
	dc.b	nA4, $06, nG4, $06, nE5, $06, nG5, $06, nA4, $06, nA5, $06
	dc.b	nRst, $06, nA4, $06, nRst, $06, nA4, $06, nA5, $06, nA4, $06
	dc.b	nRst, $06, nE5, $06, nA4, $06, nD5, $06, nA4, $06, nG4, $06
	dc.b	nE5, $06, nG5, $06, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nG4, $04, nRst, $02
	dc.b	nF4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nD4, $04, nRst, $02, nG4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nG4, $04, nRst, $02, nF4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nD4, $04, nRst, $02
	dc.b	nG4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nG4, $04, nRst, $02, nF4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nD4, $04, nRst, $02, nG4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nG4, $04, nRst, $02
	dc.b	nF4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nD4, $04, nRst, $02, nG4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nG4, $04, nRst, $02, nF4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nD4, $04, nRst, $02
	dc.b	nG4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nG4, $04, nRst, $02, nA4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nD4, $04, nRst, $02, nG4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nG4, $04, nRst, $02
	dc.b	nA4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nD4, $04, nRst, $02, nG4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nG4, $04, nRst, $02, nA4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08, nA4, $04, nRst, $08, nC5, $04, nRst, $02
	dc.b	nA4, $04, nRst, $02, nRst, $06, nB4, $04, nRst, $08, nG4, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $08, nD4, $04, nRst, $02
	dc.b	nG4, $04, nRst, $08, nE4, $04, nRst, $08, nA4, $04, nRst, $08
	dc.b	nC5, $04, nRst, $02, nA4, $04, nRst, $02, nRst, $06, nB4, $04
	dc.b	nRst, $08, nG4, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $08
	dc.b	nG4, $04, nRst, $02, nA4, $04, nRst, $08, nE4, $04, nRst, $08
	dc.b	nA4, $04, nRst, $08, nC5, $04, nRst, $02, nA4, $04, nRst, $02
	dc.b	nRst, $06, nB4, $04, nRst, $08, nG4, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $08, nD4, $04, nRst, $02, nG4, $04, nRst, $08
	dc.b	nE4, $04, nRst, $08
	smpsJump            BGM_LRZ2_Jump08

; Unreachable
	smpsStop

; PSG2 Data
BGM_LRZ2_PSG2:
	smpsPSGvoice        fTone_08
	dc.b	nF4, $06, nG4, $06, nF4, $06, nG4, $06, nF4, $06, nG4, $06
	dc.b	nF4, $06, nG4, $06, nF4, $06, nG4, $06, nF4, $06, nG4, $06
	dc.b	nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06
	dc.b	nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06, nCs4, $06, nEb4, $06
	dc.b	nEb4, $06, nF4, $06, nEb4, $06, nF4, $06, nEb4, $06, nF4, $06
	dc.b	nEb4, $06, nF4, $06, nEb4, $06, nF4, $06, nEb4, $06, nF4, $06
	dc.b	nC4, $06, nD4, $06, nC4, $06, nD4, $06, nC4, $06, nD4, $06
	dc.b	nC4, $06, nD4, $06, nC4, $06, nD4, $06, nC4, $06, nD4, $06

BGM_LRZ2_Jump07:
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nC4, $06
	dc.b	nG3, $06, nD3, $06, nE3, $06, nG3, $06, nG2, $06, nA2, $06
	dc.b	nC3, $06, nA2, $06, nD3, $06, nA2, $06, nE3, $06, nA2, $06
	dc.b	nG3, $06, nD3, $06, nA3, $06, nE3, $06, nG3, $06, nE3, $06
	dc.b	nD3, $06, nE3, $06, nG2, $06, nA2, $06, nC3, $06, nA2, $06
	dc.b	nD3, $06, nA2, $06, nE3, $06, nA2, $06, nG3, $06, nD3, $06
	dc.b	nA3, $06, nC4, $06, nG3, $06, nD3, $06, nE3, $06, nG3, $06
	dc.b	nG2, $06, nA2, $06, nC3, $06, nA2, $06, nD3, $06, nA2, $06
	dc.b	nE3, $06, nA2, $06, nG3, $06, nD3, $06, nA3, $06, nE3, $06
	dc.b	nG3, $06, nE3, $06, nD3, $06, nE3, $06, nA3, $06, nRst, $06
	dc.b	nA3, $06, nA4, $06, nRst, $18, nA3, $06, nA3, $06, nRst, $06
	dc.b	nA3, $06, nRst, $18, nA3, $06, nRst, $06, nA3, $06, nA4, $06
	dc.b	nRst, $18, nA3, $06, nA3, $06, nRst, $06, nA3, $06, nRst, $18
	dc.b	nA3, $06, nRst, $06, nA3, $06, nA4, $06, nRst, $18, nA3, $06
	dc.b	nA3, $06, nRst, $06, nA3, $06, nRst, $18, nA3, $06, nRst, $06
	dc.b	nA3, $06, nA4, $06, nRst, $18, nA3, $06, nA3, $06, nRst, $06
	dc.b	nA3, $06, nRst, $18, nA3, $06, nRst, $06, nA3, $06, nA4, $06
	dc.b	nRst, $18, nA3, $06, nA3, $06, nRst, $06, nA3, $06, nRst, $18
	dc.b	nA3, $06, nRst, $06, nA3, $06, nA4, $06, nRst, $18, nA3, $06
	dc.b	nA3, $06, nRst, $06, nA3, $06, nRst, $18, nA3, $06, nRst, $06
	dc.b	nA3, $06, nA4, $06, nRst, $18, nA3, $06, nA3, $06, nRst, $06
	dc.b	nA3, $06, nRst, $18, nA3, $06, nRst, $06, nA3, $06, nA4, $06
	dc.b	nRst, $18, nA3, $06, nA3, $06, nRst, $06, nA3, $06, nRst, $18
	dc.b	nRst, $06, nA4, $04, nRst, $02, nA5, $04, nRst, $02, nA5, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $02, nA5, $04, nRst, $02
	dc.b	nA5, $04, nRst, $02, nRst, $18, nRst, $18, nRst, $06, nA4, $04
	dc.b	nRst, $02, nA5, $04, nRst, $02, nA5, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $02, nA5, $04, nRst, $02, nA5, $04, nRst, $02
	dc.b	nRst, $18, nRst, $18, nRst, $06, nA4, $04, nRst, $02, nA5, $04
	dc.b	nRst, $02, nA5, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $02
	dc.b	nA5, $04, nRst, $02, nA5, $04, nRst, $02, nRst, $18, nRst, $18
	dc.b	nRst, $06, nA4, $04, nRst, $02, nA5, $04, nRst, $02, nA5, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $02, nA5, $04, nRst, $02
	dc.b	nA5, $04, nRst, $02, nRst, $18, nRst, $18, nRst, $06, nA4, $04
	dc.b	nRst, $02, nA5, $04, nRst, $02, nA5, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $02, nA5, $04, nRst, $02, nA5, $04, nRst, $02
	dc.b	nRst, $18, nRst, $18, nRst, $06, nA4, $04, nRst, $02, nA5, $04
	dc.b	nRst, $02, nA5, $04, nRst, $02, nRst, $06, nA4, $04, nRst, $02
	dc.b	nA5, $04, nRst, $02, nA5, $04, nRst, $02, nRst, $18, nRst, $18
	dc.b	nRst, $06, nA4, $04, nRst, $02, nA5, $04, nRst, $02, nA5, $04
	dc.b	nRst, $02, nRst, $06, nA4, $04, nRst, $02, nA5, $04, nRst, $02
	dc.b	nA5, $04, nRst, $02, nRst, $18, nRst, $18, nRst, $06, nA4, $04
	dc.b	nRst, $02, nA5, $04, nRst, $02, nA5, $04, nRst, $02, nRst, $06
	dc.b	nA4, $04, nRst, $02, nA5, $04, nRst, $02, nA5, $04, nRst, $02
	dc.b	nRst, $18, nRst, $18
	smpsJump            BGM_LRZ2_Jump07

; Unreachable
	smpsStop

; PSG3 Data
BGM_LRZ2_PSG3:
	smpsPSGvoice        fTone_02
	smpsPSGform         $E7
	dc.b	nRst, $54
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $60, nBb6, $60, nBb6, $0C

BGM_LRZ2_Jump06:
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $04, nBb6, $04, nBb6, $04
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $54
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $0C, nBb6, $0C, nBb6, $48, nBb6, $04, nBb6, $04, nBb6, $04
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $48, nBb6, $60, $60, nBb6, $0C
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $0C, nBb6, $0C, nBb6, $3C
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $60, nBb6, $60, nBb6, $60, nBb6, $0C
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $0C, nBb6, $0C, nBb6, $3C
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $60, nBb6, $60, nBb6, $0C
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $04, nBb6, $04, nBb6, $04
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $0C, nBb6, $3C, nBb6, $0C
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $0C, nBb6, $0C, nBb6, $3C
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $60, nBb6, $18
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $06, nBb6, $42
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $24, nBb6, $3C, nBb6, $0C
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $0C, nBb6, $0C, nBb6, $3C
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $60, nBb6, $18
	smpsPSGvoice        fTone_01
	dc.b	nBb6, $06, nBb6, $42
	smpsPSGvoice        fTone_08
	dc.b	nBb6, $0C
	smpsJump            BGM_LRZ2_Jump06

BGM_LRZ2_Voices:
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
