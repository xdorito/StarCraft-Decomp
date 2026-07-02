// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$Direct extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.camDot__ = 0;
    this.planetFactor__ = 0;
    // __constructor__@14582
    __constructor__(this);
  }
}

class gfx.$ProceduralLighting extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.irrPowerOnPlanetsShadows__ = 0;
    this.irrPowerOnPlanets__ = 0;
    this.starFlickerIntensity__ = 0;
    this.starFlickerSpeed__ = 0;
    this.starTiling__ = 0;
    this.starSharpness__ = 0;
    this.starIntensity__ = 0;
    this.starTriplanarSharpness__ = 0;
    this.backgroundIntensity__ = 0;
    this.decalsMats__ = new hl.types.ArrayObj@45();
    this.decalsParams__ = new hl.types.ArrayObj@45();
    this.ALWAYS_INSIDE_ATMOSPHERE__ = false;
    this.DECALS_COUNT__ = 0;
    this.HAS_DECALS__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

