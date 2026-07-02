// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.Benchmark extends h2d.Graphics {
  var cachedStats: h3d.impl._Benchmark.StatsObject;
  var currentStats: h3d.impl._Benchmark.StatsObject;
  var cachedQueries: h3d.impl._Benchmark.QueryObject;
  var currentFrame: h3d.impl._Benchmark.QueryObject;
  var waitFrames: hl.types.ArrayObj;
  var engine: h3d.Engine;
  var stats: h3d.impl._Benchmark.StatsObject;
  var labels: hl.types.ArrayObj;
  var interact: h2d.Interactive;
  var estimateWait: Bool;
  var enable: Bool;
  var width: other;
  var height: Int;
  var textColor: Int;
  var colors: hl.types.ArrayBytes_Int;
  var font: h2d.Font;
  var recalTime: Float;
  var smoothTime: Float;
  var measureCpu: Bool;
  var displayTriangleCount: Bool;
  var measureCpuThread: sys.thread.Thread;
  var tip: h2d.Text;
  var tipCurrent: h3d.impl._Benchmark.StatsObject;
  var tipCurName: <none>;
  var curWidth: Int;
  var prevFrame: Float;
  var frameTime: Float;

  static function __constructor__(parent: h3d.impl.Benchmark, _: h2d.Object) {
    this.measureCpuThread = null;
    this.displayTriangleCount = true;
    this.measureCpu = false;
    this.smoothTime = 0.95;
    this.recalTime = 1000000000;
    this.colors = new hl.types.ArrayBytes_Int@28();
    this.textColor = 0;
    this.height = 16;
    this.estimateWait = false;
    // __constructor__@11121
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.waitFrames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.labels = <none>(alloc_array([missing expr], 0));
    this.engine = h3d.$Engine.CURRENT;
    this.interact = new h2d.Interactive@1075(0, 0, this, null);
    // closure : onMove@13097
    // closure : <none>@29857
    this.interact.onOut = this.<none>;
  }

  static function takeControl(app: hxd.App, s3d: h3d.scene.Scene) {
    if (s3d == null) {
      s3d = app.s3d;
    }
    var cur = getCurrentLoop();
    var prevInt = s3d.interactives;
    var prevScenes = app.sevents.scenes;
    // alloc_array@333
    if (s3d == null) {
    } else {
      if (s3d. == null) {
        s3d. = s3d;
      }
    }
    alloc_array([missing expr], 1)[0] = s3d;
    // <none>@334
    app.sevents.scenes = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    s3d.interactives = <none>(alloc_array([missing expr], 0));
    var camCtrl = new h3d.scene.OrbitCameraController@22554(null, s3d);
    var prevStates = new haxe.ds.ObjectMap@347();
    var frustum = s3d.camera.frustum;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = prevStates;
    // closure capture
    <construct0>().1 = frustum;
    // closure capture
    <construct0>().2 = getRec;
    // closure : <none>@29855
    if (getRec.length <= 0) {
      // __expand@84
      getRec.__expand(0);
    }
    getRec.array[0] = (obj: other, _: h3d.scene.Object) -> {
      if (reg1.cullingCollider != null) {
        if (reg1.flags && 4 != 0) {
        }
        // set@2567
        obj.0.set(reg1, {cul: reg1.cullingCollider, culled: false});
        if (reg1.flags && 4 == 0) {
        }
        if (reg1.cullingCollider.<field2>(obj.1, null)) {
        }
        if (true) {
          reg1.flags = reg1.flags || 4;
        } else {
          reg1.flags = reg1.flags && 4 ^ -1;
        }
        // set_cullingCollider@3855
      }
      while (reg1.children.length > 0) {
        reg12++;
        if (reg1.children.length <= 0) {
          var o = null;
        }
        o = reg1.children.array[0];
        if (obj.2.length <= 0) {
        }
        obj.2.array[0](o);
      }
    };
    if (getRec.length <= 0) {
    }
    getRec.array[0](s3d);
    s3d.ctx.debugCulling = true;
    // loadFromCamera@29835
    camCtrl.loadFromCamera(null);
    if (app.s2d != null) {
      // setElapsedTime@3195
      app.s2d.setElapsedTime(0);
    }
    if (app.s3d != null) {
      // setElapsedTime@3976
      app.s3d.setElapsedTime(0);
    }
    // closure : <none>@29856
    // setLoop@4902
    setLoop(app.<none>);
  }

  function set_enable(_: Bool): Bool {
    if (!e) {
      // cleanup@13094
      this.cleanup();
    }
    this.enable = e;
    return e;
  }

  function cleanup() {
    while (this.waitFrames.length > 0) {
      // pop@63
      var w = this.waitFrames.pop();
      while (w != null) {
        // dispose@13113
        w.dispose();
        w = w.next;
      }
    }
    while (this.cachedQueries != null) {
      // dispose@13113
      this.cachedQueries.dispose();
      this.cachedQueries = this.cachedQueries.next;
    }
    while (this.currentFrame != null) {
      // dispose@13113
      this.currentFrame.dispose();
      this.currentFrame = this.currentFrame.next;
    }
  }

  function clear() {
    // clear@11083
    this.clear();
    if (this.labels != null) {
      while (this.labels.length > 0) {
        if (this.labels.length <= 0) {
          var t = null;
        }
        t = this.labels.array[0];
        0++;
        if (t != null) {
          if (t.parent != null) {
            t.parent.visible(t);
          }
        }
      }
      // alloc_array@333
      // <none>@334
      this.labels = <none>(alloc_array([missing expr], 0));
    }
    if (this.interact != null) {
      this.interact.height = 0;
      this.interact.width = 0;
    }
  }

  function onRemove() {
    // onRemove@11082
    this.onRemove();
    // cleanup@13094
    this.cleanup();
  }

  function onMove(_: hxd.Event) {
    var s = this.currentStats;
    while (s != null) {
      break;
      s = s.next;
    }
    if (this.tip == null) {
      var fl = new h2d.Flow@1073(this);
      fl.posChanged = true;
      fl.y = -23;
      // fromColor@8485
      // set_backgroundTile@8342
      // set_padding@8301
      this.tip = new h2d.Text@1108(this.font, fl);
      this.tip.dropShadow = {alpha: 1, color: 0, dx: 0, dy: 1};
    }
    this.tipCurrent = s;
    if (s == null) {
    }
    this.tipCurName = s.name;
    // syncTip@13098
    this.syncTip(s);
  }

  function syncTip(_: h3d.impl._Benchmark.StatsObject) {
    if (s == null) {
      if (this.engine.drawCalls != 0) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
      }
      // __add__@21
      if (reg9 != 0) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
      }
      // __add__@21
      if (this.displayTriangleCount) {
        // fmt@18094
        // ftos@618
        // __alloc__@16
        // __add__@21
        // __add__@21
      }
    } else {
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // lpad@2504
      // __add__@21
      // __add__@21
      var t = s.name + "( " + s.time / 1000000 + "." + lpad("" + s.time / 10000 % 100, "0", 2) + " ms";
      if (this.measureCpuThread == null) {
        if (s.drawCalls != 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // __add__@21
        }
        // __add__@21
        if (s.dispatches != 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // __add__@21
        }
        // __add__@21
        // __add__@21
        t = t + " " + "" + "";
      }
      // __add__@21
      t = t + ")";
    }
    // get_textWidth@8396
    var tw = this.tip.get_textWidth() + 10;
    var tx = if (s == null) {
      this.curWidth;
    } else {
      s.xPos + s.xSize - tw * 0.5;
    };
    tx = this.curWidth - tw;
    tx = 0;
    this.tip.parent.posChanged = true;
    this.tip.parent.x = tx;
  }

  function begin(_: other) {
    withVisual = if (withVisual == null) {
      true;
    } else {
      withVisual;
    };
    if (!this.enable) {
      return;
    }
    var t0 = sys_time();
    var ft = t0 - this.prevFrame * 1000000000;
    this.frameTime = ft;
    this.frameTime = this.frameTime * this.smoothTime + ft * 1 - this.smoothTime;
    this.prevFrame = t0;
    if (this.currentFrame != null) {
      // end@13102
      this.end();
    }
    var changed = false;
    while (this.waitFrames.length > 0) {
      if (this.waitFrames.length <= 0) {
        var q = null;
      }
      q = this.waitFrames.array[0];
      if (this.measureCpuThread == null) {
        // isAvailable@13112
        if (!q.isAvailable()) {
          break;
        }
      }
      // shift@66
      var st = this.currentStats;
      while (st != null) {
        var n = st.next;
        st.next = this.cachedStats;
        this.cachedStats = st;
        st = n;
      }
      this.currentStats = null;
      var prev = null;
      var totalTime = 0;
      while (q != null) {
        if (!this.measureCpu) {
          // sync@13111
          q.sync();
        }
        if (prev != null) {
          var dt = prev.value - q.value;
          // allocStat@13103
          var s = this.allocStat(q.name, dt);
          totalTime = totalTime + dt;
          s.drawCalls = prev.drawCalls - q.drawCalls;
          if (0 > s.drawCalls) {
            s.drawCalls = 0;
          }
          s.dispatches = prev.dispatches - q.dispatches;
          if (0 > s.dispatches) {
            s.dispatches = 0;
          }
        }
        n = q.next;
        q.next = this.cachedQueries;
        this.cachedQueries = q;
        prev = q;
        q = n;
      }
      if (this.estimateWait) {
        var waitT = this.frameTime - totalTime;
        // get_vsync@2980
        if (getInstance().get_vsync()) {
          var vst = 1000000000 / getDefaultFrameRate() - totalTime;
          vst = waitT;
          // allocStat@13103
          s = this.allocStat("vsync", vst);
          s.drawCalls = 0;
          s.dispatches = 0;
          waitT = vst - vst;
        }
        if (this.measureCpu) {
        }
        // allocStat@13103
        s = this.allocStat("cpuwait", waitT);
        s.drawCalls = 0;
        s.dispatches = 0;
      }
      changed = true;
    }
    if (withVisual) {
      if (this.allocated) {
        if (this.visible) {
          // syncVisual@13100
          this.syncVisual();
        }
      }
    }
    // measure@13105
    this.measure("begin");
  }

  function syncVisual() {
    // getScene@3101
    var s2d = this.getScene();
    var old = this.labels;
    this.labels = null;
    // clear@13095
    this.clear();
    this.labels = old;
    var width = if (this.width == null) {
      s2d.width;
    } else {
      this.width;
    };
    this.curWidth = width;
    // beginFill@11089
    this.beginFill(0, 0.5);
    // drawRect@11096
    drawRect(this, 0, 0, width, this.height);
    this.interact.width = width;
    this.interact.height = this.height;
    var totalTime = 0;
    var s = this.currentStats;
    while (s != null) {
      totalTime = totalTime + s.time;
      s = s.next;
    }
    var space = 57;
    width = width - space;
    var count = 0;
    var xPos = 0;
    var curTime = 0;
    s = this.currentStats;
    while (s != null) {
      if (this.colors.length <= count) {
        var _this.x = 0;
        var _this.y = 0;
        var _this.z = 0;
        var m = new h3d.MatrixImpl@649();
        // identity@4147
        m.identity();
        // colorHue@4189
        m.colorHue(count);
        _this.x = 0.2;
        _this.y = 0.6;
        _this.z = 1;
        _this.x = _this.x * m._11 + _this.y * m._21 + _this.z * m._31 + m._41;
        _this.y = _this.x * m._12 + _this.y * m._22 + _this.z * m._32 + m._42;
        _this.z = _this.x * m._13 + _this.y * m._23 + _this.z * m._33 + m._43;
        // push@302
      }
      curTime = curTime + s.time;
      // math_ceil@621
      var xEnd = math_ceil(width * curTime / totalTime);
      var xSize = xEnd - xPos;
      if (this.colors.length <= count) {
      }
      // beginFill@11089
      this.beginFill(this.colors.bytes[count << 2], null);
      // drawRect@11096
      drawRect(this, xPos, 0, xSize, this.height);
      // allocLabel@13101
      var l = this.allocLabel(count);
      if (s.name.length * 6 > xSize) {
        // set_visible@3102
      }
      // set_visible@3102
      // get_textWidth@8396
      l.posChanged = true;
      l.x = xPos + xSize - l.get_textWidth() * 0.5;
      s.xPos = xPos;
      s.xSize = xSize;
      if (this.tipCurrent == s) {
        if (this.tipCurName == s.name) {
          // syncTip@13098
          this.syncTip(s);
        }
      }
      xPos = xEnd;
      count++;
      s = s.next;
    }
    if (this.tip != null) {
      if (this.tipCurrent == null) {
        // syncTip@13098
        this.syncTip(null);
      }
    }
    reg22++;
    // allocLabel@13101
    var time = this.allocLabel(count);
    time.posChanged = true;
    time.x = xPos + 3;
    time.posChanged = true;
    time.y = -1;
    // set_visible@3102
    var timeMs = totalTime / 1000000;
    var totalName = if (this.measureCpu) {
      "cpu";
    } else {
      "gpu";
    };
    if (this.measureCpuThread != null) {
      var n = this.measureCpuThread.name;
      if (n != null) {
        totalName = n;
      }
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    while (this.labels.length > reg22) {
      // pop@63
      if (this.labels.pop() != null) {
        if (this.labels.pop().parent != null) {
          this.labels.pop().parent.visible(this.labels.pop());
        }
      }
    }
  }

  function allocLabel(_: Int): h2d.Text {
    var l = if (this.labels.length <= index) {
      null;
    } else {
      this.labels.array[index];
    };
    if (l != null) {
      return l;
    }
    if (this.font == null) {
      this.font = get();
    }
    l = new h2d.Text@1108(this.font, this);
    if (this.labels.length <= index) {
      // __expand@84
      this.labels.__expand(index);
    }
    this.labels.array[index] = l;
    return l;
  }

  function end() {
    if (!this.enable) {
      return;
    }
    // measure@13105
    this.measure("end");
    // push@64
    this.currentFrame = null;
  }

  function allocStat(time: <none>, _: Float): h3d.impl._Benchmark.StatsObject {
    var s = this.cachedStats;
    if (s != null) {
      this.cachedStats = s.next;
    } else {
      s = new h3d.impl._Benchmark.StatsObject@2344();
    }
    var et = if (name == s.name) {
      -time - s.time;
    } else {
      time - s.time;
    };
    s.time = time;
    s.time = s.time * this.smoothTime + time * 1 - this.smoothTime;
    s.name = name;
    s.time = time;
    s.next = this.currentStats;
    this.currentStats = s;
    return s;
  }

  function allocQuery(): h3d.impl._Benchmark.QueryObject {
    var q = this.cachedQueries;
    if (q != null) {
      this.cachedQueries = q.next;
    } else {
      q = new h3d.impl._Benchmark.QueryObject@2345();
    }
    return q;
  }

  function measure(_: <none>) {
    if (!this.enable) {
      return;
    }
    if (this.currentFrame != null) {
      if (this.currentFrame.name == name) {
        return;
      }
    }
    if (this.measureCpuThread != null) {
      if (current() != this.measureCpuThread) {
        return;
      }
    }
    // allocQuery@13104
    var q = this.allocQuery();
    q.name = name;
    q.drawCalls = this.engine.drawCalls;
    q.dispatches = this.engine.dispatches;
    q.next = this.currentFrame;
    this.currentFrame = q;
    this.engine.driver.<field52>(q.q);
    if (this.measureCpu) {
      q.value = sys_time() * 1000000000;
    }
  }

  function getCurrentId(): <none> {
    if (this.currentFrame != null) {
      return this.currentFrame.name;
    }
    return null;
  }
}

