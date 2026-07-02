// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$DefaultShadowMap extends hl.Class {

  dynamic function __constructor__(format: other, _: other) {
    size = if (size == null) {
      1024;
    } else {
      size;
    };
    if (format != null) {
      this.format = format;
    }
    // __constructor__@25642
    __constructor__(this, null);
    // set_size@9313
    this.color = new h3d.VectorImpl@664(0, 0, 0);
    // set_mode@25629
    // allocID@3732
    this.shadowMapId = allocID("shadow.map");
    // allocID@3732
    this.shadowProjId = allocID("shadow.proj");
    // allocID@3732
    this.shadowColorId = allocID("shadow.color");
    // allocID@3732
    this.shadowPowerId = allocID("shadow.power");
    // allocID@3732
    this.shadowBiasId = allocID("shadow.bias");
  }
}

class h3d.pass.DefaultShadowMap extends h3d.pass.DirShadowMap {
  var shadowMapId: Int;
  var shadowProjId: Int;
  var shadowColorId: Int;
  var shadowPowerId: Int;
  var shadowBiasId: Int;
  var color: h3d.VectorImpl;

  static function __constructor__(size: h3d.pass.DefaultShadowMap, format: other, _: other) {
    size = if (size == null) {
      1024;
    } else {
      size;
    };
    if (format != null) {
      this.format = format;
    }
    // __constructor__@25642
    __constructor__(this, null);
    // set_size@9313
    this.color = new h3d.VectorImpl@664(0, 0, 0);
    // set_mode@25629
    // allocID@3732
    this.shadowMapId = allocID("shadow.map");
    // allocID@3732
    this.shadowProjId = allocID("shadow.proj");
    // allocID@3732
    this.shadowColorId = allocID("shadow.color");
    // allocID@3732
    this.shadowPowerId = allocID("shadow.power");
    // allocID@3732
    this.shadowBiasId = allocID("shadow.bias");
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    // draw@25638
    this.draw(passes, sort);
    if (this.format == h3d.mat.$Texture.nativeFormat) {
    }
    // set@2579
    this.ctx.globals.map.set(this.shadowMapId, {channel: [unknown enum variant], texture: this.dshader.shadowMap__});
    // getShadowProj@9315
    // set@2579
    this.ctx.globals.map.set(this.shadowProjId, this.getShadowProj());
    // set@2579
    this.ctx.globals.map.set(this.shadowColorId, this.color);
    // set@2579
    this.ctx.globals.map.set(this.shadowPowerId, this.power);
    // set@2579
    this.ctx.globals.map.set(this.shadowBiasId, this.bias);
  }
}

