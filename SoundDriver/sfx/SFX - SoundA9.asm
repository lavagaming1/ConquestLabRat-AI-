SFX_SoundA9_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundA9_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG2, SFX_SoundA9_PSG2,	$00, $00

; PSG2 Data
SFX_SoundA9_PSG2:
	smpsModSet          $01, $01, $E6, $35
	dc.b	nCs1, $06
	smpsStop

; Song seems to not use any FM voices
SFX_SoundA9_Voices:
