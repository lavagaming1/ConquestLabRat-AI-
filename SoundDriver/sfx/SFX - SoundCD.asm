SFX_SoundCD_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundCD_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG3, SFX_SoundCD_PSG3,	$00, $00

; PSG3 Data
SFX_SoundCD_PSG3:
	dc.b	nAs4, $02
	smpsStop

; Song seems to not use any FM voices
SFX_SoundCD_Voices:
