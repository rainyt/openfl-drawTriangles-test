package;

import openfl.text.TextField;
import openfl.events.Event;
import openfl.geom.ColorTransform;
import openfl.Vector;
import openfl.display.Sprite;

class Main extends Sprite {
	public function new() {
		super();

		// No Shader, No Uvs
		var sprite = new Sprite();
		sprite.graphics.beginFill(0xFF0000);
		sprite.graphics.drawTriangles(new Vector<Float>([0, 0, 100, 0, 0, 100]), new Vector([0, 1, 2]));
		sprite.graphics.endFill();
		// sprite.transform.colorTransform = new ColorTransform(0.3, 0, 0, 1, 0, 255, 0, 0);
		addChild(sprite);

		var label = new TextField();
		label.text = "DrawElements\nNo Shader\nNo Uvs";
		label.x = 0;
		label.y = 100;
		addChild(label);

		// No Uvs, No Indices
		var sprite = new Sprite();
		sprite.graphics.beginFill(0xFF0000);
		sprite.graphics.drawTriangles(new Vector<Float>([0, 0, 100, 0, 0, 100]));
		sprite.graphics.endFill();
		// sprite.transform.colorTransform = new ColorTransform(0.3, 0, 0, 1, 0, 255, 0, 0);
		sprite.x = 200;
		addChild(sprite);

		var label = new TextField();
		label.text = "DrawArrays\nNo Shader\nNo Uvs\nNo Indices";
		label.x = 200;
		label.y = 100;
		addChild(label);

		// Have Shader, No Uvs, Have Indices, DrawElements
		var customShader = new AttitudeShader();
		customShader.custom_color.value = [1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 1, 1, 0, 1];
		var sprite = new Sprite();
		sprite.graphics.beginShaderFill(customShader);
		sprite.graphics.drawTriangles(new Vector<Float>([0, 0, 100, 0, 0, 100, 100, 100]), new Vector([0, 1, 2, 1, 2, 3]));
		sprite.x = 400;
		addChild(sprite);

		var label = new TextField();
		label.text = "DrawElements\nHave Shader\nNo Uvs\nHave Indices";
		label.x = 400;
		label.y = 100;
		addChild(label);

		// Have Shader, No Uvs, Have Indices, DrawArrays
		var customShader = new AttitudeShader();
		customShader.custom_color.value = [
			1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0.5, 1, 0, 0, 0.5, 0, 0, 1, 0.5
		];
		var sprite = new Sprite();
		sprite.graphics.beginShaderFill(customShader);
		sprite.graphics.drawTriangles(new Vector<Float>([0, 0, 100, 0, 0, 100, 100, 100]), new Vector([0, 1, 2, 1, 2, 3]));
		sprite.x = 600;
		addChild(sprite);

		var label = new TextField();
		label.text = "DrawArrays\nHave Shader\nNo Uvs\nHave Indices";
		label.x = 600;
		label.y = 100;
		addChild(label);

		// Have Shader, No Uvs, No Indices, DrawArrays
		var customShader = new AttitudeShader();
		customShader.custom_color.value = [
			1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0.5, 1, 0, 0, 0.5, 0, 0, 1, 0.5
		];
		var sprite = new Sprite();
		sprite.graphics.beginShaderFill(customShader);
		sprite.graphics.drawTriangles(new Vector<Float>([0, 0, 100, 0, 0, 100, 100, 0, 0, 100, 100, 100]));
		sprite.x = 0;
		sprite.y = 200;
		addChild(sprite);

		var label = new TextField();
		label.text = "DrawArrays\nHave Shader\nNo Uvs\nNo Indices";
		label.x = 0;
		label.y = 300;
		addChild(label);

		// Have Shader, Have Uvs, Have Indices
		var customShader = new AttitudeShader();
		customShader.custom_color.value = [1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 1, 1, 0, 1];
		var sprite = new Sprite();
		sprite.graphics.beginShaderFill(customShader);
		sprite.graphics.drawTriangles(new Vector<Float>([0, 0, 100, 0, 0, 100, 100, 100]), new Vector([0, 1, 2, 1, 2, 3]),
			new Vector<Float>([0, 0, 1, 0, 0, 1]));
		sprite.x = 200;
		sprite.y = 200;
		addChild(sprite);

		var label = new TextField();
		label.text = "DrawElements\nHave Shader\nHave Uvs\nHave Indices";
		label.x = 200;
		label.y = 300;
		addChild(label);

		// Have Shader, Have Uvs, No Indices
		var customShader = new AttitudeShader();
		customShader.custom_color.value = [
			1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0.5, 1, 0, 0, 0.5, 0, 0, 1, 0.5
		];
		var sprite = new Sprite();
		sprite.graphics.beginShaderFill(customShader);
		sprite.graphics.drawTriangles(new Vector<Float>([0, 0, 100, 0, 0, 100, 100, 0, 0, 100, 100, 100]), null, new Vector<Float>([0, 0, 1, 0, 0, 1]));
		sprite.x = 400;
		sprite.y = 200;
		addChild(sprite);

		var label = new TextField();
		label.text = "DrawArrays\nHave Shader\nHave Uvs\nNo Indices";
		label.x = 400;
		label.y = 300;
		addChild(label);

		this.addEventListener(Event.ENTER_FRAME, onEnterFrame);
	}

	private function onEnterFrame(event:Event) {
		this.invalidate();
	}
}
