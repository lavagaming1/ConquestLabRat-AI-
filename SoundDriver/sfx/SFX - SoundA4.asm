SFX_SoundA4_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundA4_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $02

	smpsHeaderSFXChannel cPSG2, SFX_SoundA4_PSG2,	$F4, $00
	smpsHeaderSFXChannel cPSG3, SFX_SoundA4_PSG3,	$F4, $00

; PSG2 Data
SFX_SoundA4_PSG2:
	smpsPSGvoice        $00
	dc.b	nAs3, $01, nRst, nAs3, nRst, $03

SFX_SoundA4_Loop01:
	dc.b	nAs3, $01, nRst, $01
	smpsLoop            $00, $0B, SFX_SoundA4_Loop01
	smpsStop

; PSG3 Data
SFX_SoundA4_PSG3:
	smpsPSGvoice        $00
	dc.b	nRst, $01, nGs3, nRst, nGs3, nRst, $03

SFX_SoundA4_Loop00:
	dc.b	nGs3, $01, nRst, $01
	smpsLoop            $00, $0B, SFX_SoundA4_Loop00
	smpsStop

; Song seems to not use any FM voices
SFX_SoundA4_Voices:
