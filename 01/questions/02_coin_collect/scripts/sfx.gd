extends Node
## 音效工具（已实现，给你直接用）
##
## 本题库不附带音频文件，所以这里用代码合成一个短促的"叮"。
## 用法：Sfx.beep(880.0)  —— 用 preload 拿到本脚本即可调静态方法。

const SAMPLE_RATE := 22050


## 生成一个带线性衰减包络的正弦短音
static func beep(freq: float = 880.0, duration: float = 0.09, volume: float = 0.5) -> AudioStreamWAV:
	var total := int(SAMPLE_RATE * duration)
	var data := PackedByteArray()
	data.resize(total * 2)
	for i in total:
		var t := float(i) / SAMPLE_RATE
		var env := 1.0 - float(i) / float(total)
		var v: float = sin(TAU * freq * t) * env * volume
		data.encode_s16(i * 2, int(clampf(v, -1.0, 1.0) * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = SAMPLE_RATE
	wav.stereo = false
	wav.data = data
	return wav
