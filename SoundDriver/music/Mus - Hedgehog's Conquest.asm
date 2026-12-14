BGM_BadEnd_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     BGM_BadEnd_Voices
	smpsHeaderChan      $06, $03
	smpsHeaderTempo     $01, $00

	smpsHeaderDAC       BGM_BadEnd_DAC
	smpsHeaderFM        BGM_BadEnd_FM1,	$00, $00
	smpsHeaderFM        BGM_BadEnd_FM2,	$00, $00
	smpsHeaderFM        BGM_BadEnd_FM3,	$00, $00
	smpsHeaderFM        BGM_BadEnd_FM4,	$00, $00
	smpsHeaderFM        BGM_BadEnd_FM5,	$00, $00
	smpsHeaderPSG       BGM_BadEnd_PSG1,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_BadEnd_PSG2,	$00, $00, $00, $00
	smpsHeaderPSG       BGM_BadEnd_PSG3,	$00, $00, $00, $00

; FM1 Data
BGM_BadEnd_FM1:
	smpsSetvoice        $00
	smpsAlterVol        $08
	smpsPan             panCenter, $00
	dc.b	nFs2, $05, nAs2, $06
	smpsAlterNote       $F6
	dc.b	nFs3, $05
	smpsAlterNote       $F0
	dc.b	nFs3, $06, nRst, nFs3, $10
	smpsAlterNote       $37
	dc.b	nFs2, $06
	smpsAlterNote       $44
	dc.b	nAs2
	smpsAlterNote       $9C
	dc.b	nFs3, $05
	smpsAlterNote       $9D
	dc.b	nFs3, $06, nRst, nFs3, $6A
	smpsAlterNote       $F0
	dc.b	nFs3, $03, nRst, $09, nFs3, $0B, nFs3, $03, nRst, $08, nFs3, $0B
	dc.b	nFs3, $03, nRst, $09, nFs3, $0B, nFs3, $03, nRst, $08, nFs3, $0B

BGM_BadEnd_Jump05:
	smpsAlterNote       $CD
	dc.b	nFs3, $03, nRst, $09, nFs3, $0B, nFs3, $03, nRst, $08, nFs3, $0B
	dc.b	nFs3, $03, nRst, $09, nFs3, $0B, nFs3, $03, nRst, $08, nFs3, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $06, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $06, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $06, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $06, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $06, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0C, nRst, $0B, nFs2, nRst, $17, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $17
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $03, nFs2, $08, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, $0C, nRst, $0B, nAs1, nRst, $17, nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, nRst, $0C, nFs2, $0B, nRst, $16, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1, nRst, $0C, nAs1, $0B, nRst, $16, nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $30
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $44
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $11
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $10
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $10
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $10
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $44
	dc.b	nAs1
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, nRst, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $10
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $09, nRst, $02, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $44
	dc.b	nAs1, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $00
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $44
	dc.b	nAs1, $10
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $00
	dc.b	nFs3, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $44
	dc.b	nAs1, $08, nRst, $03, nAs1, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $05, smpsNoAttack
	smpsAlterNote       $24
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $C4
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $A4
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs3
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $44
	dc.b	nAs1, $0B, nAs1
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $03, nRst
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nAs3, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nAs1, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $F0
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $10
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $70
	dc.b	nFs3, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $08, nRst, $03, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $23
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $9C
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0B
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $03, nRst, $08
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $06
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $03
	smpsSetvoice        $00
	smpsAlterVol        $01
	dc.b	nFs2, $0C
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $02, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $16
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst, $09
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $10
	smpsSetvoice        $04
	smpsAlterVol        $FF
	smpsAlterNote       $9C
	dc.b	nFs4, $03, nRst
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $08, nRst, $03, nFs2, $09, nRst, $03
	smpsSetvoice        $04
	smpsAlterVol        $FF
	dc.b	nFs4, $05, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $A0
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs4, $02
	smpsSetvoice        $00
	smpsAlterVol        $01
	smpsAlterNote       $00
	dc.b	nFs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $22, nFs3, $2D, nFs2, $03, nRst, $08, nFs2, nRst, $03, nFs2
	dc.b	$17, nFs3, $38
	smpsAlterNote       $00
	dc.b	nFs2, $22, nFs3, $2D
	smpsAlterNote       $44
	dc.b	nAs2, $03, nRst, $08, nAs1, nRst, $03, nAs1, $17, nAs2, $16
	smpsAlterNote       $9C
	dc.b	nFs3, $0B
	smpsAlterNote       $C5
	dc.b	nFs3, $17
	smpsAlterNote       $F0
	dc.b	nFs3, $03, nRst, $08, nFs3, $0B, nFs3, $03, nRst, $09, nFs3, $0B
	dc.b	nFs3, $03, nRst, $08, nFs3, $0B, nFs3, $03, nRst, $09, nFs3, $0B
	smpsPan             panCenter, $00
	smpsJump            BGM_BadEnd_Jump05

; FM2 Data
BGM_BadEnd_FM2:
	smpsSetvoice        $01
	smpsAlterVol        $16
	smpsPan             panCenter, $00
	dc.b	nFs4, $05, nAs4, $06
	smpsAlterNote       $F6
	dc.b	nFs5, $05
	smpsAlterNote       $F0
	dc.b	nFs5, $06, nRst, nFs5, $10
	smpsAlterNote       $37
	dc.b	nFs4, $06
	smpsAlterNote       $44
	dc.b	nAs4
	smpsAlterNote       $9C
	dc.b	nFs5, $05
	smpsAlterNote       $9D
	dc.b	nFs5, $06, nRst, nFs5, $6A
	smpsAlterNote       $F0
	dc.b	nFs4, $5A

BGM_BadEnd_Jump04:
	smpsAlterNote       $CD
	dc.b	nFs4
	smpsSetvoice        $02
	smpsAlterVol        $F8
	smpsAlterNote       $F0
	dc.b	nFs2, $0F, nRst, $02, nFs2, $03, nRst, nFs2, $0E, nRst, $03, nFs2
	dc.b	nRst, $02, nFs2, $03, nRst, nFs2, nRst, nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, nRst, $02, nFs2, $03, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0F, nRst, $02, nAs2, $03, nRst, nAs2, $0E, nRst, $03, nAs2
	dc.b	nRst, $02, nAs2, $03, nRst, nAs2, nRst, nAs2, $13, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, nRst, $02, nFs2, $03, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $03, nFs2, nRst
	dc.b	$02, nFs2, $03, nRst, nFs2, nRst, nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, nRst
	dc.b	$02, nAs2, $03, nRst, nAs2, nRst, nAs2, $13, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $03, nFs2, nRst
	dc.b	$02, nFs2, $03, nRst, nFs2, nRst, nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, nRst
	dc.b	$02, nAs2, $03, nRst, nAs2, nRst, nAs2, $13, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $03, nFs2, nRst
	dc.b	$02, nFs2, $03, nRst, nFs2, nRst, nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, nRst
	dc.b	$02, nAs2, $03, nRst, nAs2, nRst, nAs2, $13, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $03, nFs2, nRst
	dc.b	$02, nFs2, $03, nRst, nFs2, nRst, nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, nRst
	dc.b	$02, nAs2, $03, nRst, nAs2, nRst, nAs2, $13, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $03, nFs2, $02
	dc.b	nRst, $03, nFs2, nRst, nFs2, nRst, nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, $02
	dc.b	nRst, $03, nAs2, nRst, nAs2, nRst, nAs2, $13, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $09, nFs2, $0E, nRst, nFs2, $03, nRst, nFs2, $13
	dc.b	nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	nFs2, $13, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $09, nAs2, $0E, nRst, nAs2, $03, nRst, nAs2, $13
	dc.b	nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	$02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $09, nFs2, $0E, nRst, nFs2, $03, nRst, $02, nFs2
	dc.b	$14, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	$02, nFs2, $14, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $09, nAs2, $0E, nRst, nAs2, $03, nRst, $02, nAs2
	dc.b	$14, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $30
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, $02
	dc.b	nRst, $03, nAs2, nRst, nAs2, nRst, $02, nAs2, $14, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	$02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $03, nFs2, $02
	dc.b	nRst, $03, nFs2, nRst, nFs2, nRst, $02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	$02, nFs2, $14, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, $02
	dc.b	nRst, $03, nAs2, nRst, nAs2, nRst, $02, nAs2, $14, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	$02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $03, nFs2, $02
	dc.b	nRst, $03, nFs2, nRst, nFs2, nRst, $02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	$02, nFs2, $14, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $03, nAs2, $02
	dc.b	nRst, $03, nAs2, nRst, nAs2, nRst, $02, nAs2, $14, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	$02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $02, nFs2, $03
	dc.b	nRst, nFs2, nRst, nFs2, nRst, $02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $02, nFs2, $03, nRst, nFs2, nRst, nFs2, nRst, $02
	dc.b	nFs2, $14, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $02, nAs2, $03
	dc.b	nRst, nAs2, nRst, nAs2, nRst, $02, nAs2, $14, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $02, nFs2, $03, nRst, nFs2, nRst, nFs2, nRst, $02
	dc.b	nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $02, nFs2, $03
	dc.b	nRst, nFs2, nRst, nFs2, nRst, $02, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $02, nFs2, $03, nRst, nFs2, nRst, nFs2, nRst, $02
	dc.b	nFs2, $14, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $02, nAs2, $03
	dc.b	nRst, nAs2, nRst, nAs2, nRst, $02, nAs2, $14, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, $02, nFs2, $03, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $02, nFs2, $03, nRst, nFs2, nRst, nFs2, nRst, $02
	dc.b	nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $02, nFs2, $03
	dc.b	nRst
	smpsAlterNote       $9C
	dc.b	nFs2, nRst, nFs2, $02, nRst, $03, nFs2, $14, nRst, $03
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, $02, nRst, $03, nAs2, nRst, nAs2, nRst
	dc.b	nAs2, $0E, nRst, $02, nAs2, $03, nRst, nAs2, nRst, nAs2, $02, nRst
	dc.b	$03, nAs2, $14, nRst, $03
	smpsAlterNote       $70
	dc.b	nFs3, $0B
	smpsAlterNote       $44
	dc.b	nAs2, $0E, nRst, $03, nAs2, nRst, nAs2, $0E, nRst, $02, nAs2, $03
	dc.b	nRst, nAs2, nRst, nAs2, $02, nRst, $03, nAs2, $14, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $02, nFs2, $03, nRst, nFs2, nRst, nFs2, $02, nRst
	dc.b	$03, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nAs2, $0B
	smpsAlterNote       $F0
	dc.b	nFs2, $0E, nRst, $03, nFs2, nRst, nFs2, $0E, nRst, $02, nFs2, $03
	dc.b	nRst, nFs2, nRst, nFs2, $02, nRst, $03, nFs2, $14, nRst, $03
	smpsAlterNote       $00
	dc.b	nFs2, $0E, nRst, $03, nFs2, $02, nRst, $03, nFs2, nRst, nFs2, nRst
	dc.b	nFs2, $0E, nRst, $02, nFs2, $03, nRst, nFs2, nRst, nFs2, $02, nRst
	dc.b	$03, nFs2, $14, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs3, $0B
	smpsSetvoice        $07
	smpsAlterVol        $06
	dc.b	nFs3, $7C, nFs4, $38
	smpsAlterNote       $00
	dc.b	nFs3, $4F
	smpsAlterNote       $44
	dc.b	nAs3, $2D
	smpsAlterNote       $9C
	dc.b	nFs3, $21
	smpsAlterNote       $C5
	dc.b	nFs3, $17
	smpsSetvoice        $01
	smpsAlterVol        $02
	smpsAlterNote       $F0
	dc.b	nFs4, $5A
	smpsPan             panCenter, $00
	smpsAlterNote       $F0
	smpsJump            BGM_BadEnd_Jump04

