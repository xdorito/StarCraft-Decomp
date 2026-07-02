// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$View extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.idx = idx;
  }
}

class h3d.scene.$RenderContext extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Scene) {
    this.cameraFrustumUploaded = false;
    this.cameraFrustumBuffer = null;
    this.tmpComputeLink = new hxsl.ShaderList@433(null, null);
    this.currentView = new h3d.scene.View@903(0);
    this.numViews = 1;
    this.meshLodScale = 1;
    this.forcedScreenRatio = -1;
    // __constructor__@3245
    __constructor__(this);
    this.scene = scene;
    this.camera = new h3d.Camera@693(null, null, null, null, null, null);
    this.prevCamera = new h3d.Camera@693(null, null, null, null, null, null);
    this.renderResolutionWidth = this.engine.width;
    this.renderResolutionHeight = this.engine.height;
    this.cachedShaderList = [missing expr];
    this.cachedPassObjects = [missing expr];
  }
}

// <failed to decompile class h3d.scene.RenderContext>

class h3d.scene._RenderContext.$SharedGlobal extends hl.Class {

  dynamic function __constructor__(value: Int, _: Dynamic) {
    this.gid = gid;
    this.value = value;
  }
}

