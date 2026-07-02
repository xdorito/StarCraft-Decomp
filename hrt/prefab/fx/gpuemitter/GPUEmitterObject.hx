// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$ParticleShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.absPos__ = new h3d.MatrixImpl@649();
    this.localTransform__ = new h3d.MatrixImpl@649();
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.$GPUEmitterObject extends hl.Class {

  dynamic function __constructor__(primitive: other, materials: h3d.prim.MeshPrimitive, parent: hl.types.ArrayObj, _: h3d.scene.Object) {
    this.gameplayRate = 1;
    this.firstDispatch = true;
    this.rateAccumulation = 0;
    // alloc_array@333
    // <none>@334
    this.shaderParams = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.customAnimations = <none>(alloc_array([missing expr], 0));
    // __constructor__@6364
    __constructor__(this, primitive, null, parent);
    this.fxAnim = null;
    var p = parent;
    while (p != null) {
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(p)) {
      }
      this.fxAnim = null;
      if (this.fxAnim != null) {
        break;
      }
      p = p.parent;
    }
    // enableGpuUpdate@6308
    this.enableGpuUpdate();
    // enableStorageBuffer@6307
    this.enableStorageBuffer();
    if (materials != null) {
      this.materials = materials;
    }
    this.particleShader = new hrt.prefab.fx.gpuemitter.ParticleShader@14340();
    while (this.materials.length > 0) {
      if (this.materials.length <= 0) {
        var m = null;
      }
      m = this.materials.array[0];
      0++;
      // addShader@3472
      // set_castShadows@4571
    }
    this.data = data;
    this.name = "gpuemitter";
    this.spawnPass = new h3d.mat.Pass@687("spawn", null, null);
    // addShader@3472
    this.simulationPass = new h3d.mat.Pass@687("simulation", null, null);
    // addShader@3472
  }
}

class hrt.prefab.fx.gpuemitter.GPUEmitterObject extends h3d.scene.MeshBatch {
  var simulationPass: h3d.mat.Pass;
  var spawnPass: h3d.mat.Pass;
  var updateParamPass: h3d.mat.Pass;
  var data: other;
  var fxAnim: hrt.prefab.fx.FXAnimation;
  var customAnimations: hl.types.ArrayObj;
  var shaderParams: hl.types.ArrayObj;
  var paramTexture: h3d.mat.Texture;
  var particleBuffer: h3d.Buffer;
  var particleShader: hrt.prefab.fx.gpuemitter.ParticleShader;
  var particleCounter: h3d.GPUCounter;
  var prevModelViewSimulation: hrt.prefab.fx.gpuemitter.PreviousModelViewSimulation;
  var rateAccumulation: Float;
  var firstDispatch: Bool;
  var gameplayRate: Float;

  static function __constructor__(data: hrt.prefab.fx.gpuemitter.GPUEmitterObject, primitive: other, materials: h3d.prim.MeshPrimitive, parent: hl.types.ArrayObj, _: h3d.scene.Object) {
    this.gameplayRate = 1;
    this.firstDispatch = true;
    this.rateAccumulation = 0;
    // alloc_array@333
    // <none>@334
    this.shaderParams = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.customAnimations = <none>(alloc_array([missing expr], 0));
    // __constructor__@6364
    __constructor__(this, primitive, null, parent);
    this.fxAnim = null;
    var p = parent;
    while (p != null) {
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(p)) {
      }
      this.fxAnim = null;
      if (this.fxAnim != null) {
        break;
      }
      p = p.parent;
    }
    // enableGpuUpdate@6308
    this.enableGpuUpdate();
    // enableStorageBuffer@6307
    this.enableStorageBuffer();
    if (materials != null) {
      this.materials = materials;
    }
    this.particleShader = new hrt.prefab.fx.gpuemitter.ParticleShader@14340();
    while (this.materials.length > 0) {
      if (this.materials.length <= 0) {
        var m = null;
      }
      m = this.materials.array[0];
      0++;
      // addShader@3472
      // set_castShadows@4571
    }
    this.data = data;
    this.name = "gpuemitter";
    this.spawnPass = new h3d.mat.Pass@687("spawn", null, null);
    // addShader@3472
    this.simulationPass = new h3d.mat.Pass@687("simulation", null, null);
    // addShader@3472
  }

  function set_gameplayRate(_: Float): Float {
    this.gameplayRate = v;
    return v;
  }

  function bakeAnimations() {
    if (this.paramTexture != null) {
      // dispose@2617
      this.paramTexture.dispose();
    }
    var prec = 255;
    // alloc_array@333
    // <none>@334
    var data = <none>(alloc_array([missing expr], 0));
    while (this.customAnimations.length > 0) {
      if (this.customAnimations.length <= 0) {
        var anim = null;
      }
      anim = this.customAnimations.array[0];
      0++;
      // check@14
      if (hrt.prefab.fx.$ShaderAnimation.check(anim)) {
        var shaderAnimation = anim;
      }
      shaderAnimation = null;
      if (shaderAnimation == null) {
        continue;
      }
      while (shaderAnimation.params.length > 0) {
        if (shaderAnimation.params.length <= 0) {
          var p = null;
        }
        p = shaderAnimation.params.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        var values = alloc(<none>(alloc_array([missing expr], 0)), true);
        while (prec > 0) {
          var i = 0;
          i++;
          shaderAnimation.randValues(i / reg19);
          // push@559
        }
        // push@64
        if (this.updateParamPass == null) {
          this.updateParamPass = new h3d.mat.Pass@687("paramUpdate", null, null);
        }
        var shader = new hrt.prefab.fx.gpuemitter.UpdateParamShader@26536();
        // addShader@3472
        // push@64
      }
    }
    if (data.length > 0) {
      this.paramTexture = new h3d.mat.Texture@340(reg19, data.length, null, [unknown enum variant]);
      while (data.length > 0) {
        if (data.length <= 0) {
        }
        reg10++;
        var row = 0;
        var d = data.array[0];
        if (true) {
          while (reg19 > 0) {
            i = 0;
            i++;
          }
          break;
        }
        if (true) {
          while (reg25 > 0) {
            i = 0;
            i++;
          }
          break;
        }
        while (reg25 > 0) {
          i = 0;
          i++;
        }
      }
    }
  }

  function init() {
    var alloc = get();
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = new hxd.BufferInput@16981("speed", 3, 0);
    alloc_array([missing expr], 6)[1] = new hxd.BufferInput@16981("life", 1, 0);
    alloc_array([missing expr], 6)[2] = new hxd.BufferInput@16981("lifeTime", 1, 0);
    alloc_array([missing expr], 6)[3] = new hxd.BufferInput@16981("random", 1, 0);
    alloc_array([missing expr], 6)[4] = new hxd.BufferInput@16981("color", 1, 0);
    alloc_array([missing expr], 6)[5] = new hxd.BufferInput@16981("padding", 1, 0);
    // <none>@334
    // make@2726
    var particleBufferFormat = make(<none>(alloc_array([missing expr], 6)));
    if (this.particleBuffer == null) {
      var stride = particleBufferFormat.stride;
      // allocFloats@4510
      var floats = alloc.allocFloats(this.data.maxCount * stride);
      while (this.data.maxCount > 0) {
        var i = 0;
        i++;
        var l = random() * this.data.maxLifeTime - this.data.minLifeTime + this.data.minLifeTime;
        if (floats.length <= i * stride + 3) {
          // __expand@230
          floats.__expand(i * stride + 3);
        }
        floats.bytes[i * stride + 3 << 2] = l;
        if (floats.length <= i * stride + 4) {
          // __expand@230
          floats.__expand(i * stride + 4);
        }
        floats.bytes[i * stride + 4 << 2] = l;
        if (floats.length <= i * stride + 5) {
          // __expand@230
          floats.__expand(i * stride + 5);
        }
        floats.bytes[i * stride + 5 << 2] = random();
      }
      // ofFloats@4503
      this.particleBuffer = alloc.ofFloats(floats, particleBufferFormat, 3);
      this.particleCounter = new h3d.GPUCounter@11723(null);
      this.particleShader.constModified = true;
      this.particleShader.particleBuffer__ = this.particleBuffer;
    }
    // begin@6322
    var _ = 0;
    while (this.data.maxCount > _) {
      _++;
      // emitInstance@6329
      this.emitInstance();
    }
  }

  function createUpdateParamShader(): other {
    return {params: null, shader: null, size: null};
  }

  function dispatch(_: h3d.scene.RenderContext) {
    var p = this.dataPasses;
    // reset@5944
    this.particleCounter.reset();
    while (p != null) {
      // getShader@3478
      var baseSpawn = this.spawnPass.getShader(hrt.prefab.fx.gpuemitter.$BaseSpawn);
      baseSpawn.maxLifeTime__ = this.data.maxLifeTime;
      baseSpawn.minLifeTime__ = this.data.minLifeTime;
      baseSpawn.maxStartSpeed__ = this.data.maxStartSpeed;
      baseSpawn.minStartSpeed__ = this.data.minStartSpeed;
      baseSpawn.constModified = true;
      if (this.data.infinite) {
        if (this.firstDispatch) {
        }
      }
      baseSpawn.FORCED__ = false;
      baseSpawn.constModified = true;
      baseSpawn.INFINITE__ = this.data.infinite;
      if (this.data.rate > 0) {
        var r = this.data.rate * ctx.elapsedTime;
        // math_floor@619
        baseSpawn.rate__ = math_floor(r);
        if (baseSpawn.rate__ == 0) {
          // math_floor@619
          baseSpawn.rate__ = math_floor(this.rateAccumulation);
          if (baseSpawn.rate__ == 0) {
            this.rateAccumulation = this.rateAccumulation + r;
          }
          this.rateAccumulation = 0;
        }
        this.rateAccumulation = 0;
      }
      baseSpawn.rate__ = this.instanceCount;
      switch (this.data.speedMode.constructorIndex) {
        case 0:
          baseSpawn.constModified = true;
          baseSpawn.SPEED_NORMAL__ = true;
        case 1:
          baseSpawn.constModified = true;
          baseSpawn.SPEED_NORMAL__ = false;
      }
      // getShader@3478
      var baseSimulation = this.simulationPass.getShader(hrt.prefab.fx.gpuemitter.$BaseSimulation);
      baseSimulation.dtParam__ = ctx.elapsedTime;
      baseSimulation.maxSize__ = this.data.maxSize;
      baseSimulation.minSize__ = this.data.minSize;
      baseSimulation.constModified = true;
      baseSimulation.INFINITE__ = this.data.infinite;
      switch (this.data.align.constructorIndex) {
        case 0:
          baseSimulation.constModified = true;
          baseSimulation.FACE_CAM__ = true;
        case 1:
          baseSimulation.constModified = true;
          baseSimulation.FACE_CAM__ = false;
      }
      if (ctx.camera.directions == null) {
        ctx.camera.directions = new h3d.MatrixImpl@649();
      }
      if (ctx.camera.initFlag && 8 == 0) {
        // calcDirections@4116
        ctx.camera.calcDirections();
      }
      baseSimulation.cameraUp__.x = ctx.camera.directions._31;
      baseSimulation.cameraUp__.y = ctx.camera.directions._32;
      baseSimulation.cameraUp__.z = ctx.camera.directions._33;
      // math_floor@619
      baseSimulation.curCount__ = math_floor(this.instanceCount * this.gameplayRate);
      switch (this.data.mode.constructorIndex) {
        case 0:
          // getAbsPos@3919
          // load@4183
          baseSpawn.absPos__.load(this.getAbsPos());
          // identity@4147
          this.particleShader.absPos__.identity();
        case 1:
          // identity@4147
          baseSpawn.absPos__.identity();
          // getAbsPos@3919
          // load@4183
          this.particleShader.absPos__.load(this.getAbsPos());
        case 2:
          // identity@4147
          baseSpawn.absPos__.identity();
          // identity@4147
          this.particleShader.absPos__.identity();
          var camPos = ctx.camera.pos;
          var d = this.data.cameraModeDistance;
          var bounds.xMin = camPos.x - d * 0.5;
          var bounds.yMin = camPos.y - d * 0.5;
          var bounds.zMin = camPos.z - d * 0.5;
          bounds.xMin = 100000000000000000000;
          var bounds.xMax = -100000000000000000000;
          bounds.yMin = 100000000000000000000;
          var bounds.yMax = -100000000000000000000;
          bounds.zMin = 100000000000000000000;
          var bounds.zMax = -100000000000000000000;
          bounds.xMax = bounds.xMin + d;
          bounds.yMax = bounds.yMin + d;
          bounds.zMax = bounds.zMin + d;
          baseSimulation.boundsPos__.x = bounds.xMin;
          baseSimulation.boundsPos__.y = bounds.yMin;
          baseSimulation.boundsPos__.z = bounds.zMin;
          baseSimulation.boundsSize__.x = bounds.xMax - bounds.xMin;
          baseSimulation.boundsSize__.y = bounds.yMax - bounds.yMin;
          baseSimulation.boundsSize__.z = bounds.zMax - bounds.zMin;
          // getShader@3478
          var cubeSpawn = this.spawnPass.getShader(hrt.prefab.fx.gpuemitter.$CubeSpawnShader);
          if (cubeSpawn == null) {
            cubeSpawn = new hrt.prefab.fx.gpuemitter.CubeSpawnShader@26412();
            // addShader@3472
          }
          cubeSpawn.boundsMin__.x = bounds.xMin;
          cubeSpawn.boundsMin__.y = bounds.yMin;
          cubeSpawn.boundsMin__.z = bounds.zMin;
          cubeSpawn.boundsSize__.x = bounds.xMax - bounds.xMin;
          cubeSpawn.boundsSize__.y = bounds.yMax - bounds.yMin;
          cubeSpawn.boundsSize__.z = bounds.zMax - bounds.zMin;
      }
      baseSimulation.constModified = true;
      if (this.data.mode == [unknown enum variant]) {
      }
      baseSimulation.CAMERA_BOUNDS__ = false;
      var i = 0;
      while (p.buffers.length > 0) {
        if (p.buffers.length <= 0) {
          var b = null;
        }
        b = p.buffers.array[0];
        0++;
        if (b.vbuf == null) {
          continue;
        }
        while (this.spawnPass.shaders != this.spawnPass.parentShaders) {
          var s = this.spawnPass.shaders.s;
          // check@14
          if (hrt.prefab.fx.gpuemitter.$ComputeUtils.check(s)) {
            var computeUtils = s;
          }
          computeUtils = null;
          if (computeUtils != null) {
            computeUtils.<field8>(this);
          }
        }
        while (this.simulationPass.shaders != this.simulationPass.parentShaders) {
          s = this.simulationPass.shaders.s;
          // check@14
          if (hrt.prefab.fx.gpuemitter.$ComputeUtils.check(s)) {
            computeUtils = s;
          }
          computeUtils = null;
          if (computeUtils != null) {
            computeUtils.<field8>(this);
          }
        }
        baseSpawn.constModified = true;
        baseSpawn.batchBuffer__ = b;
        baseSpawn.constModified = true;
        baseSpawn.particleBuffer__ = this.particleBuffer;
        baseSpawn.atomic__ = this.particleCounter.buffer;
        baseSimulation.constModified = true;
        baseSimulation.batchBuffer__ = b;
        baseSimulation.constModified = true;
        baseSimulation.particleBuffer__ = this.particleBuffer;
        // getShader@3478
        s = this.simulationPass.getShader(hrt.prefab.fx.gpuemitter.$PreviousModelViewSimulation);
        // hasInput@2700
        if (b.format.hasInput("previousModelView", null)) {
          if (this.prevModelViewSimulation == null) {
            this.prevModelViewSimulation = new hrt.prefab.fx.gpuemitter.PreviousModelViewSimulation@14341();
          }
          if (s == null) {
            // addShader@3472
          }
          this.prevModelViewSimulation.constModified = true;
          this.prevModelViewSimulation.batchBuffer__ = b;
        }
        if (s != null) {
          // removeShader@3476
        }
        // computeList@4035
        ctx.computeList(this.spawnPass.shaders);
        // math_ceil@621
        var threadGroupX = math_ceil(this.instanceCount / 64);
        // computeDispatch@4037
        computeDispatch(ctx, null, threadGroupX, null, null, null);
        // computeList@4035
        ctx.computeList(this.simulationPass.shaders);
        // computeDispatch@4037
        computeDispatch(ctx, null, reg42, null, null, null);
        while (this.shaderParams.length > 0) {
          if (this.shaderParams.length <= 0) {
          }
          var row = 0;
          row++;
          p = this.shaderParams.array[0];
          p.shader.paramTexture__ = this.paramTexture;
          p.shader.batchBuffer__ = b;
          p.shader.constModified = true;
          p.shader.particleBuffer__ = this.particleBuffer;
          p.shader.stride__ = b.format.stride;
          p.shader.row__ = row + 0.5 / this.shaderParams.length;
          var pos = 0;
          i = new haxe.iterators.ArrayIterator@8845(b.format.inputs);
          while (i.hasNext()) {
            i = i.next();
            if (i.name == p.param.def.name) {
              break;
            }
            if (i.type == 9) {
            }
            pos = pos + i.type;
          }
          p.shader.pos__ = pos;
        }
        if (this.updateParamPass != null) {
          // computeList@4035
          ctx.computeList(this.updateParamPass.shaders);
          // computeDispatch@4037
          computeDispatch(ctx, null, reg64, null, null, null);
        }
        i = i + p.maxInstance;
      }
      p = p.next;
    }
    this.firstDispatch = false;
  }

  function sync(_: h3d.scene.RenderContext) {
    if (this.data.mode.constructorIndex == 2) {
      // set_autoCull@6386
      if (this.flags && 2048 != 0) {
      }
      if (true != false) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.flags = this.flags || 2048;
      if (this.x != ctx.camera.pos.x) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.x = ctx.camera.pos.x;
      if (this.y != ctx.camera.pos.y) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.y = ctx.camera.pos.y;
      if (this.z != ctx.camera.pos.z) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.z = ctx.camera.pos.z;
    } else {
      if (this.flags && 2048 != 0) {
      }
      if (false != false) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.flags = this.flags && 2048 ^ -1;
    }
    // sync@6332
    this.sync(ctx);
  }

  function emit(_: h3d.scene.RenderContext) {
    // dispatch@22427
    this.dispatch(ctx);
    // load@4183
    this.particleShader.localTransform__.load(this.data.trs);
    // emit@6338
    this.emit(ctx);
  }

  function onRemove() {
    // onRemove@6344
    this.onRemove();
    if (this.particleBuffer != null) {
      // dispose@2691
      this.particleBuffer.dispose();
      this.particleBuffer = null;
    }
    if (this.particleCounter != null) {
      // dispose@5940
      this.particleCounter.dispose();
      this.particleCounter = null;
    }
    if (this.paramTexture != null) {
      // dispose@2617
      this.paramTexture.dispose();
    }
    while (this.spawnPass.shaders != this.spawnPass.parentShaders) {
      var s = this.spawnPass.shaders.s;
      // check@14
      if (hrt.prefab.fx.gpuemitter.$ComputeUtils.check(s)) {
        var computeUtils = s;
      }
      computeUtils = null;
      if (computeUtils != null) {
        computeUtils.<field9>(this);
      }
    }
    while (this.simulationPass.shaders != this.simulationPass.parentShaders) {
      s = this.simulationPass.shaders.s;
      // check@14
      if (hrt.prefab.fx.gpuemitter.$ComputeUtils.check(s)) {
        computeUtils = s;
      }
      computeUtils = null;
      if (computeUtils != null) {
        computeUtils.<field9>(this);
      }
    }
  }
}