; FM3 Data
BGM_BadEnd_FM3:
	smpsPan             panCenter, $00
	dc.b	nRst, $10
	smpsSetvoice        $01
	smpsAlterVol        $16
	smpsAlterNote       $EC
	dc.b	nFs6, $06, nRst, nFs6, $10, nRst, $11
	smpsAlterNote       $99
	dc.b	nFs6, $06, nRst, nFs6, $6A
	smpsAlterNote       $6B
	dc.b	nFs5, $5A

BGM_BadEnd_Jump03:
	smpsAlterNote       $FA
	dc.b	nAs5, nRst, $7F, $7F, $7F, $7F, $7F, $55
	smpsSetvoice        $05
	smpsAlterVol        $FF
	smpsAlterNote       $FC
	dc.b	nFs6, $22
	smpsAlterNote       $6B
	dc.b	nFs6, $45, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $02, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $70
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6F
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $6A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5F
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $57
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5D
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $73
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $02, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $65
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $61
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs6, $02, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $60
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $66
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $02, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	nFs6, $01
	smpsAlterNote       $F2
	dc.b	nFs7, $07, smpsNoAttack
	smpsAlterNote       $84
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $96
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $99
	dc.b	nFs7, $19
	smpsAlterNote       $EC
	dc.b	nFs7, $45, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $83
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $81
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	nFs7, $02, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $81
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $83
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $83
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $81
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	nFs7, $02, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $81
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $83
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $82
	dc.b	nFs7, $02, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D9
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $83
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E1
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D9
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D6
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $82
	dc.b	nFs7, $02, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $DD
	dc.b	nFs7, $01
	smpsAlterNote       $FC
	dc.b	nFs6, $22
	smpsAlterNote       $6B
	dc.b	nFs6, $45, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $02, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $70
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6F
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $02, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $6A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5F
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $57
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $73
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $02, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $65
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $61
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $60
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $66
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $02, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	nFs6, $01
	smpsAlterNote       $F2
	dc.b	nFs7, $07, smpsNoAttack
	smpsAlterNote       $84
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $96
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $99
	dc.b	nFs7, $19
	smpsAlterNote       $EC
	dc.b	nFs7, $38, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $B2
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $D5
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $FC
	dc.b	nFs7, $1E, smpsNoAttack
	smpsAlterNote       $D9
	dc.b	nFs7, $01, smpsNoAttack
	smpsAlterNote       $C9
	dc.b	nFs7, $37
	smpsSetvoice        $03
	smpsAlterVol        $EF
	smpsAlterNote       $6B
	dc.b	nFs4, $0C
	smpsAlterNote       $FA
	dc.b	nAs4, $05, nRst, $06
	smpsAlterNote       $EC
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $FC
	dc.b	nFs4, $22
	smpsAlterNote       $FA
	dc.b	nAs4, $05
	smpsAlterNote       $6B
	dc.b	nFs4, $06
	smpsAlterNote       $EC
	dc.b	nFs4
	smpsAlterNote       $FC
	dc.b	nFs4, $05
	smpsAlterNote       $FA
	dc.b	nAs4, $0C
	smpsAlterNote       $99
	dc.b	nFs5, $05, nRst, $06
	smpsAlterNote       $FC
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $6B
	dc.b	nFs4, $22
	smpsAlterNote       $99
	dc.b	nFs5, $05
	smpsAlterNote       $FA
	dc.b	nAs4, $06
	smpsAlterNote       $FC
	dc.b	nFs4
	smpsAlterNote       $6B
	dc.b	nFs4, $05
	smpsAlterNote       $EC
	dc.b	nFs5, $06
	smpsAlterNote       $99
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nAs4, $05
	smpsAlterNote       $99
	dc.b	nFs5, $06
	smpsAlterNote       $FC
	dc.b	nFs4, $05
	smpsAlterNote       $6B
	dc.b	nFs4, $06
	smpsAlterNote       $FA
	dc.b	nAs4
	smpsAlterNote       $99
	dc.b	nFs5, $05
	smpsAlterNote       $EC
	dc.b	nFs5, $06
	smpsAlterNote       $99
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nAs4, $05
	smpsAlterNote       $6B
	dc.b	nFs4, $06
	smpsAlterNote       $FC
	dc.b	nFs5, $05
	smpsAlterNote       $C9
	dc.b	nFs5, $06
	smpsAlterNote       $EC
	dc.b	nFs5
	smpsAlterNote       $99
	dc.b	nFs5, $05
	smpsAlterNote       $FA
	dc.b	nAs4, $0C
	smpsAlterNote       $99
	dc.b	nFs5, $05, nRst, $06
	smpsAlterNote       $FC
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $6B
	dc.b	nFs4, $0C, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $70
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $6F
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs4, $02, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs4, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs4, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs4, smpsNoAttack
	smpsAlterNote       $5F
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $57
	dc.b	nFs4, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs4, $01
	smpsAlterNote       $6B
	dc.b	nFs4, $0C
	smpsAlterNote       $FA
	dc.b	nAs4, $05, nRst, $06
	smpsAlterNote       $EC
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $FC
	dc.b	nFs4, $22
	smpsAlterNote       $FA
	dc.b	nAs4, $05
	smpsAlterNote       $6B
	dc.b	nFs4, $06
	smpsAlterNote       $EC
	dc.b	nFs4
	smpsAlterNote       $FC
	dc.b	nFs4, $05
	smpsAlterNote       $FA
	dc.b	nAs4, $0C
	smpsAlterNote       $99
	dc.b	nFs5, $05, nRst, $06
	smpsAlterNote       $FC
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $6B
	dc.b	nFs4, $22
	smpsAlterNote       $99
	dc.b	nFs5, $05
	smpsAlterNote       $FA
	dc.b	nAs4, $06
	smpsAlterNote       $FC
	dc.b	nFs4
	smpsAlterNote       $6B
	dc.b	nFs4, $05
	smpsAlterNote       $EC
	dc.b	nFs5, $06
	smpsAlterNote       $99
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nAs4, $05
	smpsAlterNote       $99
	dc.b	nFs5, $06
	smpsAlterNote       $FC
	dc.b	nFs4, $05
	smpsAlterNote       $6B
	dc.b	nFs4, $06
	smpsAlterNote       $FA
	dc.b	nAs4
	smpsAlterNote       $99
	dc.b	nFs5, $05
	smpsAlterNote       $EC
	dc.b	nFs5, $06
	smpsAlterNote       $99
	dc.b	nFs5
	smpsAlterNote       $FA
	dc.b	nAs4, $05
	smpsAlterNote       $6B
	dc.b	nFs4, $06
	smpsAlterNote       $FC
	dc.b	nFs5, $05
	smpsAlterNote       $C9
	dc.b	nFs5, $06
	smpsAlterNote       $EC
	dc.b	nFs5
	smpsAlterNote       $99
	dc.b	nFs5, $05
	smpsAlterNote       $FC
	dc.b	nFs5, $0C
	smpsAlterNote       $C9
	dc.b	nFs5, $05, nRst, $06
	smpsAlterNote       $FC
	dc.b	nFs5, $05, nRst, $06
	smpsAlterNote       $6B
	dc.b	nFs5, $0C, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $70
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $6F
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $5F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $57
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs5, $01, nRst, $7F, $7F, $7F, $7F, $7F, $55
	smpsSetvoice        $06
	smpsAlterVol        $06
	smpsAlterNote       $EC
	dc.b	nFs5, $17
	smpsAlterNote       $FA
	dc.b	nAs4, $16
	smpsAlterNote       $FC
	dc.b	nFs5, $17
	smpsAlterNote       $99
	dc.b	nFs5, $16
	smpsAlterNote       $C9
	dc.b	nFs5, $17
	smpsAlterNote       $99
	dc.b	nFs5, $16
	smpsAlterNote       $FC
	dc.b	nFs4, $17
	smpsAlterNote       $EC
	dc.b	nFs5, $16
	smpsSetvoice        $05
	smpsAlterVol        $0B
	smpsAlterNote       $FC
	dc.b	nFs6, $22
	smpsAlterNote       $6B
	dc.b	nFs6, $44, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $02, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $70
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6F
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $02, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $6A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5F
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5D
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $73
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $02, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $65
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $60
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $66
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	nFs6, $01
	smpsSetvoice        $06
	smpsAlterVol        $F5
	smpsAlterNote       $EC
	dc.b	nFs5, $17
	smpsAlterNote       $FA
	dc.b	nAs4, $16
	smpsAlterNote       $FC
	dc.b	nFs5, $17
	smpsAlterNote       $99
	dc.b	nFs5, $16
	smpsAlterNote       $C9
	dc.b	nFs5, $17
	smpsAlterNote       $99
	dc.b	nFs5, $16
	smpsAlterNote       $FC
	dc.b	nFs4, $17
	smpsAlterNote       $EC
	dc.b	nFs5, $16
	smpsSetvoice        $05
	smpsAlterVol        $0B
	smpsAlterNote       $FC
	dc.b	nFs6, $22
	smpsAlterNote       $6B
	dc.b	nFs6, $44, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $02, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $70
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6F
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $02, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $6A
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5F
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5D
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $73
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $02, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $65
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $60
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $66
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs6, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs6, $01, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nFs6, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs6, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	nFs6, $01
	smpsSetvoice        $03
	smpsAlterVol        $EF
	smpsAlterNote       $99
	dc.b	nFs5, $0B
	smpsAlterNote       $6B
	dc.b	nFs4, $0C
	smpsAlterNote       $FA
	dc.b	nAs4, $0B
	smpsAlterNote       $EC
	dc.b	nFs5
	smpsAlterNote       $FC
	dc.b	nFs5, $22
	smpsAlterNote       $EC
	dc.b	nFs5, $06
	smpsAlterNote       $FC
	dc.b	nFs5, $05
	smpsAlterNote       $FA
	dc.b	nAs5, $0B
	smpsAlterNote       $6B
	dc.b	nFs5, $0C
	smpsAlterNote       $FC
	dc.b	nFs5, $0B
	smpsAlterNote       $99
	dc.b	nFs5, $16
	smpsAlterNote       $FC
	dc.b	nFs4, $06
	smpsAlterNote       $6B
	dc.b	nFs4
	smpsAlterNote       $FA
	dc.b	nAs4, $0B
	smpsAlterNote       $EC
	dc.b	nFs5
	smpsAlterNote       $99
	dc.b	nFs5, $17
	smpsAlterNote       $EC
	dc.b	nFs5, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $FC
	dc.b	nFs4, $11
	smpsAlterNote       $3E
	dc.b	nAs4, $06, nRst, $0B
	smpsAlterNote       $FA
	dc.b	nAs4, $16
	smpsAlterNote       $99
	dc.b	nFs4, $0C
	smpsAlterNote       $FC
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $3E
	dc.b	nAs4, $0B
	smpsAlterNote       $FA
	dc.b	nAs4
	smpsAlterNote       $FC
	dc.b	nFs4, $06
	smpsAlterNote       $99
	dc.b	nFs5
	smpsAlterNote       $EC
	dc.b	nFs5, $16
	smpsAlterNote       $99
	dc.b	nFs5, $22
	smpsAlterNote       $FC
	dc.b	nFs5, $2D
	smpsAlterNote       $C9
	dc.b	nFs5, $16
	smpsAlterNote       $6B
	dc.b	nFs5, $0C
	smpsAlterNote       $FC
	dc.b	nFs5, $0B
	smpsAlterNote       $99
	dc.b	nFs5, $16
	smpsAlterNote       $FA
	dc.b	nAs4, $17
	smpsAlterNote       $EC
	dc.b	nFs5, $0B
	smpsAlterNote       $FA
	dc.b	nAs5, $22
	smpsAlterNote       $6B
	dc.b	nFs5, $2D
	smpsAlterNote       $FC
	dc.b	nFs5, $16
	smpsAlterNote       $C9
	dc.b	nFs5, $06, nRst, nFs5, $21
	smpsAlterNote       $FC
	dc.b	nFs4, $06
	smpsAlterNote       $99
	dc.b	nFs5
	smpsAlterNote       $EC
	dc.b	nFs5, $16
	smpsAlterNote       $99
	dc.b	nFs5, $0B
	smpsAlterNote       $6B
	dc.b	nFs4, $0C
	smpsAlterNote       $FA
	dc.b	nAs4, $0B
	smpsAlterNote       $EC
	dc.b	nFs5
	smpsAlterNote       $FC
	dc.b	nFs5, $22
	smpsAlterNote       $EC
	dc.b	nFs5, $05
	smpsAlterNote       $FC
	dc.b	nFs5, $06
	smpsAlterNote       $FA
	dc.b	nAs5, $0B
	smpsAlterNote       $6B
	dc.b	nFs5, $0C
	smpsAlterNote       $FC
	dc.b	nFs5, $0B
	smpsAlterNote       $99
	dc.b	nFs5, $16
	smpsAlterNote       $FC
	dc.b	nFs4, $06
	smpsAlterNote       $6B
	dc.b	nFs4
	smpsAlterNote       $FA
	dc.b	nAs4, $0B
	smpsAlterNote       $EC
	dc.b	nFs5
	smpsAlterNote       $99
	dc.b	nFs5, $17
	smpsAlterNote       $EC
	dc.b	nFs5, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $FC
	dc.b	nFs4, $11
	smpsAlterNote       $3E
	dc.b	nAs4, $06, nRst, $0B
	smpsAlterNote       $FA
	dc.b	nAs4, $16
	smpsAlterNote       $99
	dc.b	nFs4, $0C
	smpsAlterNote       $FC
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $3E
	dc.b	nAs4, $0B
	smpsAlterNote       $FA
	dc.b	nAs4
	smpsAlterNote       $FC
	dc.b	nFs4, $06
	smpsAlterNote       $99
	dc.b	nFs5
	smpsAlterNote       $EC
	dc.b	nFs5, $16
	smpsAlterNote       $99
	dc.b	nFs5, $22
	smpsAlterNote       $FC
	dc.b	nFs5, $2D
	smpsAlterNote       $C9
	dc.b	nFs5, $16
	smpsAlterNote       $99
	dc.b	nFs5, $06, nRst, nFs5, $21
	smpsAlterNote       $EC
	dc.b	nFs5, $17
	smpsAlterNote       $C9
	dc.b	nFs5, $0B
	smpsAlterNote       $FC
	dc.b	nFs5, $17, nRst, $0B, nFs5, $22, nRst, $0B, nFs5, $16
	smpsAlterNote       $C9
	dc.b	nFs5, $06, nRst
	smpsAlterNote       $FC
	dc.b	nFs5, $0C, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs5, $02
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $12
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack, nFs5, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $02
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nFs5, $01
	smpsAlterVol        $01
	dc.b	smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs5, $01
	smpsSetvoice        $07
	smpsAlterVol        $F9
	smpsAlterNote       $FC
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $04
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F6
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F2
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $10
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $02
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E6
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $12
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F9
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $06
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs3, $01
	smpsAlterNote       $D4
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $CC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B2
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $B8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $C2
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $CE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D2
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $C7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $BC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B1
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $BC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $C7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D2
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $CD
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B2
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $B7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $C0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $CC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DE
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DC
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $C8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $BD
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $B1
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $BB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $C5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $D1
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $DF
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $D9
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $CF
	dc.b	nFs3, $01
	smpsAlterNote       $3E
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $49
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $51
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $41
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $27
	dc.b	nAs3, $02, smpsNoAttack
	smpsAlterNote       $2D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $37
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $43
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $50
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $47
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $31
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $29
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $31
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $47
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $50
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $42
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $37
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $27
	dc.b	nAs3, $02, smpsNoAttack
	smpsAlterNote       $2C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $35
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $41
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $51
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $49
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $32
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2A
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $28
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $30
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3A
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $46
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4F
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nAs3, $02, smpsNoAttack
	smpsAlterNote       $44
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $38
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2E
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $27
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2B
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $34
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4A
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $52
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $52
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4A
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3F
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $33
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $28
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2E
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $39
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $44
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4E
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nAs3, $02, smpsNoAttack
	smpsAlterNote       $4F
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $45
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3A
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2F
	dc.b	nAs3, $01
	smpsAlterNote       $FC
	dc.b	nFs3, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs3, $02, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $01
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E7
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0E
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0B
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $00
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $EA
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0A
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $13
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $07
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $FB
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $F0
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nFs3, $01, smpsNoAttack
	smpsAlterNote       $E4
	dc.b	nFs3, $01
	smpsAlterNote       $FA
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $05
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $08
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $FD
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $F1
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E8
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs3, $02, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $FF
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E2
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E5
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $ED
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $F8
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $03
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $11
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $0F
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $09
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $FE
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $F3
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E9
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $E3
	dc.b	nAs3, $01
	smpsAlterNote       $3E
	dc.b	nAs3, smpsNoAttack
	smpsAlterNote       $49
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $51
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $41
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $35
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $2C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $27
	dc.b	nAs3, $02, smpsNoAttack
	smpsAlterNote       $2D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $37
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $43
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $4D
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $50
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $47
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $3C
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $31
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $29
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $26
	dc.b	nAs3, $01, smpsNoAttack
	smpsAlterNote       $29
	dc.b	nAs3, $01
	smpsSetvoice        $01
	smpsAlterVol        $02
	smpsAlterNote       $6B
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $8C
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $70
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $56
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5E
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $69
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $74
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $90
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $8D
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $6F
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $64
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5A
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs5, $02, smpsNoAttack
	smpsAlterNote       $59
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $6E
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $6A
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5F
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $57
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5D
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $73
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $65
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $54
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $58
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $61
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $92
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $8A
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $6C
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $60
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5B
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $66
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $71
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $8E
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $94
	dc.b	nAs5, $02, smpsNoAttack
	smpsAlterNote       $8F
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $72
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $67
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $5C
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $55
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $53
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $57
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $6B
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $76
	dc.b	nFs5, $01, smpsNoAttack
	smpsAlterNote       $91
	dc.b	nAs5, smpsNoAttack
	smpsAlterNote       $95
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $93
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $8B
	dc.b	nAs5, $01, smpsNoAttack
	smpsAlterNote       $6D
	dc.b	nFs5, smpsNoAttack
	smpsAlterNote       $62
	dc.b	nFs5, $01
	smpsPan             panCenter, $00
	smpsAlterNote       $6B
	smpsJump            BGM_BadEnd_Jump03

