// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hmd.ConvexHullsCollider extends hxd.fmt.hmd.Collider {
  var vertexCounts: hl.types.ArrayBytes_Int;
  var vertexPosition: Int;
  var indexCounts: hl.types.ArrayBytes_Int;
  var indexPosition: Int;

  static function tmpFile(name: <none>): <none> {
    // getEnv@457
    var tmp = getEnv("TMPDIR");
    if (tmp == null) {
      // getEnv@457
      tmp = getEnv("TMP");
    }
    if (tmp == null) {
      // getEnv@457
      tmp = getEnv("TEMP");
    }
    if (tmp == null) {
      tmp = ".";
    }
    // __add__@21
    // __add__@21
    // getTime@418
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // random@386
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return tmp + "/" + name + __alloc__(ftos(now().getTime(), [missing expr]), [missing expr]) + "_" + random(16777216) + ".bin";
  }

  static function __constructor__(_: hxd.fmt.hmd.ConvexHullsCollider) {
    this.type = 0;
  }

  static function buildConvexHulls(vertices: hl.types.ArrayBytes_Float, indexes: hl.types.ArrayBytes_Int, params: other): hl.types.ArrayObj {
    var vCount = vertices.length / 3;
    var triCount = indexes.length / 3;
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    var outputData = new haxe.io.BytesBuffer@814();
    if (outputData.pos + 4 > outputData.size) {
      // __expand@5199
      outputData.__expand(0);
    }
    outputData.b[outputData.pos] = vCount;
    outputData.pos = outputData.pos + 4;
    while (vCount > 0) {
      var idx = 0;
      idx++;
      if (vertices.length <= idx * 3) {
        var x = 0;
      }
      x = vertices.bytes[idx * 3 << 3];
      if (vertices.length <= idx * 3 + 1) {
        var y = 0;
      }
      y = vertices.bytes[idx * 3 + 1 << 3];
      if (vertices.length <= idx * 3 + 2) {
        var z = 0;
      }
      z = vertices.bytes[idx * 3 + 2 << 3];
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = x;
      outputData.pos = outputData.pos + 4;
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = y;
      outputData.pos = outputData.pos + 4;
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = z;
      outputData.pos = outputData.pos + 4;
    }
    if (outputData.pos + 4 > outputData.size) {
      // __expand@5199
      outputData.__expand(0);
    }
    outputData.b[outputData.pos] = triCount;
    outputData.pos = outputData.pos + 4;
    while (indexes.length > 0) {
      if (indexes.length <= 0) {
        idx = 0;
      }
      idx = indexes.bytes[0 << 2];
      0++;
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = idx;
      outputData.pos = outputData.pos + 4;
    }
    // tmpFile@30428
    var fileName = tmpFile("vhacd_data");
    // __add__@21
    var outFile = fileName + ".out";
    // getBytes@5201
    // saveBytes@15995
    saveBytes(fileName, outputData.getBytes());
    try {
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = "vhacd";
      alloc_array([missing expr], 5)[1] = fileName;
      alloc_array([missing expr], 5)[2] = outFile;
      // itos@24
      // __alloc__@16
      // __add__@21
      alloc_array([missing expr], 5)[3] = "" + params.maxConvexHulls;
      // itos@24
      // __alloc__@16
      // __add__@21
      alloc_array([missing expr], 5)[4] = "" + params.maxResolution;
      // <none>@334
      // command@459
      var ret = command("meshTools", <none>(alloc_array([missing expr], 5)));
    }
    ret = -1;
    if (ret != 0) {
      // deleteFile@447
      deleteFile(fileName);
      // thrown@23
      throw thrown("Failed to call 'meshTools' executable required to generate collision data. Please ensure it's in your PATH (see tools/meshTools for build)")
    }
    // getBytes@15993
    var bytes = getBytes(outFile);
    var i = 0;
    reg19++;
    // getInt32@361
    var convexHullCount = bytes.getInt32(i << 2);
    idx = 0;
    while (convexHullCount > idx) {
      idx++;
      reg36++;
      // getInt32@361
      var pointCount = bytes.getInt32(reg19 << 2);
      // alloc_bytes@14396
      // allocF64@57
      vertices = allocF64(alloc_bytes(0), 0);
      var _ = 0;
      while (pointCount > _) {
        _++;
        // getDouble@357
        x = bytes.getDouble(reg36 << 2);
        // push@166
        i = reg36 + 2;
        // getDouble@357
        y = bytes.getDouble(i << 2);
        // push@166
        i = i + 2;
        // getDouble@357
        z = bytes.getDouble(i << 2);
        // push@166
        i = i + 2;
      }
      reg37++;
      // getInt32@361
      var triangleCount = bytes.getInt32(i << 2);
      // alloc_bytes@14396
      // allocI32@53
      indexes = allocI32(alloc_bytes(0), 0);
      _ = 0;
      while (triangleCount > _) {
        _++;
        reg41++;
        // getInt32@361
        // push@302
        reg41++;
        // getInt32@361
        // push@302
        reg41++;
        // getInt32@361
        // push@302
      }
      // push@64
    }
    // deleteFile@447
    deleteFile(fileName);
    // deleteFile@447
    deleteFile(outFile);
    return out;
  }
}

