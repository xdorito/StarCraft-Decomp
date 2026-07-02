// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.$FrameDataImpl extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.max = max;
    // alloc_bytes@14396
    // allocF64@57
    this.arr = allocF64(alloc_bytes(0), 0);
    // resize@185
    this.arr.resize(max);
    this.head = 0;
    this.tail = 0;
    this.full = false;
  }
}

class shiro.debug.$FpsGraph extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.gpuPendingQueries = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.gpuFreeQueryPool = <none>(alloc_array([missing expr], 0));
    this.pendingCount = 0;
    this.localFpsMax = $Math.NEGATIVE_INFINITY;
    this.globalFpsMax = $Math.NEGATIVE_INFINITY;
    this.globalFpsMin = $Math.POSITIVE_INFINITY;
    this.maxDtMs = 50;
    this.maxFps = 90;
    this.maxFrameCount = 200;
    this.height = 180;
    this.width = 400;
    this.showCpu = true;
    this.showGpu = true;
    this.parent = parent;
    this.xscale = this.width / this.maxFrameCount;
    this.yscaleFps = this.height / this.maxFps;
    this.yscaleDtMs = this.height / this.maxDtMs;
    this.root = new h2d.Flow@1073(parent);
    // set_layout@8287
    // check@14
    var pflow = if (h2d.$Flow.check(parent)) {
      parent;
    } else {
      null;
    };
    if (pflow != null) {
      // getProperties@8284
      // set_isAbsolute@11079
    }
    this.graph = new h2d.Graphics@1092(this.root);
    this.graph.bevel = 0;
    this.textFps = new h2d.Text@1108(get(), this.root);
    // getProperties@8284
    // set_isAbsolute@11079
    this.textDt = new h2d.Text@1108(get(), this.root);
    // getProperties@8284
    // set_isAbsolute@11079
    // _hx_new@41284
    this.globalFpsData = _hx_new(this.maxFrameCount);
    // _hx_new@41284
    this.cpuDtMsData = _hx_new(this.maxFrameCount);
    this.driver = h3d.$Engine.CURRENT.driver;
    // _hx_new@41284
    this.gpuFpsData = _hx_new(this.maxFrameCount);
  }
}

class shiro.debug._FpsGraph.$FrameData_Impl_ extends hl.Class {

  dynamic function get(index: Int): Float {
    if (this.max <= this.tail + index) {
    }
    if (this.arr.length <= this.tail + index - this.max) {
    }
    return this.arr.bytes[this.tail + index - this.max << 3];
  }

  dynamic function _hx_new(): shiro.debug.FrameDataImpl {
    return new shiro.debug.FrameDataImpl@9731(max);
  }
}

class shiro.debug.FrameDataImpl {
  var arr: hl.types.ArrayBytes_Float;
  var max: Int;
  var head: Int;
  var tail: Int;
  var full: Bool;
  var length: Int;

  static function __constructor__(max: shiro.debug.FrameDataImpl, _: Int) {
    this.max = max;
    // alloc_bytes@14396
    // allocF64@57
    this.arr = allocF64(alloc_bytes(0), 0);
    // resize@185
    this.arr.resize(max);
    this.head = 0;
    this.tail = 0;
    this.full = false;
  }

  function get_length(): Int {
    if (this.full) {
      return this.max;
    }
    if (this.tail <= this.head) {
      return this.head - this.tail;
    }
    return this.max + this.head - this.tail;
  }

  function push(_: Float) {
    if (this.arr.length <= this.head) {
      // __expand@196
      this.arr.__expand(this.head);
    }
    this.arr.bytes[this.head << 3] = v;
    this.head++;
    if (this.head == this.max) {
    }
    this.head = 0;
    if (this.full) {
      this.tail++;
      if (this.tail == this.max) {
      }
      this.tail = 0;
    }
    if (!this.full) {
      if (this.head == this.tail) {
      }
      this.full = false;
    }
  }

