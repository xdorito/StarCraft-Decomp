// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl._FIFOBufferAllocator.$Cache extends hl.Class {

  dynamic function __constructor__(allocator: other, maxKeepFrame: hxd.impl.FIFOBufferAllocator, dispose: Int, _: Function) {
    // alloc_array@333
    // <none>@334
    this.disposed = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.available = <none>(alloc_array([missing expr], 0));
    this.config = config;
    this.onDispose = dispose;
    this.maxKeepFrame = maxKeepFrame;
    this.allocator = allocator;
  }
}

class hxd.impl.$FIFOBufferAllocator extends hl.Class {

  dynamic function __constructor__() {
    this.maxMemSize = 536870912;
    this.maxKeepFrame = 600;
    this.curMemory = 0;
    this.lastGC = hxd.$Timer.frameCount;
    // alloc_array@333
    // <none>@334
    this.indexBuffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    this.currentFrame = -1;
    // __constructor__@4517
    __constructor__(this);
  }
}

class hxd.impl.FIFOBufferAllocator extends hxd.impl.Allocator {
  var currentFrame: Int;
  var buffers: hl.types.ArrayObj;
  var indexBuffers: hl.types.ArrayObj;
  var lastGC: Int;
  var curMemory: Int;
  var maxKeepFrame: Int;
  var maxMemSize: Int;

  static function __constructor__(_: hxd.impl.FIFOBufferAllocator) {
    this.maxMemSize = 536870912;
    this.maxKeepFrame = 600;
    this.curMemory = 0;
    this.lastGC = hxd.$Timer.frameCount;
    // alloc_array@333
    // <none>@334
    this.indexBuffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    this.currentFrame = -1;
    // __constructor__@4517
    __constructor__(this);
  }

  function set_maxKeepFrame(_: Int): Int {
    this.maxKeepFrame = v;
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      b.maxKeepFrame = this.maxKeepFrame;
    }
    while (this.indexBuffers.length > 0) {
      if (this.indexBuffers.length <= 0) {
        var i = null;
      }
      i = this.indexBuffers.array[0];
      0++;
      i.maxKeepFrame = this.maxKeepFrame;
    }
    return this.maxKeepFrame;
  }

  function findCache(vertices: hl.types.ArrayObj, formatId: Int, flags: Int, _: Int): hxd.impl._FIFOBufferAllocator.Cache {
    while (cache.length > 0) {
      if (cache.length <= 0) {
        var c = null;
      }
      c = cache.array[0];
      0++;
      var config = c.config;
      if (config.flags == flags) {
        if (config.formatId == formatId) {
          if (config.vertices == vertices) {
            return c;
          }
        }
      }
    }
    return null;
  }

  function findBufferCache(formatId: Int, flags: Int, _: Int): hxd.impl._FIFOBufferAllocator.Cache {
    // findCache@16524
    return findCache(this, this.buffers, vertices, formatId, flags);
  }

  function findIndexCache(formatId: Int, _: Int): hxd.impl._FIFOBufferAllocator.Cache {
    // findCache@16524
    return findCache(this, this.indexBuffers, count, formatId, 0);
  }

  function allocBuffer(format: Int, flags: hxd.BufferFormat, _: other): h3d.Buffer {
    flags = if (flags == null) {
      0;
    } else {
      flags;
    };
    // checkFrame@16532
    this.checkFrame();
    // findBufferCache@16525
    var c = this.findBufferCache(vertices, format.uid, flags);
    if (c != null) {
      // get@16536
      var b = c.get();
      if (b != null) {
        return b;
      }
    }
    // checkGC@16533
    this.checkGC();
    // allocBuffer@4502
    return this.allocBuffer(vertices, format, flags);
  }

  function disposeBuffer(_: h3d.Buffer) {
    if (b.vbuf == null) {
      return;
    }
    // fromBufferFlags@4501
    var flags = this.fromBufferFlags(b.flags);
    var formatId = b.format.uid;
    // findBufferCache@16525
    var c = this.findBufferCache(b.vertices, formatId, flags);
    if (c == null) {
      var config = {flags: flags, formatId: formatId, vertices: b.vertices};
      // closure : <none>@36659
      c = new hxd.impl._FIFOBufferAllocator.Cache@31107(config, this, this.maxKeepFrame, (b: h3d.Buffer) -> {
        // dispose@2691
        b.dispose();
      });
    }
  }

  function allocIndexBuffer(is32: Int, _: other): h3d.Buffer {
    is32 = if (is32 == null) {
      false;
    } else {
      is32;
    };
    // checkFrame@16532
    this.checkFrame();
    var formatId = if (is32) {
      get_INDEX32().uid;
    } else {
      get_INDEX16().uid;
    };
    // findIndexCache@16526
    var c = this.findIndexCache(count, formatId);
    if (c != null) {
      // get@16536
      var i = c.get();
      if (i != null) {
        return i;
      }
    }
    // checkGC@16533
    this.checkGC();
    // allocIndexBuffer@4506
    return this.allocIndexBuffer(count, is32);
  }

  function disposeIndexBuffer(_: h3d.Buffer) {
    if (i.vbuf == null) {
      return;
    }
    var formatId = i.format.uid;
    // findIndexCache@16526
    var c = this.findIndexCache(i.vertices, formatId);
    if (c == null) {
      var config = {flags: 0, formatId: formatId, vertices: i.vertices};
      // closure : <none>@36660
      c = new hxd.impl._FIFOBufferAllocator.Cache@31107(config, this, this.maxKeepFrame, (i: h3d.Buffer) -> {
        // dispose@2691
        i.dispose();
      });
    }
  }

  function onContextLost() {
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.indexBuffers = <none>(alloc_array([missing expr], 0));
  }

  function checkFrame() {
    if (this.currentFrame == hxd.$Timer.frameCount) {
      return;
    }
    this.currentFrame = hxd.$Timer.frameCount;
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      // nextFrame@16538
      b.nextFrame();
    }
    while (this.indexBuffers.length > 0) {
      if (this.indexBuffers.length <= 0) {
        b = null;
      }
      b = this.indexBuffers.array[0];
      0++;
      // nextFrame@16538
      b.nextFrame();
    }
  }

  function checkGC() {
    var t = hxd.$Timer.frameCount;
    if (t != this.lastGC) {
      // gc@16534
      this.gc();
    }
  }

  function gc() {
    var now = hxd.$Timer.frameCount;
    var i = this.buffers.length;
    while (i > 0) {
      reg6--;
      if (this.buffers.length <= reg6) {
        var c = null;
      }
      c = this.buffers.array[reg6];
      // gc@16539
      if (!c.gc()) {
        // remove@74
      }
    }
    i = this.indexBuffers.length;
    while (i > 0) {
      reg7--;
      if (this.indexBuffers.length <= reg7) {
        c = null;
      }
      c = this.indexBuffers.array[reg7];
      // gc@16539
      if (!c.gc()) {
        // remove@74
      }
    }
    this.lastGC = now;
  }

  function clear() {
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var c = null;
      }
      c = this.buffers.array[0];
      0++;
      while (c.available.length > 0) {
        if (c.available.length <= 0) {
          var b = null;
        }
        b = c.available.array[0];
        0++;
        // dispose@2691
        b.dispose();
      }
      while (c.disposed.length > 0) {
        if (c.disposed.length <= 0) {
          b = null;
        }
        b = c.disposed.array[0];
        0++;
        // dispose@2691
        b.dispose();
      }
    }
    while (this.indexBuffers.length > 0) {
      if (this.indexBuffers.length <= 0) {
        c = null;
      }
      c = this.indexBuffers.array[0];
      0++;
      while (c.available.length > 0) {
        if (c.available.length <= 0) {
          b = null;
        }
        b = c.available.array[0];
        0++;
        // dispose@2691
        b.dispose();
      }
      while (c.disposed.length > 0) {
        if (c.disposed.length <= 0) {
          b = null;
        }
        b = c.disposed.array[0];
        0++;
        // dispose@2691
        b.dispose();
      }
    }
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.indexBuffers = <none>(alloc_array([missing expr], 0));
  }
}

