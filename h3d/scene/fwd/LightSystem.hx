// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.fwd.$LightSystem extends hl.Class {

  dynamic function __constructor__() {
    this.perPixelLighting = true;
    this.maxLightsPerObject = 6;
    // __constructor__@4296
    __constructor__(this);
    this.ambientLight = new h3d.VectorImpl@664(0.5, 0.5, 0.5);
    this.ambientShader = new h3d.shader.AmbientLight@23636();
    // set_additiveLighting@25682
  }
}

// <failed to decompile class h3d.scene.fwd.LightSystem>

static function <none>(_: Function, _: h3d.scene.Light, _: h3d.scene.Light): Int {
  return reg0(reg1, reg2);
}