  function incIndex(_: Int): Int {
    index++;
    if (index == this.max) {
      index = 0;
    }
    return index;
  }

  function get(_: Int): Float {
    var i = this.tail + index;
    if (this.max <= i) {
      i = i - this.max;
    }
    if (this.arr.length <= i) {
    }
    return this.arr.bytes[i << 3];
  }
}

class shiro.debug.FpsGraph {
  var parent: h2d.Object;
  var showGpu: Bool;
  var showCpu: Bool;
  var width: Float;
  var height: Float;
  var maxFrameCount: Int;
  var maxFps: Float;
  var maxDtMs: Float;
  var xscale: Float;
  var yscaleFps: Float;
  var yscaleDtMs: Float;
  var root: h2d.Flow;
  var graph: h2d.Graphics;
  var textFps: h2d.Text;
  var textDt: h2d.Text;
  var globalDtMs: Float;
  var globalFpsData: shiro.debug.FrameDataImpl;
  var globalFpsMin: Float;
  var globalFpsMax: Float;
  var localFpsMax: Float;
  var pendingCount: Int;
  var cpuStart: Float;
  var cpuEnd: Float;
  var cpuDtMsData: shiro.debug.FrameDataImpl;
  var driver: h3d.impl.Driver;
  var gpuFreeQueryPool: hl.types.ArrayObj;
  var gpuPendingQueries: hl.types.ArrayObj;
  var gpuDtMs: Float;
  var gpuFpsData: shiro.debug.FrameDataImpl;

  static function __constructor__(parent: shiro.debug.FpsGraph, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.gpuPendingQueries = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.gpuFreeQueryPool = <none>(alloc_array([missing expr], 0));
    this.pendingCount = 0;
    this.localFpsMax = $Math.NEGATIVE_INFINITY;
    this.globalFpsMax = $Math.NEGATIVE_INFINITY;
    this.globalFpsMin = $Math.POSITIVE_INFINITY;
    this.maxDtMs = 50;
    this.maxFps = 90;
    this.maxFrameCount = 200;
    this.height = 180;
    this.width = 400;
    this.showCpu = true;
    this.showGpu = true;
    this.parent = parent;
    this.xscale = this.width / this.maxFrameCount;
    this.yscaleFps = this.height / this.maxFps;
    this.yscaleDtMs = this.height / this.maxDtMs;
    this.root = new h2d.Flow@1073(parent);
    // set_layout@8287
    // check@14
    var pflow = if (h2d.$Flow.check(parent)) {
      parent;
    } else {
      null;
    };
    if (pflow != null) {
      // getProperties@8284
      // set_isAbsolute@11079
    }
    this.graph = new h2d.Graphics@1092(this.root);
    this.graph.bevel = 0;
    this.textFps = new h2d.Text@1108(get(), this.root);
    // getProperties@8284
    // set_isAbsolute@11079
    this.textDt = new h2d.Text@1108(get(), this.root);
    // getProperties@8284
    // set_isAbsolute@11079
    // _hx_new@41284
    this.globalFpsData = _hx_new(this.maxFrameCount);
    // _hx_new@41284
    this.cpuDtMsData = _hx_new(this.maxFrameCount);
    this.driver = h3d.$Engine.CURRENT.driver;
    // _hx_new@41284
    this.gpuFpsData = _hx_new(this.maxFrameCount);
  }

  function setPosition(y: Float, _: Float) {
    this.root.posChanged = true;
    this.root.x = x;
    this.root.posChanged = true;
    this.root.y = y;
  }

  function update(_: Float) {
    // get_fps@2566
    var fps = h3d.$Engine.CURRENT.get_fps();
    dt = 1 / fps;
    // roundFloat@14747
    this.globalDtMs = this.roundFloat(dt * 1000);
    // push@14755
    this.globalFpsData.push(fps);
    this.globalFpsMin = fps;
    this.globalFpsMax = fps;
    this.localFpsMax = fps;
    // set_maxFps@14752
    // set_maxFps@14752
    this.localFpsMax = this.localFpsMax - 0.05;
    // draw@14748
    this.draw();
  }

