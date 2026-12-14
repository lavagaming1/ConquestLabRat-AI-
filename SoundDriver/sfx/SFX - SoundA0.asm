SFX_SoundA0_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundA0_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG1, SFX_SoundA0_PSG1,	$F4, $00

; PSG1 Data
SFX_SoundA0_PSG1:
	smpsPSGvoice        $00
	dc.b	nF2, $05
	smpsModSet          $02, $01, $F8, $65
	dc.b	nAs2, $15
	smpsStop

; Song seems to not use any FM voices
SFX_SoundA0_Voices:
