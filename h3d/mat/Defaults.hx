// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$Defaults extends hl.Class {
  var defaultKillAlphaThreshold: Float;
  var loadingTextureColor: Int;
  var shadowShader: hxsl.Shader;

  dynamic function makeVolumeDecal(): hxsl.Shader {
    return new h3d.shader.VolumeDecal@21698(bounds.xMax - bounds.xMin, bounds.yMax - bounds.yMin);
  }

  dynamic function get_shadowShader(): hxsl.Shader {
    var s = h3d.mat.$Defaults.shadowShader;
    if (s == null) {
      s = new h3d.shader.Shadow@22870();
      // set_shadowShader@29912
      // setPriority@3343
      h3d.mat.$Defaults.shadowShader.setPriority(-1);
    }
    return s;
  }

  dynamic function set_shadowShader(): hxsl.Shader {
    h3d.mat.$Defaults.shadowShader = s;
    return s;
  }
}

class h3d.mat.Defaults {
  static var defaultKillAlphaThreshold: Float;
  static var loadingTextureColor: Int;
  static var shadowShader: hxsl.Shader;

  static function makeVolumeDecal(bounds: h3d.col.Bounds): hxsl.Shader {
    return new h3d.shader.VolumeDecal@21698(bounds.xMax - bounds.xMin, bounds.yMax - bounds.yMin);
  }

  static function get_shadowShader(): hxsl.Shader {
    var s = h3d.mat.$Defaults.shadowShader;
    if (s == null) {
      s = new h3d.shader.Shadow@22870();
      // set_shadowShader@29912
      // setPriority@3343
      h3d.mat.$Defaults.shadowShader.setPriority(-1);
    }
    return s;
  }

  static function set_shadowShader(s: hxsl.Shader): hxsl.Shader {
    h3d.mat.$Defaults.shadowShader = s;
    return s;
  }
}

