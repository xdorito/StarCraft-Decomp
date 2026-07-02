// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$LightSystem extends hl.Class {

  dynamic function __constructor__() {
    this.drawPasses = 0;
  }
}

class h3d.scene.LightSystem {
  var drawPasses: Int;
  var shadowLight: h3d.scene.Light;
  var ctx: h3d.scene.RenderContext;

  static function __constructor__(_: h3d.scene.LightSystem) {
    this.drawPasses = 0;
  }

  function initGlobals(_: hxsl.Globals) {}

  function initLights(_: h3d.scene.RenderContext) {
    this.ctx = ctx;
    if (this.shadowLight != null) {
    }
    if (this.shadowLight.flags && 32 == 0) {
      var l = ctx.lights;
      while (l != null) {
        var dir = l.next(null);
        if (dir != null) {
          this.shadowLight = l;
          break;
        }
        l = l.next;
      }
    }
  }

  function computeLight(shaders: h3d.scene.Object, _: hxsl.ShaderList): hxsl.ShaderList {
    return shaders;
  }

  function dispose() {}
}

