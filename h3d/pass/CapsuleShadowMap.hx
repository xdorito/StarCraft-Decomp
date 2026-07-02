// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$CapsuleShadowMap extends hl.Class {

  dynamic function __constructor__(useWorldDist: h3d.scene.Light, _: Bool) {
    // __constructor__@30094
    __constructor__(this, light, useWorldDist);
    this.pshader = new h3d.shader.PointShadow@22966();
    this.shader = new h3d.shader.PointShadow@22966();
  }
}

class h3d.pass.CapsuleShadowMap extends h3d.pass.CubeShadowMap {
  var pshader: h3d.shader.PointShadow;

  static function __constructor__(light: h3d.pass.CapsuleShadowMap, useWorldDist: h3d.scene.Light, _: Bool) {
    // __constructor__@30094
    __constructor__(this, light, useWorldDist);
    this.pshader = new h3d.shader.PointShadow@22966();
    this.shader = new h3d.shader.PointShadow@22966();
  }

  function set_mode(_: other): other {
    this.pshader.constModified = true;
    if (m != [unknown enum variant]) {
    }
    if (this.enabled) {
    }
    this.pshader.enable__ = false;
    this.mode = m;
    return m;
  }

  function set_enabled(_: Bool): Bool {
    this.pshader.constModified = true;
    if (b) {
    }
    if (this.mode != [unknown enum variant]) {
    }
    this.pshader.enable__ = false;
    this.enabled = b;
    return b;
  }

  function getShadowTex(): h3d.mat.Texture {
    return this.pshader.shadowMap__;
  }

  function syncShader(_: h3d.mat.Texture) {
    if (texture == null) {
      // thrown@23
      throw thrown("assert")
    }
    var capsuleLight = this.light;
    this.pshader.shadowMap__ = texture;
    this.pshader.shadowBias__ = this.bias;
    this.pshader.shadowPower__ = this.power;
    // getAbsPos@3919
    new h3d.VectorImpl@664(0, 0, 0).x = this.light.getAbsPos()._41;
    new h3d.VectorImpl@664(0, 0, 0).y = this.light.getAbsPos()._42;
    new h3d.VectorImpl@664(0, 0, 0).z = this.light.getAbsPos()._43;
    this.pshader.lightPos__ = new h3d.VectorImpl@664(0, 0, 0);
    // get_range@28473
    this.pshader.zFar__ = capsuleLight.get_range() + capsuleLight.length;
    this.pshader.constModified = true;
    if (this.samplingKind == [unknown enum variant]) {
    }
    this.pshader.USE_ESM__ = false;
    this.pshader.shadowPower__ = this.power;
    this.pshader.constModified = true;
    if (this.samplingKind == [unknown enum variant]) {
    }
    this.pshader.USE_PCF__ = false;
    this.pshader.pcfScale__ = this.pcfScale / 100;
    this.pshader.constModified = true;
    this.pshader.pcfQuality__ = this.pcfQuality;
  }

  function createCollider(_: h3d.scene.Light): h3d.col.Collider {
    // getAbsPos@3919
    var absPos = light.getAbsPos();
    var capsuleLight = light;
    return new h3d.col.Sphere@953(absPos._41, absPos._42, absPos._43, [missing expr] + capsuleLight.length * 0.5);
  }

  function cull(col: h3d.col.Collider, _: h3d.col.Collider): Bool {
    var sphere = lightCollider;
    return col.<field3>(sphere);
  }

  function updateLightCameraNearFar(_: h3d.scene.Light) {
    var capsuleLight = light;
    // get_range@28473
    this.lightCamera.zFar = capsuleLight.get_range();
    this.lightCamera.zNear = capsuleLight.zNear;
  }
}

