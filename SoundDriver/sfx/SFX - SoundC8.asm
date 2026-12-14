SFX_SoundC8_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundC8_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG3, SFX_SoundC8_PSG3,	$00, $00

; PSG3 Data
SFX_SoundC8_PSG3:
	smpsPSGvoice        $00
	smpsPSGform         $E7
	dc.b	nD3, $25
	smpsStop

; Song seems to not use any FM voices
SFX_SoundC8_Voices:
