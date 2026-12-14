SFX_SoundAB_Header:
	smpsHeaderStartSong 1, 1
	smpsHeaderVoice     SFX_SoundAB_Voices
	smpsHeaderTempoSFX  $01
	smpsHeaderChanSFX   $01

	smpsHeaderSFXChannel cPSG3, SFX_SoundAB_PSG3,	$00, $00

; PSG3 Data
SFX_SoundAB_PSG3:
	smpsPSGvoice        $00
	smpsPSGform         $E7
	dc.b	nMaxPSG, $03, nRst, $03, nMaxPSG, $01, smpsNoAttack

SFX_SoundAB_Loop00:
	dc.b	$01
	smpsPSGAlterVol     $01
	dc.b	smpsNoAttack
	smpsLoop            $00, $15, SFX_SoundAB_Loop00
	smpsStop

; Song seems to not use any FM voices
SFX_SoundAB_Voices:
