// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.Engine {
  var driver: h3d.impl.Driver;
  var mem: h3d.impl.MemoryManager;
  var hardware: Bool;
  var width: Int;
  var height: Int;
  var debug: Bool;
  var drawTriangles: Float;
  var drawCalls: Int;
  var dispatches: Int;
  var shaderSwitches: Int;
  var backgroundColor: other;
  var autoResize: Bool;
  var fullScreen: Bool;
  var realFps: Float;
  var lastTime: Float;
  var antiAlias: Int;
  var tmpVector: h3d.Vector4Impl;
  var window: hxd.Window;
  var targetTmp: h3d._Engine.TargetTmp;
  var targetStack: h3d._Engine.TargetTmp;
  var currentTargetTex: h3d.mat.Texture;
  var currentTargetLayer: Int;
  var currentTargetMip: Int;
  var currentDepthBinding: other;
  var needFlushTarget: Bool;
  var nullTexture: h3d.mat.Texture;
  var textureColorCache: haxe.ds.IntMap;
  var inRender: Bool;
  var ready: Bool;
  var resCache: haxe.ds.ObjectMap;
  static var SOFTWARE_DRIVER: Bool;
  static var ANTIALIASING: Int;
  static var CURRENT: h3d.Engine;

  dynamic function onResized() {}

  dynamic function onReady() {}

  dynamic function onContextLost() {}

  static function __constructor__(_: h3d.Engine) {
    if (this.onContextLost == null) {
      // closure : onContextLost@2542
      this.onContextLost = this.onContextLost;
    }
    if (this.onReady == null) {
      // closure : onReady@2543
      this.onReady = this.onReady;
    }
    if (this.onResized == null) {
      // closure : onResized@2546
      this.onResized = this.onResized;
    }
    this.resCache = new haxe.ds.ObjectMap@347();
    this.ready = false;
    this.inRender = false;
    this.textureColorCache = new haxe.ds.IntMap@344();
    this.tmpVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.backgroundColor = -16777216;
    this.hardware = !h3d.$Engine.SOFTWARE_DRIVER;
    this.antiAlias = h3d.$Engine.ANTIALIASING;
    this.autoResize = true;
    this.window = getInstance();
    this.realFps = getDefaultFrameRate();
    this.lastTime = sys_time();
    // closure : onWindowResize@2544
    this.driver = new h3d.impl.DX12Driver@11443();
  }

  static function getCurrent(): h3d.Engine {
    return h3d.$Engine.CURRENT;
  }

  function setDriver(_: h3d.impl.Driver) {
    this.driver = d;
    if (this.mem != null) {
      this.mem.driver = d;
    }
  }

  function setCurrent() {
    h3d.$Engine.CURRENT = this;
    // setCurrent@2996
    this.window.setCurrent();
  }

  function init() {
    // closure : onCreate@2541
    this.driver.<field10>(this.onCreate, !this.hardware);
  }

  function driverName(_: other): <none> {
    details = if (details == null) {
      false;
    } else {
      details;
    };
    return this.driver.<field9>(details);
  }

  function selectShader(_: hxsl.RuntimeShader) {
    if (this.needFlushTarget) {
      // doFlushTarget@2558
      this.doFlushTarget();
    }
    if (this.driver.<field12>(shader)) {
      this.shaderSwitches++;
      this.shaderSwitches = this.shaderSwitches;
    }
  }

  function selectMaterial(_: h3d.mat.Pass) {
    this.driver.<field13>(pass);
  }

  function uploadInstanceShaderBuffers(_: h3d.shader.Buffers) {
    this.driver.<field17>();
    this.driver.<field16>(buffers, 1);
    this.driver.<field16>(buffers, 2);
    this.driver.<field16>(buffers, 3);
  }

  function uploadShaderBuffers(which: h3d.shader.Buffers, _: Int) {
    this.driver.<field16>(buffers, which);
  }

  function selectBuffer(_: h3d.Buffer): Bool {
    if (buf.vbuf == null) {
      return false;
    }
    if (this.needFlushTarget) {
      // doFlushTarget@2558
      this.doFlushTarget();
    }
    this.driver.<field18>(buf);
    return true;
  }

  function renderTriBuffer(start: h3d.Buffer, max: other, _: other) {
    start = if (start == null) {
      0;
    } else {
      start;
    };
    max = if (max == null) {
      -1;
    } else {
      max;
    };
    // getTriIndexes@2673
    // renderBuffer@2536
    renderBuffer(this, b, this.mem.getTriIndexes(b.vertices), 3, start, max);
  }

  function renderQuadBuffer(start: h3d.Buffer, max: other, _: other) {
    start = if (start == null) {
      0;
    } else {
      start;
    };
    max = if (max == null) {
      -1;
    } else {
      max;
    };
    // getQuadIndexes@2674
    // renderBuffer@2536
    renderBuffer(this, b, this.mem.getQuadIndexes(b.vertices), 2, start, max);
  }

  function renderBuffer(indexes: h3d.Buffer, vertPerTri: h3d.Buffer, startTri: Int, drawTri: other, _: other) {
    startTri = if (startTri == null) {
      0;
    } else {
      startTri;
    };
    drawTri = if (drawTri == null) {
      -1;
    } else {
      drawTri;
    };
    if (indexes.vbuf == null) {
      return;
    }
    var ntri = b.vertices / vertPerTri;
    if (0 > drawTri) {
      drawTri = ntri - startTri;
    }
    if (0 <= startTri) {
      if (0 <= drawTri) {
      }
    }
    if (startTri + drawTri > ntri) {
      // thrown@23
      throw thrown("Invalid vertices count")
    }
    if (drawTri > 0) {
      // selectBuffer@2533
      if (this.selectBuffer(b)) {
        this.driver.<field20>(indexes, startTri * 3, drawTri);
        this.drawTriangles = this.drawTriangles + drawTri;
        this.drawCalls++;
        this.drawCalls = this.drawCalls;
      }
    }
  }

  function renderIndexed(indexes: h3d.Buffer, startTri: h3d.Buffer, drawTri: other, _: other) {
    startTri = if (startTri == null) {
      0;
    } else {
      startTri;
    };
    drawTri = if (drawTri == null) {
      -1;
    } else {
      drawTri;
    };
    if (indexes.vbuf == null) {
      return;
    }
    var maxTri = indexes.vertices / 3;
    if (0 > drawTri) {
      drawTri = maxTri - startTri;
    }
    if (drawTri > 0) {
      // selectBuffer@2533
      if (this.selectBuffer(b)) {
        this.driver.<field20>(indexes, startTri * 3, drawTri);
        this.drawTriangles = this.drawTriangles + drawTri;
        this.drawCalls++;
        this.drawCalls = this.drawCalls;
      }
    }
  }

  function renderMultiBuffers(buffers: hxd.MultiFormat, indexes: hl.types.ArrayObj, startTri: h3d.Buffer, drawTri: other, _: other) {
    startTri = if (startTri == null) {
      0;
    } else {
      startTri;
    };
    drawTri = if (drawTri == null) {
      -1;
    } else {
      drawTri;
    };
    var maxTri = indexes.vertices / 3;
    if (maxTri <= 0) {
      return;
    }
    if (this.needFlushTarget) {
      // doFlushTarget@2558
      this.doFlushTarget();
    }
    this.driver.<field19>(format, buffers);
    if (indexes.vbuf == null) {
      return;
    }
    if (0 > drawTri) {
      drawTri = maxTri - startTri;
    }
    if (drawTri > 0) {
      this.driver.<field20>(indexes, startTri * 3, drawTri);
      this.drawTriangles = this.drawTriangles + drawTri;
      this.drawCalls++;
      this.drawCalls = this.drawCalls;
    }
  }

  function renderInstanced(commands: h3d.Buffer, _: h3d.impl.InstanceBuffer) {
    if (indexes.vbuf == null) {
      return;
    }
    if (commands.commandCount > 0) {
      this.driver.<field21>(indexes, commands);
      this.drawTriangles = this.drawTriangles + commands.triCount;
      this.drawCalls++;
      this.drawCalls = this.drawCalls;
    }
  }

  function set_debug(_: Bool): Bool {
    this.debug = d;
    // setDebug@2785
    this.driver.setDebug(this.debug);
    return d;
  }

  function onCreate(_: Bool) {
    h3d.$Engine.CURRENT = this;
    // setCurrent@2996
    this.window.setCurrent();
    if (this.autoResize) {
      // get_width@2973
      this.width = this.window.get_width();
      // get_height@2974
      this.height = this.window.get_height();
    }
    if (disposed) {
      get().<field4>();
      // onContextLost@2685
      this.mem.onContextLost();
    } else {
      this.mem = new h3d.impl.MemoryManager@322(this.driver);
      // init@2670
      this.mem.init();
      [missing expr][0] = [unknown enum variant];
      this.nullTexture = new h3d.mat.Texture@340(0, 0, [missing expr], null);
    }
    this.hardware = this.driver.shaderCache([unknown enum variant]);
    if (disposed) {
      this.onContextLost();
    } else {
      this.onReady();
    }
    this.ready = true;
  }

  function onWindowResize() {
    if (this.autoResize) {
      if (!this.driver.<field2>()) {
        // get_width@2973
        var w = this.window.get_width();
        // get_height@2974
        var h = this.window.get_height();
        if (w == this.width) {
        }
        if (h != this.height) {
          // resize@2547
          this.resize(w, h);
        }
        this.onResized();
      }
    }
  }

  function set_fullScreen(_: Bool): Bool {
    this.fullScreen = v;
    if (this.mem != null) {
      // getValue@16502
      if (getValue([unknown enum variant])) {
        if (v) {
        }
        // set_displayMode@2986
      }
    }
    return v;
  }

  function resize(height: Int, _: Int) {
    if (32 > width) {
      width = 32;
    }
    if (32 > height) {
      height = 32;
    }
    this.width = width;
    this.height = height;
    if (!this.driver.<field2>()) {
      this.driver.<field11>(width, height);
    }
  }

  function begin(): Bool {
    if (this.driver.<field2>()) {
      return false;
    }
    this.inRender = true;
    this.drawTriangles = 0;
    this.shaderSwitches = 0;
    this.drawCalls = 0;
    this.dispatches = 0;
    this.targetStack = null;
    if (this.currentTargetTex != null) {
    }
    this.needFlushTarget = false;
    // beginFrame@2679
    this.mem.beginFrame();
    this.driver.<field3>(hxd.$Timer.frameCount);
    if (this.backgroundColor != null) {
      // clear@2560
      this.clear(this.backgroundColor, 1, 0);
    }
    return true;
  }

  function hasFeature(_: other): Bool {
    return this.driver.shaderCache(f);
  }

  function end() {
    this.inRender = false;
    // end@2784
    this.driver.end();
  }

  function getCurrentTarget(): h3d.mat.Texture {
    if (this.targetStack == null) {
      return null;
    }
    if (this.targetStack.t == this.nullTexture) {
      if (this.targetStack.textures.length <= 0) {
      }
      return this.targetStack.textures.array[0];
    }
    return this.targetStack.t;
  }

  function pushTarget(layer: h3d.mat.Texture, mipLevel: other, depthBinding: other, _: other) {
    layer = if (layer == null) {
      0;
    } else {
      layer;
    };
    mipLevel = if (mipLevel == null) {
      0;
    } else {
      mipLevel;
    };
    if (depthBinding == null) {
    }
    var c = this.targetTmp;
    if (c == null) {
      c = new h3d._Engine.TargetTmp@339(tex, this.targetStack, layer, mipLevel, [unknown enum variant]);
    } else {
      this.targetTmp = c.next;
    }
    this.targetStack = c;
  }

  function updateNeedFlush() {
    var t = this.targetStack;
    if (t == null) {
      if (this.currentTargetTex != null) {
      }
      this.needFlushTarget = false;
    } else {
      if (this.currentTargetTex == t.t) {
        if (this.currentTargetLayer == t.layer) {
          if (this.currentTargetMip == t.mipLevel) {
            if (t.textures == null) {
            }
          }
        }
      }
      if (this.currentDepthBinding == t.depthBinding) {
      }
      this.needFlushTarget = true;
    }
  }

  function pushTargets(depthBinding: hl.types.ArrayObj, _: other) {
    if (depthBinding == null) {
    }
    // pushTarget@2552
    pushTarget(this, this.nullTexture, null, null, [unknown enum variant]);
    this.targetStack.textures = textures;
    this.needFlushTarget = true;
  }

  function pushDepth(_: h3d.mat.Texture) {
    // pushTarget@2552
    pushTarget(this, depthBuffer, null, null, [unknown enum variant]);
  }

  function popTarget() {
    var c = this.targetStack;
    if (c == null) {
      // thrown@23
      throw thrown("popTarget() with no matching pushTarget()")
    }
    this.targetStack = c.next;
    // updateNeedFlush@2553
    this.updateNeedFlush();
    c.t = null;
    c.textures = null;
    c.next = this.targetTmp;
    this.targetTmp = c;
  }

  function flushTarget() {
    if (this.needFlushTarget) {
      // doFlushTarget@2558
      this.doFlushTarget();
    }
  }

  function doFlushTarget() {
    var t = this.targetStack;
    if (t == null) {
      this.driver.<field23>(null, null, null, null);
      this.currentTargetTex = null;
    } else {
      if (t.depthBinding == [unknown enum variant]) {
        this.driver.<field25>(t.t);
      } else {
        if (t.textures != null) {
          this.driver.<field24>(t.textures, t.depthBinding);
        } else {
          this.driver.<field23>(t.t, t.layer, t.mipLevel, t.depthBinding);
        }
      }
      this.currentTargetTex = t.t;
      this.currentTargetLayer = t.layer;
      this.currentTargetMip = t.mipLevel;
      this.currentDepthBinding = t.depthBinding;
    }
    this.needFlushTarget = false;
  }

  function clearF(depth: h3d.Vector4Impl, stencil: other, _: other) {
    if (this.needFlushTarget) {
      // doFlushTarget@2558
      this.doFlushTarget();
    }
    this.driver.<field5>(color, depth, stencil);
  }

  function clear(depth: other, stencil: other, _: other) {
    if (color != null) {
      this.tmpVector.x = color >> 16 && 255 / 255;
      this.tmpVector.y = color >> 8 && 255 / 255;
      this.tmpVector.z = color && 255 / 255;
      this.tmpVector.w = color >> 24 / 255;
    }
    if (this.needFlushTarget) {
      // doFlushTarget@2558
      this.doFlushTarget();
    }
    if (color == null) {
    }
    this.driver.<field5>(this.tmpVector, depth, stencil);
  }

  function setRenderZone(y: other, width: other, height: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    width = if (width == null) {
      -1;
    } else {
      width;
    };
    height = if (height == null) {
      -1;
    } else {
      height;
    };
    if (this.needFlushTarget) {
      // doFlushTarget@2558
      this.doFlushTarget();
    }
    this.driver.<field22>(x, y, width, height);
  }

  function render(_: other): Bool {
    // begin@2548
    if (!this.begin()) {
      return false;
    }
    // end@2550
    this.end();
    var delta = sys_time() - this.lastTime;
    this.lastTime = this.lastTime + delta;
    var curFps = 1 / delta;
    curFps = this.realFps * 2;
    curFps = this.realFps * 0.5;
    var f = delta / 0.5;
    f = 0.3;
    this.realFps = this.realFps * 1 - f + curFps * f;
    return true;
  }

  function setDepthClamp(_: Bool) {
    this.driver.<field26>(enabled);
  }

  function setDepthBias(slopeScaledBias: Float, _: Float) {
    this.driver.<field27>(depthBias, slopeScaledBias);
  }

  function dispose() {
    // dispose@2751
    this.driver.dispose();
    // closure : onWindowResize@2544
    // removeResizeEvent@2963
    this.window.removeResizeEvent(this.onWindowResize);
    if (this.mem != null) {
      // dispose@2686
      this.mem.dispose();
    }
  }

  function get_fps(): Float {
    // math_ceil@621
    return math_ceil(this.realFps * 100) / 100;
  }
}

class h3d._Engine.$TargetTmp extends hl.Class {

  dynamic function __constructor__(n: h3d.mat.Texture, l: h3d._Engine.TargetTmp, m: Int, db: Int, _: other) {
    this.t = t;
    this.next = n;
    this.layer = l;
    this.mipLevel = m;
    this.depthBinding = db;
  }
}

class h3d.$Engine extends hl.Class {
  var SOFTWARE_DRIVER: Bool;
  var ANTIALIASING: Int;
  var CURRENT: h3d.Engine;

  dynamic function __constructor__() {
    if (this.onContextLost == null) {
      // closure : onContextLost@2542
      this.onContextLost = this.onContextLost;
    }
    if (this.onReady == null) {
      // closure : onReady@2543
      this.onReady = this.onReady;
    }
    if (this.onResized == null) {
      // closure : onResized@2546
      this.onResized = this.onResized;
    }
    this.resCache = new haxe.ds.ObjectMap@347();
    this.ready = false;
    this.inRender = false;
    this.textureColorCache = new haxe.ds.IntMap@344();
    this.tmpVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.backgroundColor = -16777216;
    this.hardware = !h3d.$Engine.SOFTWARE_DRIVER;
    this.antiAlias = h3d.$Engine.ANTIALIASING;
    this.autoResize = true;
    this.window = getInstance();
    this.realFps = getDefaultFrameRate();
    this.lastTime = sys_time();
    // closure : onWindowResize@2544
    this.driver = new h3d.impl.DX12Driver@11443();
  }

  dynamic function getCurrent(): h3d.Engine {
    return h3d.$Engine.CURRENT;
  }
}