  function dispose() {
    if (this.root != null) {
      if (this.root != null) {
        if (this.root.parent != null) {
          this.root.parent.visible(this.root);
        }
      }
    }
    this.root = null;
    if (this.graph != null) {
      if (this.graph != null) {
        if (this.graph.parent != null) {
          this.graph.parent.visible(this.graph);
        }
      }
    }
    this.graph = null;
    if (this.textFps != null) {
      if (this.textFps != null) {
        if (this.textFps.parent != null) {
          this.textFps.parent.visible(this.textFps);
        }
      }
    }
    this.textFps = null;
    if (this.textDt != null) {
      if (this.textDt != null) {
        if (this.textDt.parent != null) {
          this.textDt.parent.visible(this.textDt);
        }
      }
    }
    this.textDt = null;
    while (this.gpuFreeQueryPool.length > 0) {
      if (this.gpuFreeQueryPool.length <= 0) {
        var q = null;
      }
      q = this.gpuFreeQueryPool.array[0];
      0++;
      this.driver.<field50>(q);
    }
    // alloc_array@333
    // <none>@334
    this.gpuFreeQueryPool = <none>(alloc_array([missing expr], 0));
    while (this.gpuPendingQueries.length > 0) {
      if (this.gpuPendingQueries.length <= 0) {
        q = null;
      }
      q = this.gpuPendingQueries.array[0];
      0++;
      this.driver.<field50>(q);
    }
    // alloc_array@333
    // <none>@334
    this.gpuPendingQueries = <none>(alloc_array([missing expr], 0));
    this.driver = null;
  }

  function begin() {
    if (!this.showCpu) {
      if (!this.showGpu) {
        return;
      }
    }
    if (this.pendingCount > 0) {
      // end@14746
      this.end();
    }
    if (this.showCpu) {
      var cpuDt = this.cpuEnd - this.cpuStart;
      // roundFloat@14747
      // push@14755
      this.cpuDtMsData.push(this.roundFloat(cpuDt * 1000));
      this.cpuStart = sys_time();
    }
    if (this.showGpu) {
      while (2 <= this.gpuPendingQueries.length) {
        if (this.gpuPendingQueries.length <= 0) {
          var gpuStartQuery = null;
        }
        gpuStartQuery = this.gpuPendingQueries.array[0];
        if (this.gpuPendingQueries.length <= 1) {
          var gpuEndQuery = null;
        }
        gpuEndQuery = this.gpuPendingQueries.array[1];
        if (this.driver.<field53>(gpuStartQuery)) {
        }
        if (!this.driver.<field53>(gpuEndQuery)) {
          break;
        }
        // shift@66
        // shift@66
        var gpuDtNs = this.driver.<field54>(gpuEndQuery) - this.driver.<field54>(gpuStartQuery);
        // roundFloat@14747
        this.gpuDtMs = this.roundFloat(gpuDtNs / 1000000);
        // roundFloat@14747
        // push@14755
        this.gpuFpsData.push(this.roundFloat(1000000000 / gpuDtNs));
        // push@64
        // push@64
      }
      if (2 > this.gpuFreeQueryPool.length) {
        // push@64
        // push@64
      }
      // pop@63
      var query = this.gpuFreeQueryPool.pop();
      this.driver.<field52>(query);
      // push@64
    }
    this.pendingCount++;
    this.pendingCount = this.pendingCount;
  }

  function end() {
    if (this.pendingCount <= 0) {
      return;
    }
    if (this.showCpu) {
      this.cpuEnd = sys_time();
    }
    if (this.showGpu) {
      // pop@63
      var query = this.gpuFreeQueryPool.pop();
      this.driver.<field52>(query);
      // push@64
    }
    this.pendingCount--;
    this.pendingCount = this.pendingCount;
  }

