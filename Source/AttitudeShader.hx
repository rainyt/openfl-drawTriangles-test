import openfl.display.GraphicsShader;

class AttitudeShader extends GraphicsShader {
	@:glVertexSource("
	#pragma header
	attribute vec4 custom_color;
	varying vec4 custom_color_v;

	void main(void) {
		#pragma body
		custom_color_v = custom_color;
	}
	")
	@:glFragmentSource("
	#pragma header
	varying vec4 custom_color_v;

	void main(void) {
		#pragma body
		gl_FragColor = custom_color_v;
	}
	")
	public function new() {
		super();
	}
}
