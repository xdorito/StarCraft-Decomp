// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Scene3D extends h2d.Flow {
  var s2d: h2d.Scene;
  var s3d: h3d.scene.Scene;
  var deleteOnRemove: Bool;
  var backgroundColor: other;
  var events: hxd.SceneEvents;
  var renderTexture: h3d.mat.Texture;
  var prevScale: other;
  var prevWidth: Int;
  var prevHeight: Int;
  var bgModel: h3d.scene.Mesh;

  dynamic function onAfterReflow() {
    var tw = this.calculatedWidth;
    var th = this.calculatedHeight;
    if (1 > tw) {
      tw = 1;
    }
    if (1 > th) {
      th = 1;
    }
    if (100000 > tw) {
    }
    if (100000 <= th) {
      th = 10;
      tw = th;
    }
    if (this.renderTexture != null) {
      if (this.renderTexture.width == tw) {
      }
    }
    if (this.renderTexture.height != th) {
      if (this.renderTexture != null) {
        // dispose@2617
        this.renderTexture.dispose();
        // dispose@2617
        this.renderTexture.depthBuffer.dispose();
      }
      [missing expr][0] = [unknown enum variant];
      this.renderTexture = new h3d.mat.Texture@340(tw, th, [missing expr], null);
    }
    var pos = null;
    if (pos == null) {
      pos = new h2d.col.PointImpl@447(0, 0);
    }
    var sx = [missing expr].viewportScaleX;
    var sy = [missing expr].viewportScaleY;
    new dynobj@10325()["offsetX"] = pos.x * sx;
    new dynobj@10325()["offsetY"] = pos.y * sy;
    new dynobj@10325()["width"] = this.renderTexture.width * sx;
    new dynobj@10325()["height"] = this.renderTexture.height * sy;
    var scenePosition = new dynobj@10325();
    this.prevScale = [missing expr].scaleMode;
    this.prevWidth = [missing expr].width;
    this.prevHeight = [missing expr].height;
  }

  static function __constructor__(events: h2d.Scene3D, parent: hxd.SceneEvents, _: h2d.Object) {
    if (this.onAfterReflow == null) {
      // closure : onAfterReflow@15691
      this.onAfterReflow = this.onAfterReflow;
    }
    this.prevHeight = -1;
    this.prevWidth = -1;
    this.backgroundColor = null;
    this.deleteOnRemove = true;
    // set_events@15689
    this.s2d = new h2d.Scene@1077();
    this.s3d = new h3d.scene.Scene@899(null, null);
    // __constructor__@8355
    __constructor__(this, parent);
  }

  function set_events(_: hxd.SceneEvents): hxd.SceneEvents {
    if (this.events == ev) {
      return ev;
    }
    if (this.events != null) {
      if (this.s2d == null) {
      } else {
        if (this.s2d. == null) {
          this.s2d. = this.s2d;
        }
      }
      // removeScene@3063
      this.events.removeScene(this.s2d);
      if (this.s3d == null) {
      } else {
        if (this.s3d. == null) {
          this.s3d. = this.s3d;
        }
      }
      // removeScene@3063
      this.events.removeScene(this.s3d);
    }
    this.events = ev;
    if (this.events != null) {
      if (this.allocated) {
        if (this.s3d == null) {
        } else {
          if (this.s3d. == null) {
            this.s3d. = this.s3d;
          }
        }
        // addScene@3062
        this.events.addScene(this.s3d, 0);
        if (this.s2d == null) {
        } else {
          if (this.s2d. == null) {
            this.s2d. = this.s2d;
          }
        }
        // addScene@3062
        this.events.addScene(this.s2d, 0);
      }
    }
    return ev;
  }

  function onAdd() {
    // onAdd@3107
    this.onAdd();
    if (this.events != null) {
      if (this.s3d == null) {
      } else {
        if (this.s3d. == null) {
          this.s3d. = this.s3d;
        }
      }
      // addScene@3062
      this.events.addScene(this.s3d, 0);
      if (this.s2d == null) {
      } else {
        if (this.s2d. == null) {
          this.s2d. = this.s2d;
        }
      }
      // addScene@3062
      this.events.addScene(this.s2d, 0);
    }
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    if (!this.deleteOnRemove) {
      return;
    }
    if (this.events != null) {
      if (this.s3d == null) {
      } else {
        if (this.s3d. == null) {
          this.s3d. = this.s3d;
        }
      }
      // removeScene@3063
      this.events.removeScene(this.s3d);
      if (this.s2d == null) {
      } else {
        if (this.s2d. == null) {
          this.s2d. = this.s2d;
        }
      }
      // removeScene@3063
      this.events.removeScene(this.s2d);
    }
    // dispose@3973
    this.s3d.dispose();
    // dispose@3194
    this.s2d.dispose();
    if (this.renderTexture != null) {
      // dispose@2617
      this.renderTexture.depthBuffer.dispose();
      // dispose@2617
      this.renderTexture.dispose();
      this.renderTexture = null;
    }
  }

  function sync(_: h2d.RenderContext) {
    // getScene@3101
    var scene = this.getScene();
    if (scene.width == this.prevWidth) {
      if (scene.height == this.prevHeight) {
        // type_enum_eq@16377
      }
    }
    if (!type_enum_eq(scene.scaleMode, this.prevScale)) {
      // set_needReflow@8298
    }
    // sync@8329
    this.sync(ctx);
  }

  function draw(_: h2d.RenderContext) {
    // getCurrentRenderZone@3264
    var prevRZ = ctx.getCurrentRenderZone(null);
    ctx.hasRenderZone = false;
    // setRenderZone@2561
    setRenderZone(ctx.engine, null, null, null, null);
    // setOutputTarget@3982
    this.s3d.setOutputTarget(ctx.engine, this.renderTexture);
    // check@14
    var pbr = if (h3d.scene.pbr.$Renderer.check(this.s3d.renderer)) {
      this.s3d.renderer;
    } else {
      null;
    };
    if (pbr != null) {
      if (this.backgroundColor == null) {
        pbr.skyMode = "Hide";
        pbr.enableTransparency = false;
      } else {
        pbr.skyMode = "CustomColor";
        pbr.enableTransparency = true;
        pbr.props.skyColor = this.backgroundColor;
      }
    } else {
      if (this.backgroundColor != null) {
      }
      // clear@2560
      ctx.engine.clear(0, 1, 0);
    }
    // setElapsedTime@3976
    this.s3d.setElapsedTime(hxd.$Timer.dt);
    // render@3980
    this.s3d.render(ctx.engine);
    // render@3198
    this.s2d.render(ctx.engine);
    // setOutputTarget@3982
    this.s3d.setOutputTarget(null, null);
    if (prevRZ != null) {
      // setRZ@3266
      setRZ(ctx, prevRZ.xMin, prevRZ.yMin, prevRZ.xMax - prevRZ.xMin, prevRZ.yMax - prevRZ.yMin);
    }
    // initShaders@3251
    ctx.initShaders(ctx.baseShaderList);
    // setCurrent@3282
    ctx.setCurrent();
  }
}

class h2d.$Scene3D extends hl.Class {

  dynamic function __constructor__(parent: hxd.SceneEvents, _: h2d.Object) {
    if (this.onAfterReflow == null) {
      // closure : onAfterReflow@15691
      this.onAfterReflow = this.onAfterReflow;
    }
    this.prevHeight = -1;
    this.prevWidth = -1;
    this.backgroundColor = null;
    this.deleteOnRemove = true;
    // set_events@15689
    this.s2d = new h2d.Scene@1077();
    this.s3d = new h3d.scene.Scene@899(null, null);
    // __constructor__@8355
    __constructor__(this, parent);
  }
}

