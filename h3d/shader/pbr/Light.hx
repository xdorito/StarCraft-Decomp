// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$LightEvaluation extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class h3d.shader.pbr.$Light extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.occlusionFactor__ = 0;
    this.lightColor__ = new h3d.VectorImpl@664(0.5, 0.5, 0.5);
    // __constructor__@9276
    __constructor__(this);
  }
}

class h3d.shader.pbr.$DirLight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.lightDir__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@9286
    __constructor__(this);
  }
}

class h3d.shader.pbr.$PointLight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.pointSize__ = 0;
    this.invLightRange4__ = 0;
    this.lightPos__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@9286
    __constructor__(this);
  }
}

class h3d.shader.pbr.$Performance extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.maxLights__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class h3d.shader.pbr.$CapsuleLight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.left__ = new h3d.VectorImpl@664(0, 0, 0);
    this.halfLength__ = 0;
    this.invRange4__ = 0;
    this.radius__ = 0;
    this.lightPos__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@9286
    __constructor__(this);
  }
}

class h3d.shader.pbr.$RectangleLight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.invLightRange4__ = 0;
    this.range__ = 0;
    this.horizontalFallOff__ = 0;
    this.verticalFallOff__ = 0;
    this.verticalAngle__ = 0;
    this.horizontalAngle__ = 0;
    this.height__ = 0;
    this.width__ = 0;
    this.p3__ = new h3d.VectorImpl@664(0, 0, 0);
    this.p2__ = new h3d.VectorImpl@664(0, 0, 0);
    this.p1__ = new h3d.VectorImpl@664(0, 0, 0);
    this.p0__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightPos__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightDir__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@9286
    __constructor__(this);
  }
}