; FM4 Data
BGM_BadEnd_FM4:
	smpsPan             panCenter, $00
	dc.b	nRst, $10
	smpsSetvoice        $01
	smpsAlterVol        $16
	smpsPan             panRight, $00
	dc.b	nFs5, $06, nRst, nFs5, $10, nRst, $11
	smpsAlterNote       $37
	dc.b	nFs5, $06, nRst, nFs5, $6A
	smpsAlterNote       $70
	dc.b	nFs4, $5A

BGM_BadEnd_Jump02:
	smpsAlterNote       $00
	dc.b	nAs4
	smpsSetvoice        $03
	smpsAlterVol        $EF
	dc.b	nAs4, $0C, nFs4, $05, nRst, $06, nAs4, $0B, nFs4, $06, nRst, $05
	dc.b	nAs4, $09, nRst, $03, nAs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0C
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0C, nFs4, $05, nRst, $06, nAs4, $0B, nFs4, $06, nRst, $05
	dc.b	nAs4, $09, nRst, $03, nAs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0C
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0C, nFs4, $05, nRst, $06, nAs4, $0B, nFs4, $06, nRst, $05
	dc.b	nAs4, $09, nRst, $03, nAs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0C
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0C, nFs4, $05, nRst, $06, nAs4, $0B, nFs4, $06, nRst, $05
	dc.b	nAs4, $09, nRst, $03, nAs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0C
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0C, nFs4, $05, nRst, $06, nAs4, $0B, nFs4, $06, nRst, $05
	dc.b	nAs4, $09, nRst, $03, nAs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0C
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0C, nFs4, $05, nRst, $06, nAs4, $0B, nFs4, $06, nRst, $05
	dc.b	nAs4, $09, nRst, $03, nAs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0C
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0C, nFs4, $05, nRst, $06, nAs4, $0B, nFs4, $06, nRst, $05
	dc.b	nAs4, $09, nRst, $03, nAs4, $0E, nRst, $08, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0C
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, $05, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, nAs4, $0B, nFs4, $06, nRst, $05, nAs4
	dc.b	$09, nRst, $02, nAs4, $0F, nRst, $08, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, $05, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $02, nFs4, $0F, nRst, $08, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $32
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $02, nFs4, $0F, nRst, $08, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, $05, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, nAs4, $0B, nFs4, $06, nRst, $05, nAs4
	dc.b	$09, nRst, $02, nAs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, $05, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, $05, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, nAs4, $0B, nFs4, $06, nRst, $05, nAs4
	dc.b	$09, nRst, $02, nAs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, $05, nAs4, $06, nRst, $05, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $06, nRst, $05, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, nAs4, $0B, nFs4, $05, nRst, $06, nAs4
	dc.b	$09, nRst, $02, nAs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $05, nRst, $06, nAs4, nRst, $05, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, nRst, $05, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, nAs4, $0B, nFs4, $05, nRst, $06, nAs4
	dc.b	$09, nRst, $02, nAs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $05, nRst, $06, nAs4, nRst, $05, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, nRst, $05, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, nAs4, $0B, nFs4, $05, nRst, $06
	smpsAlterNote       $70
	dc.b	nFs4, $08, nRst, $03, nFs4, $0E, nRst, $09
	smpsAlterNote       $00
	dc.b	nFs4, $16, nAs3, $06, nRst, nFs4, $0B, nAs3, $05, nRst, $06, nFs4
	dc.b	nRst, $05, nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, $08, nRst, $03, nFs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, nRst, $05, nAs4, $17
	smpsAlterNote       $CD
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $06, nRst, nAs4, $0B, nFs4, $05, nRst, $06, nAs4
	dc.b	$08, nRst, $03, nAs4, $0E, nRst, $09, nAs4, $16
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $00
	dc.b	nAs4, $0B, nFs4, $05, nRst, $06, nAs4, nRst, $05, nAs4, $17
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $09
	smpsSetvoice        $07
	smpsAlterVol        $06
	smpsAlterNote       $00
	dc.b	nAs3, $41, nFs4, $4E
	smpsAlterNote       $F0
	dc.b	nFs5, $17
	smpsAlterNote       $00
	dc.b	nAs4, $0E
	smpsAlterNote       $9C
	dc.b	nFs4, $35
	smpsAlterNote       $00
	dc.b	nAs4, $1A
	smpsAlterNote       $F0
	dc.b	nFs4, $2A
	smpsAlterNote       $CD
	dc.b	nFs4, $24
	smpsAlterNote       $00
	dc.b	nFs4, $14
	smpsSetvoice        $01
	smpsAlterVol        $0B
	smpsAlterNote       $70
	dc.b	nFs4, $5A
	smpsPan             panRight, $00
	smpsAlterNote       $70
	smpsJump            BGM_BadEnd_Jump02