  function roundFloat(_: Float): Float {
    // math_ceil@621
    return math_ceil(v * 100) / 100;
  }

  function draw() {
    // get_length@14754
    if (this.globalFpsData.get_length() <= 0) {
      return;
    }
    if (this.showGpu) {
      // get_length@14754
    }
    var showGpuData = if (this.gpuFpsData.get_length() > 0) {
      true;
    } else {
      false;
    };
    if (this.showCpu) {
      // get_length@14754
    }
    var showCpuData = if (this.cpuDtMsData.get_length() > 0) {
      true;
    } else {
      false;
    };
    // get_length@14754
    if (this.globalFpsData.max <= this.globalFpsData.tail + this.globalFpsData.get_length() - 1) {
    }
    if (this.globalFpsData.arr.length <= reg9) {
    }
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    var fpsText = "FPS: " + __alloc__(ftos(this.globalFpsData.arr.bytes[reg9 << 3], this.globalFpsData.tail + this.globalFpsData.get_length() - 1 - this.globalFpsData.max), this.globalFpsData.tail + this.globalFpsData.get_length() - 1 - this.globalFpsData.max) + "
Min: " + __alloc__(ftos(this.globalFpsMin, this.globalFpsData.tail + this.globalFpsData.get_length() - 1 - this.globalFpsData.max), this.globalFpsData.tail + this.globalFpsData.get_length() - 1 - this.globalFpsData.max) + " Max: " + __alloc__(ftos(this.globalFpsMax, this.globalFpsData.tail + this.globalFpsData.get_length() - 1 - this.globalFpsData.max), this.globalFpsData.tail + this.globalFpsData.get_length() - 1 - this.globalFpsData.max);
    if (showGpuData) {
      // get_length@14754
      if (this.gpuFpsData.max <= this.gpuFpsData.tail + this.gpuFpsData.get_length() - 1) {
      }
      if (this.gpuFpsData.arr.length <= reg19) {
      }
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      fpsText = fpsText + "
Gpu FPS: " + __alloc__(ftos(this.gpuFpsData.arr.bytes[reg19 << 3], this.gpuFpsData.tail + this.gpuFpsData.get_length() - 1 - this.gpuFpsData.max), this.gpuFpsData.tail + this.gpuFpsData.get_length() - 1 - this.gpuFpsData.max);
    }
    this.textFps.posChanged = true;
    this.textFps.x = 10;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    var dtText = "Dt: " + __alloc__(ftos(this.globalDtMs, this.gpuFpsData.get_length() - 1), this.gpuFpsData.get_length() - 1) + " ms";
    if (showCpuData) {
      // get_length@14754
      if (this.cpuDtMsData.max <= this.cpuDtMsData.tail + this.cpuDtMsData.get_length() - 1) {
      }
      if (this.cpuDtMsData.arr.length <= reg19) {
      }
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      dtText = dtText + "
Cpu Dt: " + __alloc__(ftos(this.cpuDtMsData.arr.bytes[reg19 << 3], this.cpuDtMsData.tail + this.cpuDtMsData.get_length() - 1 - this.cpuDtMsData.max), this.cpuDtMsData.tail + this.cpuDtMsData.get_length() - 1 - this.cpuDtMsData.max) + " ms";
    }
    if (showGpuData) {
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      dtText = dtText + "
Gpu Dt: " + __alloc__(ftos(this.gpuDtMs, this.cpuDtMsData.get_length() - 1), this.cpuDtMsData.get_length() - 1) + " ms";
    }
    this.textDt.posChanged = true;
    this.textDt.x = 150;
    this.graph.tileWrap();
    var globalColor = 16711680;
    var cpuColor = 23039;
    var gpuColor = 65450;
    var legendWidth = 10;
    // beginFill@11089
    this.graph.beginFill(0, 0.4);
    // drawRect@11096
    drawRect(this.graph, 0, 0, this.width, this.height);
    this.graph.curA = 1;
    this.graph.curR = globalColor >> 16 && 255 / 255;
    this.graph.curG = globalColor >> 8 && 255 / 255;
    this.graph.curB = globalColor && 255 / 255;
    // drawRect@11096
    drawRect(this.graph, 0, 4, legendWidth, legendWidth);
    if (showCpuData) {
      this.graph.curA = 1;
      this.graph.curR = cpuColor >> 16 && 255 / 255;
      this.graph.curG = cpuColor >> 8 && 255 / 255;
      this.graph.curB = cpuColor && 255 / 255;
      // drawRect@11096
      drawRect(this.graph, 140, 20, legendWidth, legendWidth);
    }
    if (showGpuData) {
      this.graph.curA = 1;
      this.graph.curR = gpuColor >> 16 && 255 / 255;
      this.graph.curG = gpuColor >> 8 && 255 / 255;
      this.graph.curB = gpuColor && 255 / 255;
      // drawRect@11096
      drawRect(this.graph, 0, 35, legendWidth, legendWidth);
    }
    // endFill@11094
    this.graph.endFill();
    // lineStyle@11092
    this.graph.lineStyle(1, 16777215, 0.4);
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = 30;
    0++;
    alloc_bytes(32)[0 << 3] = 60;
    0++;
    alloc_bytes(32)[0 << 3] = 120;
    0++;
    alloc_bytes(32)[0 << 3] = 240;
    0++;
    // allocF64@57
    while (allocF64(alloc_bytes(32), 4).length > 0) {
      if (allocF64(alloc_bytes(32), 4).length <= 0) {
        var refFps = 0;
      }
      refFps = allocF64(alloc_bytes(32), 4).bytes[0 << 3];
      0++;
      break;
      // flush@11088
      this.graph.flush();
      // addVertex@11106
      addVertex(this.graph, 0 * this.xscale, this.maxFps - refFps * this.yscaleFps, this.graph.curR, this.graph.curG, this.graph.curB, this.graph.curA, 0 * this.xscale * this.graph.ma + this.maxFps - refFps * this.yscaleFps * this.graph.mc + this.graph.mx, 0 * this.xscale * this.graph.mb + this.maxFps - refFps * this.yscaleFps * this.graph.md + this.graph.my);
      // addVertex@11106
      addVertex(this.graph, this.maxFrameCount * this.xscale, this.maxFps - reg38 * this.yscaleFps, this.graph.curR, this.graph.curG, this.graph.curB, this.graph.curA, this.maxFrameCount * this.xscale * this.graph.ma + this.maxFps - reg38 * this.yscaleFps * this.graph.mc + this.graph.mx, this.maxFrameCount * this.xscale * this.graph.mb + this.maxFps - reg38 * this.yscaleFps * this.graph.md + this.graph.my);
    }
    if (showCpuData) {
      // lineStyle@11092
      this.graph.lineStyle(1, cpuColor, 1);
      // get_length@14754
      while (this.cpuDtMsData.get_length() > 0) {
        var i = 0;
        i++;
        if (this.cpuDtMsData.max <= this.cpuDtMsData.tail + i) {
        }
        if (this.cpuDtMsData.arr.length <= this.cpuDtMsData.tail + i - this.cpuDtMsData.max) {
        }
        // addVertex@11106
        addVertex(this.graph, i * this.xscale, this.maxDtMs - this.cpuDtMsData.arr.bytes[this.cpuDtMsData.tail + i - this.cpuDtMsData.max << 3] * this.yscaleDtMs, this.graph.curR, this.graph.curG, this.graph.curB, this.graph.curA, i * this.xscale * this.graph.ma + this.maxDtMs - this.cpuDtMsData.arr.bytes[this.cpuDtMsData.tail + i - this.cpuDtMsData.max << 3] * this.yscaleDtMs * this.graph.mc + this.graph.mx, i * this.xscale * this.graph.mb + this.maxDtMs - this.cpuDtMsData.arr.bytes[this.cpuDtMsData.tail + i - this.cpuDtMsData.max << 3] * this.yscaleDtMs * this.graph.md + this.graph.my);
      }
    }
    if (showGpuData) {
      // lineStyle@11092
      this.graph.lineStyle(1, gpuColor, 1);
      // get_length@14754
      while (this.gpuFpsData.get_length() > 0) {
        i = 0;
        i++;
        if (this.gpuFpsData.max <= this.gpuFpsData.tail + i) {
        }
        if (this.gpuFpsData.arr.length <= this.gpuFpsData.tail + i - this.gpuFpsData.max) {
        }
        // addVertex@11106
        addVertex(this.graph, i * this.xscale, this.maxFps - this.gpuFpsData.arr.bytes[this.gpuFpsData.tail + i - this.gpuFpsData.max << 3] * this.yscaleFps, this.graph.curR, this.graph.curG, this.graph.curB, this.graph.curA, i * this.xscale * this.graph.ma + this.maxFps - this.gpuFpsData.arr.bytes[this.gpuFpsData.tail + i - this.gpuFpsData.max << 3] * this.yscaleFps * this.graph.mc + this.graph.mx, i * this.xscale * this.graph.mb + this.maxFps - this.gpuFpsData.arr.bytes[this.gpuFpsData.tail + i - this.gpuFpsData.max << 3] * this.yscaleFps * this.graph.md + this.graph.my);
      }
    }
    // lineStyle@11092
    this.graph.lineStyle(1, globalColor, 1);
    // get_length@14754
    while (this.globalFpsData.get_length() > 0) {
      i = 0;
      i++;
      if (this.globalFpsData.max <= this.globalFpsData.tail + i) {
      }
      if (this.globalFpsData.arr.length <= this.globalFpsData.tail + i - this.globalFpsData.max) {
      }
      // addVertex@11106
      addVertex(this.graph, i * this.xscale, this.maxFps - this.globalFpsData.arr.bytes[this.globalFpsData.tail + i - this.globalFpsData.max << 3] * this.yscaleFps, this.graph.curR, this.graph.curG, this.graph.curB, this.graph.curA, i * this.xscale * this.graph.ma + this.maxFps - this.globalFpsData.arr.bytes[this.globalFpsData.tail + i - this.globalFpsData.max << 3] * this.yscaleFps * this.graph.mc + this.graph.mx, i * this.xscale * this.graph.mb + this.maxFps - this.globalFpsData.arr.bytes[this.globalFpsData.tail + i - this.globalFpsData.max << 3] * this.yscaleFps * this.graph.md + this.graph.my);
    }
  }

  function set_width(_: Float): Float {
    this.width = v;
    this.xscale = this.width / this.maxFrameCount;
    return this.width;
  }

  function set_height(_: Float): Float {
    this.height = v;
    this.yscaleFps = this.height / this.maxFps;
    this.yscaleDtMs = this.height / this.maxDtMs;
    return this.height;
  }

  function set_maxFrameCount(_: Int): Int {
    this.maxFrameCount = v;
    this.xscale = this.width / this.maxFrameCount;
    // _hx_new@41284
    this.globalFpsData = _hx_new(this.maxFrameCount);
    // _hx_new@41284
    this.cpuDtMsData = _hx_new(this.maxFrameCount);
    // _hx_new@41284
    this.gpuFpsData = _hx_new(this.maxFrameCount);
    return this.maxFrameCount;
  }

  function set_maxFps(_: Float): Float {
    this.maxFps = v;
    this.yscaleFps = this.height / this.maxFps;
    this.yscaleDtMs = this.height / this.maxDtMs;
    return this.maxFps;
  }

  function set_maxDtMs(_: Float): Float {
    this.maxDtMs = v;
    this.yscaleDtMs = this.height / this.maxDtMs;
    return this.maxDtMs;
  }
}

