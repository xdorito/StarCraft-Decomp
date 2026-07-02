// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$LightSystem extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.lightingShaders = <none>(alloc_array([missing expr], 0));
    this.forwardMode = false;
    // __constructor__@4296
    __constructor__(this);
    this.lightBuffer = new h3d.scene.pbr.LightBuffer@18518();
  }
}

class h3d.scene.pbr.LightSystem extends h3d.scene.LightSystem {
  var lightBuffer: h3d.scene.pbr.LightBuffer;
  var forwardMode: Bool;
  var lightingShaders: hl.types.ArrayObj;

  static function __constructor__(_: h3d.scene.pbr.LightSystem) {
    // alloc_array@333
    // <none>@334
    this.lightingShaders = <none>(alloc_array([missing expr], 0));
    this.forwardMode = false;
    // __constructor__@4296
    __constructor__(this);
    this.lightBuffer = new h3d.scene.pbr.LightBuffer@18518();
  }

  function computeLight(shaders: h3d.scene.Object, _: hxsl.ShaderList): hxsl.ShaderList {
    // check@14
    var light = if (h3d.scene.pbr.$Light.check(obj)) {
      obj;
    } else {
      null;
    };
    if (light != null) {
      // allocShaderList@4034
      shaders = this.ctx.allocShaderList(light.shader, shaders);
      if (light.shadows.shader != null) {
        if (light.shadows.mode != [unknown enum variant]) {
          // allocShaderList@4034
          shaders = this.ctx.allocShaderList(light.shadows.shader, shaders);
        }
      }
      while (this.lightingShaders.length > 0) {
        if (this.lightingShaders.length <= 0) {
          var s = null;
        }
        s = this.lightingShaders.array[0];
        0++;
        // allocShaderList@4034
        shaders = this.ctx.allocShaderList(s, shaders);
      }
    } else {
      if (this.forwardMode) {
        var found = false;
        while (shaders != null) {
          s = shaders.s;
          // check@14
          if (h3d.shader.pbr.$DefaultForward.check(s)) {
            var forward = s;
          }
          forward = null;
          if (forward != null) {
            // setBuffers@26514
            this.lightBuffer.setBuffers(forward);
            found = true;
            break;
          }
        }
        if (!found) {
          // allocShaderList@4034
          shaders = this.ctx.allocShaderList(this.lightBuffer.defaultForwardShader, reg7);
        }
      }
    }
    return shaders;
  }

  function drawShadows(passes: h3d.scene.pbr.Light, _: h3d.pass.PassList) {
    // setContext@4330
    light.shadows.setContext(this.ctx);
    light.shadows.ctx(passes, null);
    if (passes.discarded != null) {
      passes.lastDisc.next = passes.current;
      passes.current = passes.discarded;
      passes.lastDisc = null;
      passes.discarded = null;
    }
  }

  function drawScreenLights(lightPass: h3d.scene.Renderer, shadows: h3d.pass.ScreenFx, _: other) {
    shadows = if (shadows == null) {
      true;
    } else {
      shadows;
    };
    var plight = this.ctx.lights;
    while (plight != null) {
      // check@14
      if (h3d.scene.pbr.$Light.check(plight)) {
        var light = plight;
      }
      light = null;
      if (light != null) {
        if (light.primitive == null) {
          if (light.shadows.shader != null) {
            if (shadows) {
              // addShader@3472
            }
          }
          // addShader@3472
          while (this.lightingShaders.length > 0) {
            if (this.lightingShaders.length <= 0) {
              var s = null;
            }
            s = this.lightingShaders.array[0];
            0++;
            // addShader@3472
          }
          // render@6564
          lightPass.render();
          // removeShader@3476
          while (this.lightingShaders.length > 0) {
            if (this.lightingShaders.length <= 0) {
              s = null;
            }
            s = this.lightingShaders.array[0];
            0++;
            // removeShader@3476
          }
          if (light.shadows.shader != null) {
            // removeShader@3476
          }
        }
      }
      plight = plight.next;
    }
  }

  function dispose() {
    // dispose@26521
    this.lightBuffer.dispose();
  }
}