class h3d.impl._Benchmark.QueryObject {
  var driver: h3d.impl.Driver;
  var q: h3d.impl.QueryData;
  var value: Float;
  var name: <none>;
  var drawCalls: Int;
  var dispatches: Int;
  var next: h3d.impl._Benchmark.QueryObject;

  static function __constructor__(_: h3d.impl._Benchmark.QueryObject) {
    this.driver = h3d.$Engine.CURRENT.driver;
    this.q = this.driver.<field49>([unknown enum variant]);
  }

  function sync() {
    this.value = this.driver.<field54>(this.q);
  }

  function isAvailable(): Bool {
    return this.driver.<field53>(this.q);
  }

  function dispose() {
    this.driver.<field50>(this.q);
    this.q = null;
  }
}

class h3d.impl.$Benchmark extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    this.measureCpuThread = null;
    this.displayTriangleCount = true;
    this.measureCpu = false;
    this.smoothTime = 0.95;
    this.recalTime = 1000000000;
    this.colors = new hl.types.ArrayBytes_Int@28();
    this.textColor = 0;
    this.height = 16;
    this.estimateWait = false;
    // __constructor__@11121
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.waitFrames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.labels = <none>(alloc_array([missing expr], 0));
    this.engine = h3d.$Engine.CURRENT;
    this.interact = new h2d.Interactive@1075(0, 0, this, null);
    // closure : onMove@13097
    // closure : <none>@29857
    this.interact.onOut = this.<none>;
  }

  dynamic function takeControl(s3d: h3d.scene.Scene) {
    if (s3d == null) {
      s3d = app.s3d;
    }
    var cur = getCurrentLoop();
    var prevInt = s3d.interactives;
    var prevScenes = app.sevents.scenes;
    // alloc_array@333
    if (s3d == null) {
    } else {
      if (s3d. == null) {
        s3d. = s3d;
      }
    }
    alloc_array([missing expr], 1)[0] = s3d;
    // <none>@334
    app.sevents.scenes = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    s3d.interactives = <none>(alloc_array([missing expr], 0));
    var camCtrl = new h3d.scene.OrbitCameraController@22554(null, s3d);
    var prevStates = new haxe.ds.ObjectMap@347();
    var frustum = s3d.camera.frustum;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = prevStates;
    // closure capture
    <construct0>().1 = frustum;
    // closure capture
    <construct0>().2 = getRec;
    // closure : <none>@29855
    if (getRec.length <= 0) {
      // __expand@84
      getRec.__expand(0);
    }
    getRec.array[0] = (obj: other, _: h3d.scene.Object) -> {
      if (reg1.cullingCollider != null) {
        if (reg1.flags && 4 != 0) {
        }
        // set@2567
        obj.0.set(reg1, {cul: reg1.cullingCollider, culled: false});
        if (reg1.flags && 4 == 0) {
        }
        if (reg1.cullingCollider.<field2>(obj.1, null)) {
        }
        if (true) {
          reg1.flags = reg1.flags || 4;
        } else {
          reg1.flags = reg1.flags && 4 ^ -1;
        }
        // set_cullingCollider@3855
      }
      while (reg1.children.length > 0) {
        reg12++;
        if (reg1.children.length <= 0) {
          var o = null;
        }
        o = reg1.children.array[0];
        if (obj.2.length <= 0) {
        }
        obj.2.array[0](o);
      }
    };
    if (getRec.length <= 0) {
    }
    getRec.array[0](s3d);
    s3d.ctx.debugCulling = true;
    // loadFromCamera@29835
    camCtrl.loadFromCamera(null);
    if (app.s2d != null) {
      // setElapsedTime@3195
      app.s2d.setElapsedTime(0);
    }
    if (app.s3d != null) {
      // setElapsedTime@3976
      app.s3d.setElapsedTime(0);
    }
    // closure : <none>@29856
    // setLoop@4902
    setLoop(app.<none>);
  }
}

class h3d.impl._Benchmark.$StatsObject extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl._Benchmark.$QueryObject extends hl.Class {

  dynamic function __constructor__() {
    this.driver = h3d.$Engine.CURRENT.driver;
    this.q = this.driver.<field49>([unknown enum variant]);
  }
}

static function <none>(obj: other, _: h3d.scene.Object) {
  if (reg1.cullingCollider != null) {
    if (reg1.flags && 4 != 0) {
    }
    // set@2567
    obj.0.set(reg1, {cul: reg1.cullingCollider, culled: false});
    if (reg1.flags && 4 == 0) {
    }
    if (reg1.cullingCollider.<field2>(obj.1, null)) {
    }
    if (true) {
      reg1.flags = reg1.flags || 4;
    } else {
      reg1.flags = reg1.flags && 4 ^ -1;
    }
    // set_cullingCollider@3855
  }
  while (reg1.children.length > 0) {
    reg12++;
    if (reg1.children.length <= 0) {
      var o = null;
    }
    o = reg1.children.array[0];
    if (obj.2.length <= 0) {
    }
    obj.2.array[0](o);
  }
}

static function <none>(_: hxd.App) {
  // checkEvents@3069
  reg0.sevents.checkEvents();
  if (reg0 == null) {
  } else {
    if (reg0. == null) {
      reg0. = reg0;
    }
  }
  // render@2562
}

static function <none>(_: h3d.impl.Benchmark, _: hxd.Event) {
  if (_.tip == null) {
    return;
  }
  if (_.tip.parent != null) {
    if (_.tip.parent.parent != null) {
      _.tip.parent.parent.visible(_.tip.parent);
    }
  }
  _.tip = null;
  _.tipCurrent = null;
}