; FM5 Data
BGM_BadEnd_FM5:
	smpsPan             panCenter, $00
	dc.b	nRst, $10
	smpsSetvoice        $01
	smpsAlterVol        $16
	smpsPan             panLeft, $00
	dc.b	nAs5, $06, nRst, nAs5, $10, nRst, $11
	smpsAlterNote       $44
	dc.b	nAs5, $06, nRst, nAs5, $6A
	smpsAlterNote       $9C
	dc.b	nFs5, $5A

BGM_BadEnd_Jump01:
	smpsAlterNote       $C5
	dc.b	nFs5
	smpsSetvoice        $03
	smpsAlterVol        $EF
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $16
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $16
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $16
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $16
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $16
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $16
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $17, nAs3, $05, nRst, $06, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $16
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0C
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $03, nFs4, $0E, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05, nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $02
	smpsAlterNote       $F0
	dc.b	nFs4, $0F, nRst, $08
	smpsAlterNote       $00
	dc.b	nFs4, $16, nAs3, $06, nRst, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $17
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $02, nFs4, $0F, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $32
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $02, nFs4, $0F, nRst, $08
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05, nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $02
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $09
	smpsAlterNote       $00
	dc.b	nFs4, $16, nAs3, $06, nRst, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $17
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05, nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05, nFs4, $09, nRst, $02
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $09
	smpsAlterNote       $00
	dc.b	nFs4, $16, nAs3, $06, nRst, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $00
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $17
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $CD
	dc.b	nFs4, $06, nRst, $05, nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06, nFs4, $09, nRst, $02
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $09
	smpsAlterNote       $00
	dc.b	nFs4, $16, nAs3, $06, nRst, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $17
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, nRst, $05, nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06, nFs4, $09, nRst, $02
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $09
	smpsAlterNote       $00
	dc.b	nFs4, $16, nAs3, $06, nRst, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $17
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $09, nRst, $02, nFs4, $0E, nRst, $09
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, nRst, $05, nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, $08, nRst, $03
	smpsAlterNote       $9C
	dc.b	nFs4, $0E, nRst, $09, nFs4, $16
	smpsAlterNote       $00
	dc.b	nFs3, $06, nRst
	smpsAlterNote       $9C
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nFs3, $05, nRst, $06
	smpsAlterNote       $9C
	dc.b	nFs4, nRst, $05, nFs4, $17
	smpsAlterNote       $00
	dc.b	nFs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $08, nRst, $03, nFs4, $0E, nRst, $09
	smpsAlterNote       $CD
	dc.b	nFs4, $16
	smpsAlterNote       $9C
	dc.b	nFs4, $06, nRst
	smpsAlterNote       $CD
	dc.b	nFs4, $0B
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $CD
	dc.b	nFs4, nRst, $05, nFs4, $17
	smpsAlterNote       $9C
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $06, nRst
	smpsAlterNote       $F0
	dc.b	nFs4, $0B
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $06, nFs4, $08, nRst, $03
	smpsAlterNote       $F0
	dc.b	nFs4, $0E, nRst, $09
	smpsAlterNote       $00
	dc.b	nFs4, $16, nAs3, $06, nRst, nFs4, $0B
	smpsAlterNote       $F0
	dc.b	nFs4, $05, nRst, $06
	smpsAlterNote       $00
	dc.b	nFs4, nRst, $05
	smpsAlterNote       $F0
	dc.b	nFs4, $17
	smpsAlterNote       $00
	dc.b	nAs3, $05, nRst, $0C
	smpsSetvoice        $07
	smpsAlterVol        $06
	smpsAlterNote       $9C
	dc.b	nFs4, $1C
	smpsAlterNote       $F0
	dc.b	nFs4, $2D
	smpsAlterNote       $CD
	dc.b	nFs4, $4E
	smpsAlterNote       $44
	dc.b	nAs4, $1D
	smpsAlterNote       $F0
	dc.b	nFs4, $1C
	smpsAlterNote       $00
	dc.b	nFs4, $30, nFs4, $2D
	smpsAlterNote       $9C
	dc.b	nFs5, $24
	smpsAlterNote       $C5
	dc.b	nFs4, $11
	smpsSetvoice        $01
	smpsAlterVol        $0B
	smpsAlterNote       $9C
	dc.b	nFs5, $5A
	smpsPan             panLeft, $00
	smpsAlterNote       $9C
	smpsJump            BGM_BadEnd_Jump01

