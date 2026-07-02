// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$RenderContext extends hl.Class {
  var BUFFERING: Bool;

  dynamic function __constructor__(_: h2d.Scene) {
    this.renderZoneIndex = 0;
    // alloc_array@333
    // <none>@334
    this.renderZoneStack = <none>(alloc_array([missing expr], 0));
    this.currentCamera = null;
    this.tmpBounds = new h2d.col.Bounds@598();
    this.defaultSmooth = false;
    this.globalAlpha = 1;
    // __constructor__@3245
    __constructor__(this);
    this.scene = scene;
    this.bufPos = 0;
    this.output = new h3d.pass.OutputShader@906(null);
    this.pass = new h3d.mat.Pass@687("", null, null);
    // depth@3468
    this.pass.depth(true, [unknown enum variant], null);
    // set_culling@3494
    this.baseShader = new h3d.shader.Base2d@1083();
    // setPriority@3343
    this.baseShader.setPriority(100);
    this.baseShader.zValue__ = 0;
    this.baseShaderList = new hxsl.ShaderList@433(this.baseShader, null);
    // alloc_array@333
    // <none>@334
    this.targetsStack = <none>(alloc_array([missing expr], 0));
    this.targetsStackIndex = 0;
    // alloc_array@333
    // <none>@334
    this.cameraStack = <none>(alloc_array([missing expr], 0));
    this.cameraStackIndex = 0;
    // alloc_array@333
    // <none>@334
    this.filterStack = <none>(alloc_array([missing expr], 0));
    this.filterStackIndex = 0;
  }
}

// <failed to decompile class h2d.RenderContext>

