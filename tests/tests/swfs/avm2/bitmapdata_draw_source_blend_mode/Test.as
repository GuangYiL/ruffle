package {
import flash.display.*;

public class Test extends MovieClip {
    public function Test() {
        // BitmapData.draw draws the content of its source. The blend mode of
        // the source object itself is ignored - only the blend modes of its
        // children and the blendMode argument of draw apply.
        var source:Sprite = new Sprite();
        source.graphics.beginFill(0x224466);
        source.graphics.drawRect(0, 0, 50, 50);
        source.graphics.endFill();

        var modes:Array = ["normal", "layer", "multiply", "screen", "lighten", "darken",
            "difference", "add", "subtract", "invert", "alpha", "erase", "overlay", "hardlight"];

        trace("mode: transparent, opaque");
        for each (var mode:String in modes) {
            source.blendMode = mode;

            var transparentData:BitmapData = new BitmapData(50, 50, true, 0);
            transparentData.draw(source);

            var opaqueData:BitmapData = new BitmapData(50, 50, true, 0xFF808080);
            opaqueData.draw(source);

            trace(mode + ": " + transparentData.getPixel32(10, 10).toString(16) + ", "
                + opaqueData.getPixel32(10, 10).toString(16));
        }

        // The blend modes of the source's children still apply.
        var container:Sprite = new Sprite();

        var red:Sprite = new Sprite();
        red.graphics.beginFill(0xFF0000);
        red.graphics.drawRect(0, 0, 50, 50);
        red.graphics.endFill();
        container.addChild(red);

        var green:Sprite = new Sprite();
        green.graphics.beginFill(0x00FF00);
        green.graphics.drawRect(0, 0, 25, 50);
        green.graphics.endFill();
        green.blendMode = BlendMode.ADD;
        container.addChild(green);

        trace("mode: added child, plain child");
        for each (mode in ["normal", "layer", "alpha"]) {
            container.blendMode = mode;

            var childData:BitmapData = new BitmapData(50, 50, true, 0);
            childData.draw(container);

            trace(mode + ": " + childData.getPixel32(10, 10).toString(16) + ", "
                + childData.getPixel32(40, 10).toString(16));
        }

        // The blendMode argument of draw is applied in place of the source's blend mode.
        var blendedData:BitmapData = new BitmapData(50, 50, true, 0xFF808080);
        source.blendMode = BlendMode.ALPHA;
        blendedData.draw(source, null, null, "multiply");
        trace("drawn with multiply: " + blendedData.getPixel32(10, 10).toString(16));
    }
}
}