; PSG1 Data
BGM_BadEnd_PSG1:
	dc.b	nRst, $10
	smpsPSGAlterVol     $03
	dc.b	nFs2, $06, nRst, nFs2, $10, nRst, $11, nE3, $06, nRst, nG2, $21
	smpsPSGAlterVol     $0A
	smpsAlterNote       $01
	dc.b	nC1, $06, nCs1, $03
	smpsPSGAlterVol     $FF
	dc.b	nCs1
	smpsAlterNote       $00
	dc.b	nD1, $05
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nDs1, $06
	smpsAlterNote       $00
	dc.b	nE1, $03
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nE1, $02, nF1, $06
	smpsPSGAlterVol     $FF
	dc.b	nFs1, nG1, $03
	smpsPSGAlterVol     $FF
	dc.b	nG1, $02, nGs1, $06
	smpsPSGAlterVol     $FF
	dc.b	nA1
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nAs1, $03, nB1, $06
	smpsPSGAlterVol     $FF
	smpsAlterNote       $00
	dc.b	nC2, $05
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nCs2, $5A

BGM_BadEnd_Jump08:
	smpsAlterNote       $00
	dc.b	nD3
	smpsPSGAlterVol     $FF
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $10
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $07
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0C
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $25
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $10
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $07
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0C
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $25
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $10
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $07
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0C
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $25
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $07
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0C
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $07
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0C
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FD
	dc.b	nAs2, $01
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $07
	smpsAlterNote       $02
	dc.b	nF3, $01
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0C
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nDs1, $4F
	smpsAlterNote       $00
	dc.b	nFs1, $65, nGs1, $4F
	smpsAlterNote       $01
	dc.b	nCs2, $65, nDs1, $4F
	smpsAlterNote       $00
	dc.b	nFs1, $65, nGs1, $4F
	smpsAlterNote       $01
	dc.b	nCs2, $38, nRst, $2D
	smpsAlterNote       $00
	dc.b	nCs3, $24
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0B
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nC3
	smpsAlterNote       $FF
	dc.b	nB2
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0B
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0B
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08, nD3, $01
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0B
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0B
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $26
	smpsAlterNote       $FF
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3, $02
	smpsAlterNote       $02
	dc.b	nCs3, $01
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3
	smpsAlterNote       $FD
	dc.b	nC3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $02
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $04
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $FD
	dc.b	nC3, $01
	smpsAlterNote       $02
	dc.b	nCs3, $02
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3, $04
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsAlterNote       $01
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nCs3, $03
	smpsAlterNote       $01
	dc.b	nCs3, $01
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsAlterNote       $FF
	dc.b	nCs3, $03
	smpsAlterNote       $00
	dc.b	nCs3, $06
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $00
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $00
	dc.b	nDs3, $08
	smpsAlterNote       $FF
	dc.b	nCs3, $01
	smpsAlterNote       $FE
	dc.b	nC3, $02
	smpsAlterNote       $FF
	dc.b	nB2, $01
	smpsAlterNote       $FD
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2, $11
	smpsAlterNote       $FD
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nD3, $01, nE3, nFs3
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $FF
	dc.b	nF3, $01
	smpsAlterNote       $02
	dc.b	nF3
	smpsAlterNote       $00
	dc.b	nE3
	smpsAlterNote       $FE
	dc.b	nDs3
	smpsAlterNote       $01
	dc.b	nDs3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $1A, nF3, $0B
	smpsAlterNote       $01
	dc.b	nFs3, $06
	smpsAlterNote       $00
	dc.b	nDs3, $01, nCs3, $1B, nFs2, $17, nDs3, $0B
	smpsAlterNote       $01
	dc.b	nDs3, $01
	smpsAlterNote       $02
	dc.b	nDs3
	smpsAlterNote       $FE
	dc.b	nD3
	smpsAlterNote       $FF
	dc.b	nD3
	smpsAlterNote       $01
	dc.b	nD3
	smpsAlterNote       $02
	dc.b	nD3
	smpsAlterNote       $FD
	dc.b	nCs3
	smpsAlterNote       $FE
	dc.b	nCs3
	smpsAlterNote       $FF
	dc.b	nCs3
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsAlterNote       $FF
	dc.b	nFs2, $02
	smpsAlterNote       $FE
	dc.b	nFs2
	smpsAlterNote       $FF
	dc.b	nFs2, $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $02
	dc.b	nFs2
	smpsAlterNote       $03
	dc.b	nFs2, $03
	smpsAlterNote       $01
	dc.b	nFs2, $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $FF
	dc.b	nFs2
	smpsAlterNote       $FE
	dc.b	nFs2, $02
	smpsAlterNote       $FF
	dc.b	nFs2, $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $01
	dc.b	nFs2
	smpsAlterNote       $02
	dc.b	nFs2
	smpsAlterNote       $03
	dc.b	nFs2
	smpsAlterNote       $04
	dc.b	nFs2
	smpsAlterNote       $03
	dc.b	nFs2
	smpsAlterNote       $01
	dc.b	nFs2
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $FF
	dc.b	nFs2
	smpsAlterNote       $FE
	dc.b	nFs2, $02
	smpsAlterNote       $FF
	dc.b	nFs2, $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $01
	dc.b	nFs2
	smpsAlterNote       $03
	dc.b	nFs2, $03
	smpsAlterNote       $00
	dc.b	nGs2, $02
	smpsAlterNote       $FF
	dc.b	nGs2, $01
	smpsAlterNote       $FE
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $02
	smpsAlterNote       $01
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $03
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $04
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $02
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $01
	dc.b	nGs2, $01
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FE
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $00
	dc.b	nGs2, $01, nAs2, $02
	smpsAlterNote       $FF
	dc.b	nAs2, $04
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $01
	dc.b	nAs2, $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2, $04
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $03
	smpsAlterNote       $02
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2, $03
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2, $04
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $03
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2, $04
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $03
	dc.b	nB2, $02
	smpsAlterNote       $02
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $00
	dc.b	nB2
	smpsAlterNote       $FF
	dc.b	nB2, $04
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsAlterNote       $01
	dc.b	nB2
	smpsAlterNote       $02
	dc.b	nB2
	smpsAlterNote       $03
	dc.b	nB2, $02
	smpsAlterNote       $00
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2, $03
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $02
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2, $04
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $03
	smpsAlterNote       $02
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2, $04
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $00
	dc.b	nAs2
	smpsAlterNote       $FF
	dc.b	nAs2, $04
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsAlterNote       $01
	dc.b	nAs2
	smpsAlterNote       $02
	dc.b	nAs2
	smpsAlterNote       $03
	dc.b	nAs2, $02
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $03
	smpsAlterNote       $00
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $02
	dc.b	nGs2, $01
	smpsAlterNote       $01
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $FF
	dc.b	nGs2, $02
	smpsAlterNote       $FE
	dc.b	nGs2, $01
	smpsAlterNote       $FF
	dc.b	nGs2
	smpsAlterNote       $00
	dc.b	nGs2
	smpsAlterNote       $02
	dc.b	nGs2
	smpsAlterNote       $03
	dc.b	nGs2, $03
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsAlterNote       $FF
	dc.b	nFs2, $02
	smpsAlterNote       $FE
	dc.b	nFs2
	smpsAlterNote       $FF
	dc.b	nFs2, $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $02
	dc.b	nFs2
	smpsAlterNote       $03
	dc.b	nFs2, $03
	smpsAlterNote       $01
	dc.b	nFs2, $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $FF
	dc.b	nFs2
	smpsAlterNote       $FE
	dc.b	nFs2, $02
	smpsAlterNote       $FF
	dc.b	nFs2, $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsAlterNote       $01
	dc.b	nFs2
	smpsAlterNote       $02
	dc.b	nFs2
	smpsAlterNote       $03
	dc.b	nFs2
	smpsAlterNote       $04
	dc.b	nFs2
	smpsAlterNote       $03
	dc.b	nFs2
	smpsAlterNote       $00
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nF2, $02
	smpsAlterNote       $FF
	dc.b	nF2, $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2, $02
	smpsAlterNote       $03
	dc.b	nF2, $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nF2, $02
	smpsAlterNote       $FF
	dc.b	nF2, $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2, $02
	smpsAlterNote       $FE
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2, $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $00
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nF2, $03
	smpsAlterNote       $FF
	dc.b	nF2, $01
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $02
	dc.b	nF2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $FF
	dc.b	nF2
	smpsAlterNote       $FE
	dc.b	nF2, $02
	smpsAlterNote       $FF
	dc.b	nF2, $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsAlterNote       $01
	dc.b	nF2
	smpsAlterNote       $03
	dc.b	nF2
	smpsAlterNote       $04
	dc.b	nF2
	smpsAlterNote       $01
	dc.b	nCs2, $5A
	smpsPSGAlterVol     $02
	smpsJump            BGM_BadEnd_Jump08

; PSG2 Data
BGM_BadEnd_PSG2:
	dc.b	nRst, $10
	smpsPSGAlterVol     $03
	dc.b	nDs2, $06, nRst, nAs2, $10, nRst, $11, nG2, $06, nRst, nB2, $6A
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nGs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nGs2, $03
	smpsPSGAlterVol     $01
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nGs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nGs2, $03
	smpsPSGAlterVol     $01
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3

BGM_BadEnd_Jump07:
	smpsPSGAlterVol     $FE
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FD
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nD3, $02
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FE
	dc.b	nD4, $03
	smpsPSGAlterVol     $01
	dc.b	nD4, $01
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $01
	dc.b	nD4
	smpsPSGAlterVol     $FD
	dc.b	nF4, $03
	smpsPSGAlterVol     $01
	dc.b	nF4, $01
	smpsPSGAlterVol     $01
	dc.b	nF4
	smpsPSGAlterVol     $01
	dc.b	nF4
	smpsPSGAlterVol     $FD
	dc.b	nF1, $03
	smpsPSGAlterVol     $02
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nD2
	smpsPSGAlterVol     $FD
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $01
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $03
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FE
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $02
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $03
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $02
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $02
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $02
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $03
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $02
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $02
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FE
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $02
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FE
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $03
	smpsPSGAlterVol     $02
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FE
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $02
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FE
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FE
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $02
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FE
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $03
	smpsPSGAlterVol     $02
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FE
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $02
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $02
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $02
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $02
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $02
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $02
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FE
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $03
	smpsPSGAlterVol     $02
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $02
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FE
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FE
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $FD
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs0, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs0, nRst, $2D
	smpsPSGAlterVol     $FD
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $02
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $02
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $02
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $02
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $02
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $02
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $02
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $02
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $02
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $02
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $02
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $02
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FE
	dc.b	nFs4, $03
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $02
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $02
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FE
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $02
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $02
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FE
	dc.b	nFs4, $03
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $02
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	dc.b	nB2
	smpsPSGAlterVol     $FE
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	dc.b	nCs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $02
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $FE
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $02
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $02
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $02
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $02
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $03
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $02
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nB2, $03
	smpsPSGAlterVol     $01
	dc.b	nB2, $01
	smpsPSGAlterVol     $02
	dc.b	nB2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nB3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB0, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB0
	smpsPSGAlterVol     $FD
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nB1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nB1
	smpsPSGAlterVol     $FD
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $02
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $02
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nF2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nF2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $02
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nF3, $03
	smpsPSGAlterVol     $01
	dc.b	nF3, $01
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $01
	dc.b	nF3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $02
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $02
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $01
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $02
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $03
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs4, $03
	smpsPSGAlterVol     $01
	dc.b	nDs4, $01
	smpsPSGAlterVol     $02
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	dc.b	nFs4, $03
	smpsPSGAlterVol     $01
	dc.b	nFs4, $01
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $01
	dc.b	nFs4
	smpsPSGAlterVol     $FD
	dc.b	nFs1, $03
	smpsPSGAlterVol     $01
	dc.b	nFs1, $01
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $01
	dc.b	nFs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nAs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nAs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $FD
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $01
	dc.b	nAs2
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nAs3
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $01
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $01
	dc.b	nDs3, $02
	smpsPSGAlterVol     $01
	dc.b	nDs3, $04
	smpsPSGAlterVol     $FC
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	dc.b	nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	dc.b	nDs2, $10
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $10
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $3D
	smpsPSGAlterVol     $FC
	dc.b	nB3, $03
	smpsPSGAlterVol     $02
	dc.b	nB3, $01
	smpsPSGAlterVol     $01
	dc.b	nB3, $02
	smpsPSGAlterVol     $01
	dc.b	nB3, $10
	smpsPSGAlterVol     $FC
	dc.b	nAs3, $03
	smpsPSGAlterVol     $01
	dc.b	nAs3, $01
	smpsPSGAlterVol     $01
	dc.b	nAs3
	smpsPSGAlterVol     $01
	dc.b	nAs3, $02
	smpsPSGAlterVol     $01
	dc.b	nAs3, $1B
	smpsPSGAlterVol     $FC
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	dc.b	nFs2
	smpsPSGAlterVol     $01
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	dc.b	nFs2, $04
	smpsPSGAlterVol     $FC
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	dc.b	nDs2
	smpsPSGAlterVol     $01
	dc.b	nDs2, $02
	smpsPSGAlterVol     $01
	dc.b	nDs2, $10
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nFs3, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nFs3, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nFs3, $05
	smpsPSGAlterVol     $FC
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $04
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $10
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nB2, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $00
	dc.b	nB2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nB2, $10
	smpsPSGAlterVol     $FC
	smpsAlterNote       $01
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $04
	smpsPSGAlterVol     $FC
	smpsAlterNote       $00
	dc.b	nFs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nFs2, $05
	smpsPSGAlterVol     $FC
	dc.b	nAs2, $03
	smpsPSGAlterVol     $02
	dc.b	nAs2, $01
	smpsPSGAlterVol     $01
	dc.b	nAs2, $02
	smpsPSGAlterVol     $01
	dc.b	nAs2, $10
	smpsPSGAlterVol     $FC
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3, $02
	smpsPSGAlterVol     $01
	dc.b	nCs3, $04
	smpsPSGAlterVol     $FC
	dc.b	nD2, $03
	smpsPSGAlterVol     $01
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $FD
	dc.b	nD2, $03
	smpsPSGAlterVol     $02
	dc.b	nD2, $01
	smpsPSGAlterVol     $01
	dc.b	nD2
	smpsPSGAlterVol     $FD
	dc.b	nD3, $03
	smpsPSGAlterVol     $01
	dc.b	nD3, $01
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $01
	dc.b	nD3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nGs1, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FE
	dc.b	nGs2, $03
	smpsPSGAlterVol     $01
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FD
	dc.b	nDs3, $03
	smpsPSGAlterVol     $02
	dc.b	nDs3, $01
	smpsPSGAlterVol     $01
	dc.b	nDs3
	smpsPSGAlterVol     $FD
	dc.b	nGs3, $03
	smpsPSGAlterVol     $01
	dc.b	nGs3, $01
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $01
	dc.b	nGs3
	smpsPSGAlterVol     $FD
	smpsAlterNote       $FF
	dc.b	nCs4, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $FF
	dc.b	nCs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs4, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs4, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs4
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs4
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nDs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nDs1
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nGs1, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nGs1
	smpsPSGAlterVol     $FE
	smpsAlterNote       $01
	dc.b	nCs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nCs2
	smpsPSGAlterVol     $FD
	smpsAlterNote       $00
	dc.b	nDs2, $03
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $01
	smpsAlterNote       $00
	dc.b	nDs2
	smpsPSGAlterVol     $FD
	dc.b	nGs2, $03
	smpsPSGAlterVol     $02
	dc.b	nGs2, $01
	smpsPSGAlterVol     $01
	dc.b	nGs2
	smpsPSGAlterVol     $FD
	dc.b	nCs3, $03
	smpsPSGAlterVol     $01
	dc.b	nCs3, $01
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $01
	dc.b	nCs3
	smpsPSGAlterVol     $FE
	smpsJump            BGM_BadEnd_Jump07

