SFX_SoundB7_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundB7_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cFM5, SFX_SoundB7_FM5,	$00, $00

; FM5 Data
SFX_SoundB7_FM5:
	smpsSetvoice        $00
	smpsModSet          $01, $01, $20, $08

SFX_SoundB7_Loop00:
	dc.b	nAs0, $0A
	smpsLoop            $00, $08, SFX_SoundB7_Loop00

SFX_SoundB7_Loop01:
	dc.b	nAs0, $10
	smpsAlterVol        $03
	smpsLoop            $00, $09, SFX_SoundB7_Loop01
	smpsStop

SFX_SoundB7_Voices:
;	Voice $00
;	$FA
;	$21, $30, $10, $32, 	$1F, $1F, $1F, $1F, 	$05, $18, $09, $02
;	$06, $0F, $06, $02, 	$1F, $2F, $4F, $2F, 	$0F, $1A, $0E, $80
	smpsVcAlgorithm     $02
	smpsVcFeedback      $07
	smpsVcUnusedBits    $03
	smpsVcDetune        $03, $01, $03, $02
	smpsVcCoarseFreq    $02, $00, $00, $01
	smpsVcRateScale     $00, $00, $00, $00
	smpsVcAttackRate    $1F, $1F, $1F, $1F
	smpsVcAmpMod        $00, $00, $00, $00
	smpsVcDecayRate1    $02, $09, $18, $05
	smpsVcDecayRate2    $02, $06, $0F, $06
	smpsVcDecayLevel    $02, $04, $02, $01
	smpsVcReleaseRate   $0F, $0F, $0F, $0F
	smpsVcTotalLevel    $80, $0E, $1A, $0F

