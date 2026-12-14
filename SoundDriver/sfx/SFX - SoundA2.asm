SFX_SoundA2_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundA2_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG3, SFX_SoundA2_PSG3,	$00, $00

; PSG3 Data
SFX_SoundA2_PSG3:
	smpsModSet          $01, $01, $F0, $08
	smpsPSGform         $E7
	dc.b	nDs5, $04, nCs6, $04

SFX_SoundA2_Loop00:
	dc.b	nDs5, $01
	smpsPSGAlterVol     $01
	smpsLoop            $00, $06, SFX_SoundA2_Loop00
	smpsStop

; Song seems to not use any FM voices
SFX_SoundA2_Voices:
