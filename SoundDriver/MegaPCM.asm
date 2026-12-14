
; ===============================================================
; Mega PCM Driver Include File
; (c) 2012, Vladikcomper
; ===============================================================

; ---------------------------------------------------------------
; Variables used in DAC table
; ---------------------------------------------------------------

; flags
panLR	= $C0
panL	= $80
panR	= $40
pcm	= 0
dpcm	= 4
loop	= 2
pri	= 1

; ---------------------------------------------------------------
; Macros
; ---------------------------------------------------------------

z80word macro Value
	dc.w	((Value)&$FF)<<8|((Value)&$FF00)>>8
	endm

DAC_Entry macro Pitch,Offset,Flags
	dc.b	Flags			; 00h	- Flags
	dc.b	Pitch			; 01h	- Pitch
	dc.b	(Offset>>15)&$FF	; 02h	- Start Bank
	dc.b	(Offset_End>>15)&$FF	; 03h	- End Bank
	z80word	(Offset)|$8000		; 04h	- Start Offset (in Start bank)
	z80word	(Offset_End-1)|$8000	; 06h	- End Offset (in End bank)
	endm
	
IncludeDAC macro Name,Extension
Name:       label   *
    if ("Extension"="WAV")
        BINCLUDE    "SoundDriver/DAC/Name.Extension",$3A
    else
        BINCLUDE    "SoundDriver/DAC/Name.Extension"
    endif
Name_End:   label   *
    endm

; ---------------------------------------------------------------
; Driver's code
; ---------------------------------------------------------------

MegaPCM:
	BINCLUDE	"SoundDriver/MegaPCM.z80"

; ---------------------------------------------------------------
; DAC Samples Table
; ---------------------------------------------------------------

	DAC_Entry	$08, DanceKick, pcm		; $81	- Robi Kick
	DAC_Entry	$08, DanceSnare, pcm		; $82	- Robi Snare
	DAC_Entry	$08, DanceClap, pcm		; $83	- Robi Clap
	DAC_Entry	$03, DanceTom, pcm		; $84	- Robi Hi-Tom
	DAC_Entry	$06, DanceTom, pcm		; $85	- Robi Mid-Tom
	DAC_Entry	$08, DanceTom, pcm		; $86	- Robi Low-Tom
	DAC_Entry	$0C, DanceTom, pcm		; $87	- Robi Floor-Tom
	DAC_Entry	$08, DanceOHat, pcm		; $88	- Robi Open Hat
	DAC_Entry	$08, DanceCrash, pcm		; $89	- Robi Kick+Crash
	DAC_Entry	$12, Timpani, dpcm		; $8A	- Hi-Timpani
	DAC_Entry	$15, Timpani, dpcm		; $8B	- Mid-Timpani
	DAC_Entry	$1B, Timpani, dpcm		; $8C	- Mid-Low-Timpani
	DAC_Entry	$1D, Timpani, dpcm		; $8D	- Low-Timpani
	dc.l	0,0					; $8E	- <Free>
	dc.l	0,0					; $8F	- <Free>
	dc.l	0,0					; $90	- <Free>
	dc.l	0,0					; $91	- <Free>
	dc.l	0,0					; $92	- <Free>
	dc.l	0,0					; $93	- <Free>
	dc.l	0,0					; $94	- <Free>

MegaPCM_End:

; ---------------------------------------------------------------
; DAC Samples Files
; ---------------------------------------------------------------

	IncludeDAC	DanceKick, snd
	IncludeDAC	DanceSnare, snd
	IncludeDAC	Timpani, dpcm
	IncludeDAC	DanceTom, snd
	IncludeDAC	DanceClap, snd
	IncludeDAC	DanceOHat, snd
	IncludeDAC	DanceCrash, snd
	even

