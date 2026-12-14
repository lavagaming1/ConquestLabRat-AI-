SFX_SoundB6_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundB6_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG3, SFX_SoundB6_PSG3,	$00, $00

; PSG3 Data
SFX_SoundB6_PSG3:
	smpsModSet          $01, $01, $F0, $08
	smpsPSGform         $E7
	dc.b	nE5, $07

SFX_SoundB6_Loop00:
	dc.b	nMaxPSG, $01
	smpsPSGAlterVol     $01
	smpsLoop            $00, $0C, SFX_SoundB6_Loop00
	smpsStop

; Song seems to not use any FM voices
SFX_SoundB6_Voices:
