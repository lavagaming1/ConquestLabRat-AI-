SFX_SoundB8_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundB8_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG3, SFX_SoundB8_PSG3,	$00, $00

; PSG3 Data
SFX_SoundB8_PSG3:
	smpsModSet          $01, $01, $F0, $08
	smpsPSGform         $E7
	dc.b	nDs4, $08

SFX_SoundB8_Loop00:
	dc.b	nB3, $02
	smpsPSGAlterVol     $01
	smpsLoop            $00, $03, SFX_SoundB8_Loop00
	smpsStop

; Song seems to not use any FM voices
SFX_SoundB8_Voices:
