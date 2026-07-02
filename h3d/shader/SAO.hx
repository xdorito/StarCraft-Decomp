// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$SAO extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.fadeEnd__ = 0;
    this.fadeStart__ = 0;
    this.startFadeEnd__ = 0;
    this.startFadeStart__ = 0;
    this.invOrthoHeight__ = 0;
    this.fovTan__ = 0;
    this.screenRatio__ = new h3d.VectorImpl@664(0, 0, 0);
    this.cameraInverseViewProj__ = new h3d.MatrixImpl@649();
    this.cameraView__ = new h3d.MatrixImpl@649();
    this.bias__ = 0;
    this.intensity__ = 0;
    this.sampleRadius__ = 0;
    this.noiseScale__ = new h3d.VectorImpl@664(0, 0, 0);
    this.normalTextureChannel__ = [unknown enum variant];
    this.depthTextureChannel__ = [unknown enum variant];
    this.ORTHO__ = false;
    this.USE_SCALABLE_BIAS__ = false;
    this.USE_FADE__ = false;
    this.USE_START_FADE__ = false;
    this.useWorldUV__ = false;
    this.numSpiralTurns__ = 0;
    this.numSamples__ = 0;
    // __constructor__@6575
    __constructor__(this);
    this.constModified = true;
    this.numSamples__ = 20;
    this.sampleRadius__ = 1;
    this.intensity__ = 1;
    this.constModified = true;
    this.numSpiralTurns__ = 7;
    this.bias__ = 0.01;
    this.noiseScale__.x = 10;
    this.noiseScale__.y = 10;
    this.noiseScale__.z = 0;
    // genNoise@2889
    this.noiseTexture__ = genNoise(128);
    // set_wrap@2624
  }
}

