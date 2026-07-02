// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$ScalableAO extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@6577
    __constructor__(this, new h3d.shader.SAO@23132(), null);
  }
}

class h3d.pass.ScalableAO extends h3d.pass.ScreenFx {

  static function __constructor__(_: h3d.pass.ScalableAO) {
    // __constructor__@6577
    __constructor__(this, new h3d.shader.SAO@23132(), null);
  }

  function apply(normalTexture: h3d.mat.Texture, camera: h3d.mat.Texture, _: h3d.Camera) {
    var oldFilter = depthTexture.filter;
    // set_filter@2623
    this.shader.constModified = true;
    this.shader.depthTexture__ = depthTexture;
    this.shader.constModified = true;
    this.shader.normalTexture__ = normalTexture;
    this.shader.cameraView__ = camera.mcam;
    // getInverseViewProj@4113
    this.shader.cameraInverseViewProj__ = camera.getInverseViewProj();
    // get_engine@6559
    // get_engine@6559
    this.shader.screenRatio__.x = this.get_engine().height / this.get_engine().width;
    this.shader.screenRatio__.y = 1;
    this.shader.screenRatio__.z = 0;
    // math_tan@16703
    this.shader.fovTan__ = 1 / 2 * math_tan(camera.fovY * $Math.PI / 180 * 0.5);
    this.shader.constModified = true;
    if (camera.orthoBounds != null) {
    }
    this.shader.ORTHO__ = false;
    if (this.shader.ORTHO__) {
      this.shader.invOrthoHeight__ = 1 / camera.orthoBounds.yMax - camera.orthoBounds.yMin;
    }
    // render@6564
    this.render();
    // set_filter@2623
  }
}