class hxd.impl._FIFOBufferAllocator.Cache {
  var config: other;
  var allocator: hxd.impl.FIFOBufferAllocator;
  var maxKeepFrame: Int;
  var available: hl.types.ArrayObj;
  var disposed: hl.types.ArrayObj;
  var onDispose: Function;

  static function __constructor__(config: hxd.impl._FIFOBufferAllocator.Cache, allocator: other, maxKeepFrame: hxd.impl.FIFOBufferAllocator, dispose: Int, _: Function) {
    // alloc_array@333
    // <none>@334
    this.disposed = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.available = <none>(alloc_array([missing expr], 0));
    this.config = config;
    this.onDispose = dispose;
    this.maxKeepFrame = maxKeepFrame;
    this.allocator = allocator;
  }

  function get(): h3d.Buffer {
    // pop@63
    var b = this.available.pop();
    if (b != null) {
      this.allocator.curMemory = this.allocator.curMemory - b.vertices * b.format.strideBytes;
    }
    return b;
  }

  function put(_: h3d.Buffer) {
    v.lastFrame = hxd.$Timer.frameCount;
    // push@64
    this.allocator.curMemory = this.allocator.curMemory + v.vertices * v.format.strideBytes;
  }

  function nextFrame() {
    // concat@60
    this.available = this.disposed.concat(this.available);
    // alloc_array@333
    // <none>@334
    this.disposed = <none>(alloc_array([missing expr], 0));
  }

  function gc(): Bool {
    var curFrame = hxd.$Timer.frameCount;
    while (true) {
      // pop@63
      var b = this.available.pop();
      if (b == null) {
        break;
      }
      if (this.onDispose != null) {
        this.onDispose(b);
      }
      this.allocator.curMemory = this.allocator.curMemory - b.vertices * b.format.strideBytes;
      if (this.allocator.curMemory > this.allocator.maxMemSize) {
        continue;
      }
      if (b.lastFrame + this.maxKeepFrame > curFrame) {
        break;
      }
    }
    if (this.available.length == 0) {
    }
    if (this.disposed.length == 0) {
    }
    return true;
  }
}

static function <none>(b: h3d.Buffer) {
  // dispose@2691
  b.dispose();
}

static function <none>(i: h3d.Buffer) {
  // dispose@2691
  i.dispose();
}