; PSG3 Data
BGM_BadEnd_PSG3:
	smpsPSGAlterVol     $03
	smpsPSGform         $E7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $0A
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $06
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $05
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $06
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $05
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $06
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $0B
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $06
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $05
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $06
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $05
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $06
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $05
	smpsPSGAlterVol     $FF
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10

BGM_BadEnd_Jump06:
	dc.b	nRst, $0C
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $04
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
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
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $1D
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $1C
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $1C
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F7
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $03
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $05
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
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
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F8
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FD
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $1C
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $05
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $02
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $FB
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $1C
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $06
	smpsPSGAlterVol     $F5
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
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
	dc.b	nMaxPSG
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
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $11
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $04
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
	smpsAlterNote       $01
	dc.b	nMaxPSG, nRst, $10
	smpsPSGAlterVol     $F3
	smpsAlterNote       $01
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $03
	smpsAlterNote       $01
	dc.b	nMaxPSG
	smpsPSGAlterVol     $02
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
	dc.b	nMaxPSG, nRst, $05
	smpsJump            BGM_BadEnd_Jump06

; DAC Data
BGM_BadEnd_DAC:
	dc.b	dDanceKick, $05, dDanceMidTom, $06, dDanceLowTom, $05, dDanceSnare, $0C, dDanceSnare, $10, dDanceKick, $06, dDanceMidTom
	dc.b	dDanceLowTom, $05, dDanceSnare, $06, dDanceKick, $03, dDanceKick, dDanceSnare, $6A, dDanceCrash, $17, dDanceKick
	dc.b	$16, dDanceCrash, $17, dDanceKick, $16

BGM_BadEnd_Jump00:
	dc.b	dDanceCrash, $0C, dDanceHiTom, $05, dDanceMidTom, $06, dDanceKick, $0B, dDanceMidTom, $06, dDanceLowTom, $05
	dc.b	dDanceKick, $06, dDanceSnare, dDanceSnare, $05, dDanceLowTom, $06, dDanceSnare, dDanceSnare, $05, dDanceSnare, $06
	dc.b	dDanceSnare, $05, dDanceCrash, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, dDanceKick
	dc.b	$17, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare
	dc.b	$16, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, dDanceKick, $17
	dc.b	dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $06, dDanceSnare, dDanceKick, $0B, dDanceSnare
	dc.b	$06, dDanceSnare, $05, dDanceKick, $0B, dDanceCrash, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick
	dc.b	$0B, dDanceSnare, dDanceKick, $17, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $0C
	dc.b	dDanceKick, $0B, dDanceSnare, $16, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B
	dc.b	dDanceSnare, dDanceKick, $17, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $06, dDanceSnare
	dc.b	dDanceKick, $0B, dDanceSnare, $06, dDanceSnare, $05, dDanceKick, $0B, dDanceCrash, $17, dDanceSnare, $16
	dc.b	dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, dDanceKick, $17, dDanceKick, $05, dDanceKick, $06, dDanceSnare
	dc.b	$16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, $16, dDanceKick, $17, dDanceSnare, $16, dDanceKick
	dc.b	$0C, dDanceKick, $0B, dDanceSnare, dDanceKick, $17, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16
	dc.b	dDanceKick, $06, dDanceSnare, dDanceKick, $0B, dDanceSnare, $05, dDanceSnare, $06, dDanceKick, $0B, dDanceCrash
	dc.b	$17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, dDanceKick, $17, dDanceKick, $05
	dc.b	dDanceKick, $06, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, $16, dDanceKick, $17
	dc.b	dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, dDanceKick, $17, dDanceKick, $05, dDanceKick
	dc.b	$06, dDanceSnare, $16, dDanceKick, $06, dDanceSnare, dDanceKick, $0B, dDanceSnare, $05, dDanceSnare, $06
	dc.b	dDanceKick, $0B, dDanceCrash, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, dDanceKick
	dc.b	$17, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare
	dc.b	$16, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B, dDanceSnare, dDanceKick, $17
	dc.b	dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $06, dDanceSnare, dDanceKick, $0B, dDanceSnare
	dc.b	$05, dDanceSnare, $06, dDanceKick, $0B, dDanceCrash, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick
	dc.b	$0B, dDanceSnare, dDanceKick, $17, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $0C
	dc.b	dDanceKick, $0B, dDanceSnare, $16, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0C, dDanceKick, $0B
	dc.b	dDanceSnare, dDanceKick, $17, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $16, dDanceKick, $06, dDanceSnare
	dc.b	dDanceKick, $0B, dDanceSnare, $05, dDanceSnare, $06, dDanceKick, $0B, dDanceCrash, $22, dDanceKick, $06
	dc.b	dDanceLowTom, $05, dDanceSnare, $22, dDanceCrash, dDanceMidTom, $05, dDanceHiTom, $06, dDanceKick, dDanceKick, $05
	dc.b	dDanceSnare, $0C, dDanceHiTom, $02, dDanceMidTom, $09, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B
	dc.b	dDanceCrash, $22, dDanceKick, $06, dDanceLowTom, $05, dDanceSnare, $22, dDanceCrash, dDanceMidTom, $05, dDanceHiTom
	dc.b	$06, dDanceKick, dDanceKick, $05, dDanceSnare, $0B, dDanceHiTom, $03, dDanceMidTom, $09, dDanceKick, $05
	dc.b	dDanceKick, $06, dDanceSnare, $0B, dDanceCrash, $22, dDanceKick, $06, dDanceLowTom, $05, dDanceSnare, $22
	dc.b	dDanceCrash, dDanceMidTom, $05, dDanceHiTom, $06, dDanceKick, dDanceKick, $05, dDanceSnare, $0B, dDanceHiTom, $03
	dc.b	dDanceMidTom, $09, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B, dDanceCrash, $22, dDanceKick, $06
	dc.b	dDanceLowTom, $05, dDanceSnare, $22, dDanceCrash, dDanceMidTom, $05, dDanceHiTom, $06, dDanceKick, dDanceKick, $05
	dc.b	dDanceSnare, $0B, dDanceHiTom, $03, dDanceMidTom, $09, dDanceSnare, $05, dDanceSnare, $06, dDanceMidTom, dDanceLowTom
	dc.b	$05, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $0B, dDanceKick
	dc.b	$16, dDanceKick, $06, dDanceKick, dDanceSnare, $16, dDanceKick, $06, dDanceSnare, $05, dDanceKick, $0C
	dc.b	dDanceSnare, $05, dDanceSnare, $06, dDanceKick, $0B, dDanceCrash, $17, dDanceSnare, $16, dDanceKick, $0B
	dc.b	dDanceKick, $0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06, dDanceKick, dDanceSnare, $16, dDanceKick
	dc.b	$0B, dDanceKick, $0C, dDanceSnare, $16, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0B, dDanceKick
	dc.b	$0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06, dDanceKick, dDanceSnare, $16, dDanceKick, $06
	dc.b	dDanceSnare, $05, dDanceKick, $0C, dDanceSnare, $05, dDanceSnare, $06, dDanceKick, $0B, dDanceCrash, $17
	dc.b	dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06
	dc.b	dDanceKick, dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $16, dDanceKick, $17, dDanceSnare
	dc.b	$16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06, dDanceKick
	dc.b	dDanceSnare, $16, dDanceKick, $06, dDanceSnare, $05, dDanceKick, $0C, dDanceSnare, $05, dDanceSnare, $06
	dc.b	dDanceKick, $0B, dDanceCrash, $17, dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $0B
	dc.b	dDanceKick, $16, dDanceKick, $06, dDanceKick, dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare
	dc.b	$16, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $0B, dDanceKick
	dc.b	$16, dDanceKick, $06, dDanceKick, dDanceSnare, $16, dDanceKick, $06, dDanceSnare, $05, dDanceKick, $0C
	dc.b	dDanceSnare, $05, dDanceSnare, $06, dDanceKick, $0B, dDanceCrash, $17, dDanceSnare, $16, dDanceKick, $0B
	dc.b	dDanceKick, $0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06, dDanceKick, dDanceSnare, $16, dDanceKick
	dc.b	$0B, dDanceKick, $0C, dDanceSnare, $16, dDanceKick, $17, dDanceSnare, $16, dDanceKick, $0B, dDanceKick
	dc.b	$0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06, dDanceKick, dDanceSnare, $16, dDanceKick, $06
	dc.b	dDanceSnare, $05, dDanceKick, $0C, dDanceSnare, $05, dDanceSnare, $06, dDanceKick, $0B, dDanceCrash, $17
	dc.b	dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06
	dc.b	dDanceKick, dDanceSnare, $16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $16, dDanceKick, $17, dDanceSnare
	dc.b	$16, dDanceKick, $0B, dDanceKick, $0C, dDanceSnare, $0B, dDanceKick, $16, dDanceKick, $06, dDanceKick
	dc.b	dDanceSnare, $16, dDanceKick, $06, dDanceSnare, $05, dDanceKick, $0C, dDanceSnare, $05, dDanceSnare, $06
	dc.b	dDanceKick, $0B, dDanceCrash, $11, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06, dDanceCrash, $11
	dc.b	dDanceHiTom, $05, dDanceMidTom, $06, dDanceSnare, dDanceSnare, $05, dDanceSnare, $06, dDanceCrash, $16, dDanceSnare
	dc.b	$06, dDanceSnare, dDanceSnare, $0B, dDanceKick, $05, dDanceKick, $06, dDanceSnare, $0B, dDanceSnare, $0C
	dc.b	dDanceSnare, $05, dDanceSnare, $06, dDanceSnare, $05, dDanceSnare, $06, dDanceCrash, $2D, dDanceKick, dDanceKick
	dc.b	dDanceKick, dDanceCrash, $16, dDanceKick, $17, dDanceCrash, $16, dDanceKick, $17, dDanceCrash, $16, dDanceKick
	dc.b	$17, dDanceCrash, $16, dDanceKick, $17, dDanceCrash, $16, dDanceKick, $17, dDanceCrash, $16, dDanceKick
	dc.b	$17
	smpsJump            BGM_BadEnd_Jump00

