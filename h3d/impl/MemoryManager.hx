// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.MemoryManager {
  var driver: h3d.impl.Driver;
  var buffers: hl.types.ArrayObj;
  var textures: hl.types.ArrayObj;
  var triIndexes16: h3d.Buffer;
  var quadIndexes16: h3d.Buffer;
  var triIndexes32: h3d.Buffer;
  var quadIndexes32: h3d.Buffer;
  var bufferMemory: Float;
  var texMemory: Float;
  var autoDisposeKeepTime: Float;
  var autoDisposeGpuFreeMB: Float;
  var lastAutoDispose: Int;
  static var SIZE: Int;
  static var ALL_FLAGS: hl.types.ArrayObj;

  dynamic function garbage() {
    // cleanTextures@2678
    if (!this.cleanTextures(false)) {
      // cleanTextures@2678
    }
  }

  dynamic function errorOutOfMemory() {
    // thrown@23
    throw thrown("Failed to alloc GPU Memory (full)")
  }

  static function sortByLRU(t1: h3d.mat.Texture, t2: h3d.mat.Texture): Int {
    return t1.lastFrame - t2.lastFrame;
  }

  static function __constructor__(driver: h3d.impl.MemoryManager, _: h3d.impl.Driver) {
    if (this.garbage == null) {
      // closure : garbage@2672
      this.garbage = this.garbage;
    }
    if (this.errorOutOfMemory == null) {
      // closure : errorOutOfMemory@2684
      this.errorOutOfMemory = this.errorOutOfMemory;
    }
    this.lastAutoDispose = 0;
    this.autoDisposeGpuFreeMB = 1024;
    this.autoDisposeKeepTime = 3;
    this.texMemory = 0;
    this.bufferMemory = 0;
    this.driver = driver;
  }

  static function enableTrackAlloc(b: other) {
    if (b != null) {
    }
    hxd.impl.$AllocPos.ENABLED = true;
  }

  function init() {
    this.textures = new hl.types.ArrayObj@45();
    this.buffers = new hl.types.ArrayObj@45();
    // initIndexes@2671
    this.initIndexes();
  }

  function initIndexes() {
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    var indices = new hl.types.ArrayBytes_hl_UI16@32();
    while (65532 > 0) {
      var i = 0;
      i++;
      // push@234
    }
    // alloc@25830
    this.triIndexes16 = alloc(indices, null, null);
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    indices = new hl.types.ArrayBytes_hl_UI16@32();
    var p = 0;
    while (10922 > 0) {
      i = 0;
      i++;
      var k = i << 2;
      // push@234
      // push@234
      // push@234
      // push@234
      // push@234
      // push@234
    }
    // push@234
    // alloc@25830
    this.quadIndexes16 = alloc(indices, null, null);
  }

  function getTriIndexes(_: Int): h3d.Buffer {
    if (vertices <= 65532) {
      return this.triIndexes16;
    }
    if (this.triIndexes32 != null) {
    }
    if (vertices > this.triIndexes32.vertices) {
      var sz = 131072;
      while (vertices > sz) {
        sz = sz << 1;
      }
      // alloc@350
      var bytes = alloc(sz << 2);
      while (sz > 0) {
        var i = 0;
        i++;
        // setInt32@363
        bytes.setInt32(i << 2, i);
      }
      if (this.triIndexes32 != null) {
        // dispose@2691
        this.triIndexes32.dispose();
      }
      // _hx_new@29645
      this.triIndexes32 = _hx_new(reg6, true);
      // uploadBytes@2693
      uploadBytes(this.triIndexes32, bytes, 0, reg6, null);
    }
    return this.triIndexes32;
  }

  function getQuadIndexes(_: Int): h3d.Buffer {
    var nquads = vertices + 3 >> 2 * 6;
    if (nquads <= 65532) {
      return this.quadIndexes16;
    }
    if (this.quadIndexes32 != null) {
    }
    if (vertices > this.quadIndexes32.vertices) {
      var sz = 131072;
      while (nquads > sz) {
        sz = sz << 1;
      }
      // alloc@350
      var bytes = alloc(sz << 2);
      var p = 0;
      while (sz / 6 > 0) {
        var i = 0;
        i++;
        var k = i << 2;
        reg12++;
        // setInt32@363
        bytes.setInt32(p << 2, k);
        reg12++;
        // setInt32@363
        bytes.setInt32(reg12 << 2, k + 1);
        reg12++;
        // setInt32@363
        bytes.setInt32(reg12 << 2, k + 2);
        reg12++;
        // setInt32@363
        bytes.setInt32(reg12 << 2, k + 2);
        reg12++;
        // setInt32@363
        bytes.setInt32(reg12 << 2, k + 1);
        reg12++;
        // setInt32@363
        bytes.setInt32(reg12 << 2, k + 3);
      }
      if (this.quadIndexes32 != null) {
        // dispose@2691
        this.quadIndexes32.dispose();
      }
      // _hx_new@29645
      this.quadIndexes32 = _hx_new(sz, true);
      // uploadBytes@2693
      uploadBytes(this.quadIndexes32, bytes, 0, sz, null);
    }
    return this.quadIndexes32;
  }

  function allocBuffer(_: h3d.Buffer) {
    if (b.vbuf != null) {
      return;
    }
    var mem = b.vertices * b.format.strideBytes;
    if (mem == 0) {
      return;
    }
    // autoDisposeMemory@2680
    this.autoDisposeMemory();
    while (this.driver.<field33>(b) == null) {
      b.vbuf = this.driver.<field33>(b);
      if (this.driver.<field2>()) {
        return;
      }
      // tryFreeMemory@2681
      this.tryFreeMemory();
    }
    this.bufferMemory = this.bufferMemory + mem;
    // push@64
  }

  function freeBuffer(_: h3d.Buffer) {
    if (b.vbuf == null) {
      return;
    }
    this.driver.<field37>(b);
    b.vbuf = null;
    // remove@74
    if (this.buffers.remove(b)) {
      this.bufferMemory = this.bufferMemory - b.vertices * b.format.strideBytes;
    }
  }

  function memSize(_: h3d.mat.Texture): Int {
    if (t.flags && 4096 != 0) {
      if (t.flags && 512 != 0) {
        return 4;
      }
    }
    // calcDataSize@2925
    var size = calcDataSize(t.width, t.height, t.format);
    // get_mipLevels@2595
    if (t.get_mipLevels() > 0) {
      // get_mipLevels@2595
      while (t.get_mipLevels() > 1) {
        var i = 1;
        i++;
        var w = t.width >> i;
        if (w == 0) {
          w = 1;
        }
        var h = t.height >> i;
        if (h == 0) {
          h = 1;
        }
        // calcDataSize@2925
        size = size + calcDataSize(w, h, t.format);
      }
    }
    return size * t.t();
  }

  function cleanTextures(_: other): Bool {
    force = if (force == null) {
      true;
    } else {
      force;
    };
    // closure : sortByLRU@2873
    if ((t1: h3d.mat.Texture, t2: h3d.mat.Texture) -> {
      return t1.lastFrame - t2.lastFrame;
    } == null) {
    } else {
      // closure : <none>@29923
    }
    // sort@68
    this.textures.sort((t1: h3d.mat.Texture, t2: h3d.mat.Texture) -> {
      return t1.lastFrame - t2.lastFrame;
    }.<none>);
    // math_ceil@621
    var cleanupFrames = math_ceil(this.autoDisposeKeepTime * fps());
    if (1 > cleanupFrames) {
      cleanupFrames = 1;
    }
    while (this.textures.length > 0) {
      if (this.textures.length <= 0) {
        var t = null;
      }
      t = this.textures.array[0];
      0++;
      if (t.realloc != null) {
      }
      if (t.t == null) {
        // isDepth@2619
        if (!t.isDepth()) {
        }
        if (t.realloc == null) {
          continue;
        }
      }
      if (t.lastFrame == h3d.mat.$Texture.PREVENT_AUTO_DISPOSE) {
        break;
      }
      if (!force) {
      }
      if (hxd.$Timer.frameCount - cleanupFrames > t.lastFrame) {
        // dispose@2617
        t.dispose();
        return true;
      }
    }
    return false;
  }

  function beginFrame() {
    if (hxd.$Timer.frameCount > this.lastAutoDispose + 60) {
      var stats = this.driver.<field6>();
      if (stats == null) {
        this.autoDisposeGpuFreeMB = -1;
        return;
      }
      if (stats.free / 1048576 <= this.autoDisposeGpuFreeMB) {
        // cleanTextures@2678
      }
      if (!this.cleanTextures(false)) {
        this.lastAutoDispose = hxd.$Timer.frameCount;
      }
    }
  }

  function autoDisposeMemory() {
    if (hxd.$Timer.frameCount > this.lastAutoDispose + 60) {
      // cleanTextures@2678
      this.lastAutoDispose = hxd.$Timer.frameCount;
    }
  }

  function tryFreeMemory() {
    var size = this.bufferMemory + this.texMemory;
    // cleanTextures@2678
    if (!this.cleanTextures(false)) {
      this.garbage();
    }
    if (this.bufferMemory + this.texMemory == size) {
      this.errorOutOfMemory();
    }
  }

  function deleteTexture(_: h3d.mat.Texture) {
    // remove@74
    if (!this.textures.remove(t)) {
      return;
    }
    this.driver.<field36>(t);
    // memSize@2677
    this.texMemory = this.texMemory - this.memSize(t);
  }

  function allocTexture(_: h3d.mat.Texture) {
    // autoDisposeMemory@2680
    this.autoDisposeMemory();
    while (true) {
      // isDepth@2619
      if (t.isDepth()) {
      }
      t.t = this.driver.<field32>(t);
      if (t.t != null) {
        break;
      }
      if (this.driver.<field2>()) {
        return;
      }
      // tryFreeMemory@2681
      this.tryFreeMemory();
    }
    // push@64
    // memSize@2677
    this.texMemory = this.texMemory + this.memSize(t);
  }

  function onContextLost() {
    // dispose@2686
    this.dispose();
    // initIndexes@2671
    this.initIndexes();
  }

  function dispose() {
    if (this.triIndexes16 != null) {
      // dispose@2691
      this.triIndexes16.dispose();
    }
    if (this.quadIndexes16 != null) {
      // dispose@2691
      this.quadIndexes16.dispose();
    }
    if (this.triIndexes32 != null) {
      // dispose@2691
      this.triIndexes32.dispose();
    }
    if (this.quadIndexes32 != null) {
      // dispose@2691
      this.quadIndexes32.dispose();
    }
    this.triIndexes16 = null;
    this.quadIndexes16 = null;
    this.triIndexes32 = null;
    this.quadIndexes32 = null;
    // copy@78
    while (this.textures.copy().length > 0) {
      if (this.textures.copy().length <= 0) {
        var t = null;
      }
      t = this.textures.copy().array[0];
      0++;
      // dispose@2617
      t.dispose();
    }
    // copy@78
    while (this.buffers.copy().length > 0) {
      if (this.buffers.copy().length <= 0) {
        var b = null;
      }
      b = this.buffers.copy().array[0];
      0++;
      // dispose@2691
      b.dispose();
    }
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.textures = <none>(alloc_array([missing expr], 0));
    this.bufferMemory = 0;
    this.texMemory = 0;
  }

  function stats(_: other): other {
    megas = if (megas == null) {
      false;
    } else {
      megas;
    };
    var total = this.bufferMemory + this.texMemory;
    var use = this.driver.<field6>();
    if (megas) {
      // fmt@18094
    }
    if (use == null) {
    }
    if (megas) {
      // fmt@18094
    }
    if (megas) {
      // fmt@18094
    }
    if (use == null) {
    } else {
      if (megas) {
        // fmt@18094
      }
    }
    if (use == null) {
    } else {
      if (megas) {
        // fmt@18094
      }
    }
    return {bufferCount: this.buffers.length, bufferMemory: this.bufferMemory, maxMemory: use.total, otherMemory: use.allocated - total, textureCount: this.textures.length, textureMemory: this.texMemory, totalMemory: use.allocated};
  }

  function allocStats(): hl.types.ArrayObj {
    var h = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    var all = <none>(alloc_array([missing expr], 0));
    while (this.textures.length > 0) {
      if (this.textures.length <= 0) {
        var t = null;
      }
      t = this.textures.array[0];
      0++;
      if (t.allocPos == null) {
        continue;
      }
      // __add__@21
      var key = "$" + t.allocPos.position;
      // get@532
      var inf = h.get(key);
      if (inf == null) {
        // alloc_array@333
        // <none>@334
        inf = {count: 0, position: t.allocPos.position, size: 0, stacks: <none>(alloc_array([missing expr], 0)), tex: true};
        // set@533
        h.set(key, inf);
        // push@64
      }
      inf.count++;
      inf.count = inf.count;
      // memSize@2677
      var size = this.memSize(t);
      inf.size = inf.size + size;
      // join@61
      while (inf.stacks.length > 0) {
        if (inf.stacks.length <= 0) {
        }
        0++;
        if (inf.stacks.array[0].stack == t.allocPos.stack.join("
")) {
          inf.stacks.array[0].size = inf.stacks.array[0].size + size;
          inf.stacks.array[0].count++;
          inf.stacks.array[0].count = inf.stacks.array[0].count;
          new dynobj@10325()["name"] = t.name;
          new dynobj@10325()["size"] = size;
          // push@64
        }
      }
      if (null != null) {
        // alloc_array@333
        new dynobj@10325()["name"] = t.name;
        new dynobj@10325()["size"] = size;
        alloc_array([missing expr], 1)[0] = new dynobj@10325();
        // <none>@334
        new dynobj@10325()["stats"] = <none>(alloc_array([missing expr], 1));
        new dynobj@10325()["stack"] = null;
        new dynobj@10325()["count"] = 1;
        new dynobj@10325()["size"] = size;
        // push@64
      }
    }
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      if (b.allocPos == null) {
        continue;
      }
      key = b.allocPos.position;
      // get@532
      inf = h.get(key);
      if (inf == null) {
        // alloc_array@333
        // <none>@334
        inf = {count: 0, position: key, size: 0, stacks: <none>(alloc_array([missing expr], 0)), tex: false};
        // set@533
        h.set(key, inf);
        // push@64
      }
      inf.count++;
      inf.count = inf.count;
      size = b.vertices * b.format.strideBytes;
      inf.size = inf.size + size;
      // join@61
      while (inf.stacks.length > 0) {
        if (inf.stacks.length <= 0) {
        }
        0++;
        if (inf.stacks.array[0].stack == b.allocPos.stack.join("
")) {
          inf.stacks.array[0].size = inf.stacks.array[0].size + size;
          inf.stacks.array[0].count++;
          inf.stacks.array[0].count = inf.stacks.array[0].count;
          new dynobj@10325()["name"] = "buffer";
          new dynobj@10325()["size"] = size;
          // push@64
        }
      }
      if (null != null) {
        // alloc_array@333
        new dynobj@10325()["name"] = "buffer";
        new dynobj@10325()["size"] = size;
        alloc_array([missing expr], 1)[0] = new dynobj@10325();
        // <none>@334
        new dynobj@10325()["stats"] = <none>(alloc_array([missing expr], 1));
        new dynobj@10325()["stack"] = null;
        new dynobj@10325()["count"] = 1;
        new dynobj@10325()["size"] = size;
        // push@64
      }
    }
    // closure : <none>@29924
    if ((a: other, b: other) -> {
      return 1;
      return -1;
      return 0;
    } == null) {
    } else {
      // closure : <none>@29925
    }
    // sort@68
    all.sort((a: other, b: other) -> {
      return 1;
      return -1;
      return 0;
    }.<none>);
    return all;
  }
}

class h3d.impl.$MemoryManager extends hl.Class {
  var SIZE: Int;
  var ALL_FLAGS: hl.types.ArrayObj;

  dynamic function sortByLRU(t2: h3d.mat.Texture): Int {
    return t1.lastFrame - t2.lastFrame;
  }

  dynamic function __constructor__(_: h3d.impl.Driver) {
    if (this.garbage == null) {
      // closure : garbage@2672
      this.garbage = this.garbage;
    }
    if (this.errorOutOfMemory == null) {
      // closure : errorOutOfMemory@2684
      this.errorOutOfMemory = this.errorOutOfMemory;
    }
    this.lastAutoDispose = 0;
    this.autoDisposeGpuFreeMB = 1024;
    this.autoDisposeKeepTime = 3;
    this.texMemory = 0;
    this.bufferMemory = 0;
    this.driver = driver;
  }

  dynamic function enableTrackAlloc() {
    if (b != null) {
    }
    hxd.impl.$AllocPos.ENABLED = true;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(a: other, b: other): Int {
  return 1;
  return -1;
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