BGM_BadEnd_Voices:
;	Voice $00
;	$08
;	$0A, $70, $30, $00, 	$1F, $1F, $5F, $5F, 	$12, $0E, $0A, $0A
;	$00, $04, $04, $03, 	$2F, $2F, $2F, $2F, 	$24, $2D, $13, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $01
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $03, $07, $00
	smpsVcCoarseFreq    $00, $00, $00, $0A
	smpsVcRateScale     $01, $01, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $0A, $0A, $0E, $12
	smpsVcDecayRate2    $03, $04, $04, $00
	smpsVcDecayLevel    $02, $02, $02, $02
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $13, $2D, $24

;	Voice $01
;	$3D
;	$11, $10, $72, $61, 	$12, $14, $53, $14, 	$04, $06, $06, $03
;	$00, $0F, $00, $00, 	$1F, $3F, $5F, $1F, 	$1A, $00, $00, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $06, $07, $01, $01
	smpsVcCoarseFreq    $01, $02, $00, $01
	smpsVcRateScale     $00, $01, $00, $00
	smpsVcAttackRate    $14, $13, $14, $12
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $06, $06, $04
	smpsVcDecayRate2    $00, $00, $0F, $00
	smpsVcDecayLevel    $01, $05, $03, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $00, $00, $1A

;	Voice $02
;	$28
;	$33, $53, $70, $30, 	$DF, $DC, $1F, $1F, 	$14, $05, $01, $01
;	$00, $01, $00, $1D, 	$11, $21, $10, $F8, 	$0E, $1B, $12, $00
	smpsVcAlgorithm     $00
	smpsVcFeedback      $05
	smpsVcUnusedBits    $00
	smpsVcDetune        $03, $07, $05, $03
	smpsVcCoarseFreq    $00, $00, $03, $03
	smpsVcRateScale     $00, $00, $03, $03
	smpsVcAttackRate    $1F, $1F, $1C, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $01, $01, $05, $14
	smpsVcDecayRate2    $1D, $00, $01, $00
	smpsVcDecayLevel    $0F, $01, $02, $01
	smpsVcReleaseRate   $08, $00, $01, $01
	smpsVcTotalLevel    $00, $12, $1B, $0E

;	Voice $03
;	$3A
;	$01, $07, $01, $01, 	$9C, $8E, $8D, $53, 	$0E, $0E, $0E, $03
;	$00, $00, $00, $00, 	$1F, $FF, $1F, $0F, 	$18, $28, $27, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $00, $00, $00, $00
	smpsVcCoarseFreq    $01, $01, $07, $01
	smpsVcRateScale     $01, $02, $02, $02
	smpsVcAttackRate    $13, $0D, $0E, $1C
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $03, $0E, $0E, $0E
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $00, $01, $0F, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $00, $27, $28, $18

;	Voice $04
;	$3A
;	$60, $66, $60, $61, 	$5F, $99, $5F, $1F, 	$0F, $10, $05, $0D
;	$07, $06, $06, $07, 	$2F, $4F, $1F, $5F, 	$21, $14, $28, $00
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
	smpsVcTotalLevel    $00, $28, $14, $21

;	Voice $05
;	$35
;	$71, $71, $63, $70, 	$1F, $1D, $18, $19, 	$00, $04, $02, $06
;	$00, $00, $00, $00, 	$00, $06, $15, $16, 	$1E, $00, $03, $00
	smpsVcAlgorithm     $05
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $06, $07, $07
	smpsVcCoarseFreq    $00, $03, $01, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $19, $18, $1D, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $06, $02, $04, $00
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $01, $01, $00, $00
	smpsVcReleaseRate   $06, $05, $06, $00
	smpsVcTotalLevel    $00, $03, $00, $1E

;	Voice $06
;	$34
;	$33, $01, $7E, $74, 	$5B, $9F, $5F, $1F, 	$04, $07, $07, $08
;	$00, $00, $00, $00, 	$F6, $F7, $E4, $F7, 	$23, $00, $29, $07
	smpsVcAlgorithm     $04
	smpsVcFeedback      $06
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $07, $00, $03
	smpsVcCoarseFreq    $04, $0E, $01, $03
	smpsVcRateScale     $00, $01, $02, $01
	smpsVcAttackRate    $1F, $1F, $1F, $1B
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $08, $07, $07, $04
	smpsVcDecayRate2    $00, $00, $00, $00
	smpsVcDecayLevel    $0F, $0E, $0F, $0F
	smpsVcReleaseRate   $07, $04, $07, $06
	smpsVcTotalLevel    $07, $29, $00, $23

;	Voice $07
;	$3A
;	$31, $7C, $03, $71, 	$53, $53, $52, $52, 	$04, $09, $04, $09
;	$00, $01, $03, $03, 	$17, $17, $17, $57, 	$25, $2F, $25, $00
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $00
	smpsVcDetune        $07, $00, $07, $03
	smpsVcCoarseFreq    $01, $03, $0C, $01
	smpsVcRateScale     $01, $01, $01, $01
	smpsVcAttackRate    $12, $12, $13, $13
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $09, $04, $09, $04
	smpsVcDecayRate2    $03, $03, $01, $00
	smpsVcDecayLevel    $05, $01, $01, $01
	smpsVcReleaseRate   $07, $07, $07, $07
	smpsVcTotalLevel    $00, $25, $2F, $25

