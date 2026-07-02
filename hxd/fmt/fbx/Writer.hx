// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.fbx.$Writer extends hl.Class {
  var unsuported: hl.types.ArrayDyn;

  dynamic function __constructor__(_: haxe.io.Output) {
    this.out = out;
  }

  dynamic function getPrimitiveInfos(format: hxd.BufferFormat, lodIdx: other): other {
    if (lodIdx == null) {
    }
    var infos = new dynobj@10325();
    // check@14
    var hmd = if (h3d.prim.$HMDModel.check(prim)) {
      prim;
    } else {
      null;
    };
    if (hmd != null) {
      if (format == null) {
        if (hmd.lods.length <= 0) {
        }
        infos.vertexFormat = hmd.lods.array[0].vertexFormat;
        format = infos.vertexFormat;
      }
      infos.vertexFormat = format;
      // getLodBuffers@4695
      var bufs = getLodBuffers(hmd, format, 0, null, null);
      // alloc_bytes@14396
      // allocI32@53
      while (bufs.indexes.length > 0) {
        var i = 0;
        i++;
        if (bufs.indexes.length <= i) {
        }
        // push@302
      }
      infos.indexesBuffer = allocI32(alloc_bytes(0), 0);
      // alloc_bytes@14396
      // allocF64@57
      while (bufs.vertexes.length > 0) {
        i = 0;
        i++;
        if (bufs.vertexes.length <= i) {
        }
        // push@166
      }
      infos.vertexBuffer = allocF64(alloc_bytes(0), 0);
      infos.lib = hmd.lib;
      return infos;
    }
    // check@14
    var polyPrim = if (h3d.prim.$Polygon.check(prim)) {
      prim;
    } else {
      null;
    };
    if (polyPrim != null) {
      format = get_POS3D();
      if (polyPrim.normals != null) {
        // append@2701
        format = format.append("normal", 3);
      }
      if (polyPrim.tangents != null) {
        // append@2701
        format = format.append("tangent", 3);
      }
      if (polyPrim.uvs != null) {
        // append@2701
        format = format.append("uv", 2);
      }
      infos.vertexFormat = format;
      var buf = new hl.types.ArrayBytes_Float@36();
      while (polyPrim.points.length > 0) {
        var k = 0;
        k++;
        if (polyPrim.points.length <= k) {
          var p = null;
        }
        p = polyPrim.points.array[k];
        // push@166
        // push@166
        // push@166
        if (polyPrim.normals != null) {
          if (polyPrim.normals.length <= k) {
            var n = null;
          }
          n = polyPrim.normals.array[k];
          // push@166
          // push@166
          // push@166
        }
        if (polyPrim.tangents != null) {
          if (polyPrim.tangents.length <= k) {
            var t = null;
          }
          t = polyPrim.tangents.array[k];
          // push@166
          // push@166
          // push@166
        }
        if (polyPrim.uvs != null) {
          if (polyPrim.uvs.length <= k) {
            t = null;
          }
          t = polyPrim.uvs.array[k];
          // push@166
          // push@166
        }
      }
      infos.vertexBuffer = buf;
      if (polyPrim.idx != null) {
        // alloc_bytes@14396
        // allocI32@53
        while (polyPrim.indexes.vertices > 0) {
          i = 0;
          i++;
          if (polyPrim.idx.length <= i) {
          }
          // push@302
        }
        infos.indexesBuffer = allocI32(alloc_bytes(0), 0);
      } else {
        // alloc_bytes@14396
        // allocI32@53
        while (polyPrim.points.length > 0) {
          i = 0;
          i++;
          // push@302
        }
        infos.indexesBuffer = allocI32(alloc_bytes(0), 0);
      }
      return infos;
    }
    return null;
  }
}

class hxd.fmt.fbx.Writer {
  var out: haxe.io.Output;
  static var unsuported: hl.types.ArrayDyn;

  static function __constructor__(out: hxd.fmt.fbx.Writer, _: haxe.io.Output) {
    this.out = out;
  }

  static function getPrimitiveInfos(prim: h3d.prim.Primitive, format: hxd.BufferFormat, lodIdx: other): other {
    if (lodIdx == null) {
    }
    var infos = new dynobj@10325();
    // check@14
    var hmd = if (h3d.prim.$HMDModel.check(prim)) {
      prim;
    } else {
      null;
    };
    if (hmd != null) {
      if (format == null) {
        if (hmd.lods.length <= 0) {
        }
        infos.vertexFormat = hmd.lods.array[0].vertexFormat;
        format = infos.vertexFormat;
      }
      infos.vertexFormat = format;
      // getLodBuffers@4695
      var bufs = getLodBuffers(hmd, format, 0, null, null);
      // alloc_bytes@14396
      // allocI32@53
      while (bufs.indexes.length > 0) {
        var i = 0;
        i++;
        if (bufs.indexes.length <= i) {
        }
        // push@302
      }
      infos.indexesBuffer = allocI32(alloc_bytes(0), 0);
      // alloc_bytes@14396
      // allocF64@57
      while (bufs.vertexes.length > 0) {
        i = 0;
        i++;
        if (bufs.vertexes.length <= i) {
        }
        // push@166
      }
      infos.vertexBuffer = allocF64(alloc_bytes(0), 0);
      infos.lib = hmd.lib;
      return infos;
    }
    // check@14
    var polyPrim = if (h3d.prim.$Polygon.check(prim)) {
      prim;
    } else {
      null;
    };
    if (polyPrim != null) {
      format = get_POS3D();
      if (polyPrim.normals != null) {
        // append@2701
        format = format.append("normal", 3);
      }
      if (polyPrim.tangents != null) {
        // append@2701
        format = format.append("tangent", 3);
      }
      if (polyPrim.uvs != null) {
        // append@2701
        format = format.append("uv", 2);
      }
      infos.vertexFormat = format;
      var buf = new hl.types.ArrayBytes_Float@36();
      while (polyPrim.points.length > 0) {
        var k = 0;
        k++;
        if (polyPrim.points.length <= k) {
          var p = null;
        }
        p = polyPrim.points.array[k];
        // push@166
        // push@166
        // push@166
        if (polyPrim.normals != null) {
          if (polyPrim.normals.length <= k) {
            var n = null;
          }
          n = polyPrim.normals.array[k];
          // push@166
          // push@166
          // push@166
        }
        if (polyPrim.tangents != null) {
          if (polyPrim.tangents.length <= k) {
            var t = null;
          }
          t = polyPrim.tangents.array[k];
          // push@166
          // push@166
          // push@166
        }
        if (polyPrim.uvs != null) {
          if (polyPrim.uvs.length <= k) {
            t = null;
          }
          t = polyPrim.uvs.array[k];
          // push@166
          // push@166
        }
      }
      infos.vertexBuffer = buf;
      if (polyPrim.idx != null) {
        // alloc_bytes@14396
        // allocI32@53
        while (polyPrim.indexes.vertices > 0) {
          i = 0;
          i++;
          if (polyPrim.idx.length <= i) {
          }
          // push@302
        }
        infos.indexesBuffer = allocI32(alloc_bytes(0), 0);
      } else {
        // alloc_bytes@14396
        // allocI32@53
        while (polyPrim.points.length > 0) {
          i = 0;
          i++;
          // push@302
        }
        infos.indexesBuffer = allocI32(alloc_bytes(0), 0);
      }
      return infos;
    }
    return null;
  }

  function resolvePathImpl(filePath: <none>, _: <none>): <none> {
    return filePath;
  }

  function getTabFormat(_: Int): <none> {
    // rpad@16272
    // __add__@21
    return "" + rpad("", "	", depth);
  }

  function writeNode(depth: other, _: other) {
    depth = if (depth == null) {
      0;
    } else {
      depth;
    };
    // getTabFormat@36579
    // __add__@21
    // __add__@21
    // __add__@21
    // writeString@476
    this.out.writeString("" + this.getTabFormat(depth) + n.name + ":", null);
    if (n.props != null) {
      if (n.props.length > 0) {
        while (n.props.length > 0) {
          if (n.props.length <= 0) {
            var p = null;
          }
          p = n.props.array[0];
          var idx = 0;
          idx++;
          if (idx != 0) {
          }
          // __add__@21
          if (p.constructorIndex != 0) {
          }
          if (p.constructorIndex == 1) {
            if (idx != 0) {
            }
          }
          // __add__@21
          // writeProperty@36581
          // __add__@21
          // writeString@476
          this.out.writeString("" + "" + " " + this.writeProperty(p, depth), null);
        }
      }
    }
    if (n.childs != null) {
    }
    if (n.childs.length <= 0) {
      // writeString@476
      this.out.writeString("
", null);
    } else {
      // writeString@476
      this.out.writeString(" {
", null);
      while (n.childs.length > 0) {
        if (n.childs.length <= 0) {
          var c = null;
        }
        c = n.childs.array[0];
        0++;
        // writeNode@36580
        this.writeNode(c, depth + 1);
      }
      // getTabFormat@36579
      // __add__@21
      // __add__@21
      // writeString@476
      this.out.writeString("" + this.getTabFormat(depth) + "}
", null);
    }
  }

  function writeProperty(depth: other, _: Int): <none> {
    switch (p.constructorIndex) {
      default:
        return "Unsupported data";
        var v = p.0;
        // string@388
        return string(v);
        v = p.0;
        // string@388
        return string(v);
        v = p.0;
        // __add__@21
        // __add__@21
        return """ + v + """;
        var i = p.0;
        return i;
        v = p.0;
        var strBuf = new StringBuf@3665();
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // add@377
        strBuf.add("*" + v.length + " {
");
        // getTabFormat@36579
        // __add__@21
        // __add__@21
        // add@377
        strBuf.add("" + this.getTabFormat(depth + 1) + "a: ");
        while (v.length > 0) {
          if (v.length <= 0) {
            i = 0;
          }
          i = v.bytes[0 << 2];
          var idx = 0;
          idx++;
          if (idx != 0) {
          }
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // add@377
          strBuf.add("" + "" + i);
        }
        // getTabFormat@36579
        // __add__@21
        // __add__@21
        // add@377
        strBuf.add("
" + this.getTabFormat(depth) + "}");
        // toString@380
        return strBuf.toString();
        v = p.0;
        strBuf = new StringBuf@3665();
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // add@377
        strBuf.add("*" + v.length + " {
");
        // getTabFormat@36579
        // __add__@21
        // __add__@21
        // add@377
        strBuf.add("" + this.getTabFormat(depth + 1) + "a: ");
        while (v.length > 0) {
          if (v.length <= 0) {
            i = 0;
          }
          i = v.bytes[0 << 3];
          idx = 0;
          idx++;
          if (reg17 != 0) {
          }
          // __add__@21
          // ftos@618
          // __alloc__@16
          // __add__@21
          // add@377
          strBuf.add("" + "" + __alloc__(ftos(i, idx), idx));
        }
        // getTabFormat@36579
        // __add__@21
        // __add__@21
        // add@377
        strBuf.add("
" + this.getTabFormat(depth) + "}");
        // toString@380
        return strBuf.toString();
    }
  }

  function writeHeader() {
    var fbxVersion = "7.3.0";
    // __add__@21
    // __add__@21
    // writeString@476
    this.out.writeString("; FBX " + fbxVersion + " project file
", null);
    // writeString@476
    this.out.writeString("; Copyright (C) 1997-2010 Autodesk Inc. and/or its licensors.
", null);
    // writeString@476
    this.out.writeString("; All rights reserved.
", null);
    // writeString@476
    this.out.writeString("; ----------------------------------------------------
", null);
    // writeString@476
    this.out.writeString("
", null);
  }

  function buildHeaderExtension(): other {
    var date = now();
    // alloc_array@333
    // getFullYear@419
    alloc_array([missing expr], 1)[0] = PInt(date.getFullYear());
    // <none>@334
    // alloc_array@333
    // getMonth@420
    alloc_array([missing expr], 1)[0] = PInt(date.getMonth());
    // <none>@334
    // alloc_array@333
    // getDay@425
    alloc_array([missing expr], 1)[0] = PInt(date.getDay());
    // <none>@334
    // alloc_array@333
    // getHours@422
    alloc_array([missing expr], 1)[0] = PInt(date.getHours());
    // <none>@334
    // alloc_array@333
    // getMinutes@423
    alloc_array([missing expr], 1)[0] = PInt(date.getMinutes());
    // <none>@334
    // getSeconds@424
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(1003);
    // <none>@334
    alloc_array([missing expr], 5)[0] = {childs: null, name: "FBXHeaderVersion", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(7003);
    // <none>@334
    alloc_array([missing expr], 5)[1] = {childs: null, name: "FBXVersion", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(1000);
    // <none>@334
    alloc_array([missing expr], 8)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
    alloc_array([missing expr], 8)[1] = {childs: null, name: "Year", props: <none>(alloc_array([missing expr], 1))};
    alloc_array([missing expr], 8)[2] = {childs: null, name: "Month", props: <none>(alloc_array([missing expr], 1))};
    alloc_array([missing expr], 8)[3] = {childs: null, name: "Day", props: <none>(alloc_array([missing expr], 1))};
    alloc_array([missing expr], 8)[4] = {childs: null, name: "Hour", props: <none>(alloc_array([missing expr], 1))};
    alloc_array([missing expr], 8)[5] = {childs: null, name: "Minute", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(date.getSeconds());
    // <none>@334
    alloc_array([missing expr], 8)[6] = {childs: null, name: "Second", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 8)[7] = {childs: null, name: "Millisecond", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    alloc_array([missing expr], 5)[2] = {childs: <none>(alloc_array([missing expr], 8)), name: "CreationTimeStamp", props: null};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    alloc_array([missing expr], 5)[3] = {childs: null, name: "Creator", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PString("SceneInfo::GlobalInfo");
    alloc_array([missing expr], 2)[1] = PString("UserData");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("UserData");
    // <none>@334
    alloc_array([missing expr], 4)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(100);
    // <none>@334
    alloc_array([missing expr], 4)[1] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(100);
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 7)[0] = {childs: <none>(alloc_array([missing expr], 0)), name: "Version", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 7)[1] = {childs: <none>(alloc_array([missing expr], 0)), name: "Title", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 7)[2] = {childs: <none>(alloc_array([missing expr], 0)), name: "Subject", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 7)[3] = {childs: <none>(alloc_array([missing expr], 0)), name: "Author", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 7)[4] = {childs: <none>(alloc_array([missing expr], 0)), name: "Keywords", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 7)[5] = {childs: <none>(alloc_array([missing expr], 0)), name: "Revision", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 7)[6] = {childs: <none>(alloc_array([missing expr], 0)), name: "Comment", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    alloc_array([missing expr], 4)[2] = {childs: <none>(alloc_array([missing expr], 7)), name: "MetaData", props: null};
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("DocumentUrl");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("Url");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("C:\");
    // <none>@334
    alloc_array([missing expr], 13)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("SrcDocumentUrl");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("Url");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("C:\");
    // <none>@334
    alloc_array([missing expr], 13)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = PString("Original");
    alloc_array([missing expr], 4)[1] = PString("Compound");
    alloc_array([missing expr], 4)[2] = PString("");
    alloc_array([missing expr], 4)[3] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 4))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Original|ApplicationVendor");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Original|ApplicationName");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Original|ApplicationVersion");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Original|DateTime_GMT");
    alloc_array([missing expr], 5)[1] = PString("DateTime");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("01/01/1970 00:00:00.000");
    // <none>@334
    alloc_array([missing expr], 13)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Original|FileName");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("/foobar.fbx");
    // <none>@334
    alloc_array([missing expr], 13)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = PString("LastSaved");
    alloc_array([missing expr], 4)[1] = PString("Compound");
    alloc_array([missing expr], 4)[2] = PString("");
    alloc_array([missing expr], 4)[3] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 4))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("LastSaved|ApplicationVendor");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("LastSaved|ApplicationVersion");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("LastSaved|DateTime_GMT");
    alloc_array([missing expr], 5)[1] = PString("DateTime");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("01/01/1970 00:00:00.000");
    // <none>@334
    alloc_array([missing expr], 13)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Original|ApplicationNativeFile");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("");
    // <none>@334
    alloc_array([missing expr], 13)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // <none>@334
    alloc_array([missing expr], 4)[3] = {childs: <none>(alloc_array([missing expr], 13)), name: "Properties70", props: null};
    // <none>@334
    alloc_array([missing expr], 5)[4] = {childs: <none>(alloc_array([missing expr], 4)), name: "SceneInfo", props: <none>(alloc_array([missing expr], 2))};
    // <none>@334
    var header = {childs: <none>(alloc_array([missing expr], 5)), name: "FBXHeaderExtension", props: null};
    return header;
  }

  function buildGlobalSettings(): other {
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(1000);
    // <none>@334
    alloc_array([missing expr], 2)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("UpAxis");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(2);
    // <none>@334
    alloc_array([missing expr], 16)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("UpAxisSign");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 16)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("FrontAxis");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 16)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("FrontAxisSign");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(-1);
    // <none>@334
    alloc_array([missing expr], 16)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("CoordAxis");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 16)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("CoordAxisSign");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(-1);
    // <none>@334
    alloc_array([missing expr], 16)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("OriginalUpAxis");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(-1);
    // <none>@334
    alloc_array([missing expr], 16)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("OriginalUpAxisSign");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 16)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("UnitScaleFactor");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 16)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("OriginalUnitScaleFactor");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 16)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("AmbientColor");
    alloc_array([missing expr], 7)[1] = PString("ColorRGB");
    alloc_array([missing expr], 7)[2] = PString("Color");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 16)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("DefaultCamera");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("Producer Perspective");
    // <none>@334
    alloc_array([missing expr], 16)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TimeMode");
    alloc_array([missing expr], 5)[1] = PString("enum");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(11);
    // <none>@334
    alloc_array([missing expr], 16)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TimeSpanStart");
    alloc_array([missing expr], 5)[1] = PString("Ktime");
    alloc_array([missing expr], 5)[2] = PString("Time");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 16)[13] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TimeSpanStop");
    alloc_array([missing expr], 5)[1] = PString("Ktime");
    alloc_array([missing expr], 5)[2] = PString("Time");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 16)[14] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("CustomFrameRate");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(24);
    // <none>@334
    alloc_array([missing expr], 16)[15] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 16)), name: "Properties70", props: null};
    // <none>@334
    var globalSettings = {childs: <none>(alloc_array([missing expr], 2)), name: "GlobalSettings", props: null};
    return globalSettings;
  }

  function buildDefinitions(_: hl.types.ArrayObj): other {
    var materialsIds = new hl.types.ArrayObj@45();
    var defCount = 1;
    var meshCount = 0;
    var materialCount = 0;
    var textureCount = 0;
    while (objects.length > 0) {
      if (objects.length <= 0) {
        var o = null;
      }
      o = objects.array[0];
      0++;
      // getMeshes@3905
      var meshes = o.getMeshes(null);
      meshCount = meshCount + meshes.length;
      while (meshes.length > 0) {
        if (meshes.length <= 0) {
          var m = null;
        }
        m = meshes.array[0];
        0++;
        // contains@73
        if (materialsIds.contains(m.name)) {
          continue;
        }
        // push@64
        materialCount = materialCount + m.children(null, null).length;
        // get_texture@4577
        if (m.material.get_texture() != null) {
          textureCount++;
        }
        // get_normalMap@4579
        if (m.material.get_normalMap() != null) {
          textureCount++;
        }
        if (m.material.model() != null) {
          textureCount++;
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("GlobalSettings");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 1)[0] = {childs: null, name: "Count", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    var defGlobalSettings = {childs: <none>(alloc_array([missing expr], 1)), name: "ObjectType", props: <none>(alloc_array([missing expr], 1))};
    defCount++;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("Model");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(meshCount);
    // <none>@334
    alloc_array([missing expr], 2)[0] = {childs: null, name: "Count", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("FbxNode");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("QuaternionInterpolate");
    alloc_array([missing expr], 5)[1] = PString("enum");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("RotationOffset");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("RotationPivot");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("ScalingOffset");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("ScalingPivot");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TranslationActive");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("TranslationMin");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("TranslationMax");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TranslationMinX");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TranslationMinY");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TranslationMinZ");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TranslationMaxX");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TranslationMaxY");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TranslationMaxZ");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[13] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationOrder");
    alloc_array([missing expr], 5)[1] = PString("enum");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[14] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationSpaceForLimitOnly");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[15] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationStiffnessX");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[16] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationStiffnessY");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[17] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationStiffnessZ");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[18] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("AxisLen");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(10);
    // <none>@334
    alloc_array([missing expr], 71)[19] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("PreRotation");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[20] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("PostRotation");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[21] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationActive");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[22] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("RotationMin");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[23] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("RotationMax");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[24] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationMinX");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[25] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationMinY");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[26] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationMinZ");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[27] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationMaxX");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[28] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationMaxY");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[29] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("RotationMaxZ");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[30] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("InheritType");
    alloc_array([missing expr], 5)[1] = PString("enum");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[31] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ScalingActive");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[32] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("ScalingMin");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[33] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("ScalingMax");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(1);
    alloc_array([missing expr], 7)[5] = PInt(1);
    alloc_array([missing expr], 7)[6] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 71)[34] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ScalingMinX");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[35] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ScalingMinY");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[36] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ScalingMinZ");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[37] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ScalingMaxX");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[38] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ScalingMaxY");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[39] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ScalingMaxZ");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[40] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("GeometricTranslation");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[41] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("GeometricRotation");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[42] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("GeometricScaling");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(1);
    alloc_array([missing expr], 7)[5] = PInt(1);
    alloc_array([missing expr], 7)[6] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 71)[43] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MinDampRangeX");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[44] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MinDampRangeY");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[45] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MinDampRangeZ");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[46] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MaxDampRangeX");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[47] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MaxDampRangeY");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[48] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MaxDampRangeZ");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[49] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MinDampStrengthX");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[50] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MinDampStrengthY");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[51] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MinDampStrengthZ");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[52] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MaxDampStrengthX");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[53] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MaxDampStrengthY");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[54] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MaxDampStrengthZ");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[55] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("PreferedAngleX");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[56] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("PreferedAngleY");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[57] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("PreferedAngleZ");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[58] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = PString("LookAtProperty");
    alloc_array([missing expr], 4)[1] = PString("object");
    alloc_array([missing expr], 4)[2] = PString("");
    alloc_array([missing expr], 4)[3] = PString("");
    // <none>@334
    alloc_array([missing expr], 71)[59] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 4))};
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = PString("UpVectorProperty");
    alloc_array([missing expr], 4)[1] = PString("object");
    alloc_array([missing expr], 4)[2] = PString("");
    alloc_array([missing expr], 4)[3] = PString("");
    // <none>@334
    alloc_array([missing expr], 71)[60] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 4))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Show");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 71)[61] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("NegativePercentShapeSupport");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 71)[62] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("DefaultAttributeIndex");
    alloc_array([missing expr], 5)[1] = PString("int");
    alloc_array([missing expr], 5)[2] = PString("Integer");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(-1);
    // <none>@334
    alloc_array([missing expr], 71)[63] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Freeze");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[64] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("LODBox");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[65] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("Lcl Translation");
    alloc_array([missing expr], 7)[1] = PString("Lcl Translation");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[66] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("Lcl Rotation");
    alloc_array([missing expr], 7)[1] = PString("Lcl Rotation");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 71)[67] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("Lcl Scaling");
    alloc_array([missing expr], 7)[1] = PString("Lcl Scaling");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PInt(1);
    alloc_array([missing expr], 7)[5] = PInt(1);
    alloc_array([missing expr], 7)[6] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 71)[68] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Visibility");
    alloc_array([missing expr], 5)[1] = PString("Visibility");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 71)[69] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Visibility Inheritance");
    alloc_array([missing expr], 5)[1] = PString("Visibility Inheritance");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 71)[70] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // <none>@334
    alloc_array([missing expr], 1)[0] = {childs: <none>(alloc_array([missing expr], 71)), name: "Properties70", props: null};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 1)), name: "PropertyTemplate", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    var defModel = {childs: <none>(alloc_array([missing expr], 2)), name: "ObjectType", props: <none>(alloc_array([missing expr], 1))};
    defCount = defCount + meshCount;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("Geometry");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(meshCount);
    // <none>@334
    alloc_array([missing expr], 2)[0] = {childs: null, name: "Count", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("FbxMesh");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("Color");
    alloc_array([missing expr], 7)[1] = PString("ColorRGB");
    alloc_array([missing expr], 7)[2] = PString("Color");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PFloat(0.8);
    alloc_array([missing expr], 7)[5] = PFloat(0.8);
    alloc_array([missing expr], 7)[6] = PFloat(0.8);
    // <none>@334
    alloc_array([missing expr], 6)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("BBoxMin");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 6)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("BBoxMax");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 6)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Primary Visibility");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 6)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Casts Shadows");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 6)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("Receive Shadows");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 6)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // <none>@334
    alloc_array([missing expr], 1)[0] = {childs: <none>(alloc_array([missing expr], 6)), name: "Properties70", props: null};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 1)), name: "PropertyTemplate", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    var defGeometry = {childs: <none>(alloc_array([missing expr], 2)), name: "ObjectType", props: <none>(alloc_array([missing expr], 1))};
    defCount = defCount + meshCount;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("Material");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(materialCount);
    // <none>@334
    alloc_array([missing expr], 2)[0] = {childs: null, name: "Count", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("FbxSurfacePhong");
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ShadingModel");
    alloc_array([missing expr], 5)[1] = PString("KString");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PString("Phong");
    // <none>@334
    alloc_array([missing expr], 22)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("MultiLayer");
    alloc_array([missing expr], 5)[1] = PString("bool");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("EmissiveColor");
    alloc_array([missing expr], 7)[1] = PString("Color");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("EmissiveFactor");
    alloc_array([missing expr], 5)[1] = PString("Number");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("AmbientColor");
    alloc_array([missing expr], 7)[1] = PString("Color");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PFloat(0.2);
    alloc_array([missing expr], 7)[5] = PFloat(0.2);
    alloc_array([missing expr], 7)[6] = PFloat(0.2);
    // <none>@334
    alloc_array([missing expr], 22)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("AmbientFactor");
    alloc_array([missing expr], 5)[1] = PString("Number");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("DiffuseColor");
    alloc_array([missing expr], 7)[1] = PString("Color");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PFloat(0.8);
    alloc_array([missing expr], 7)[5] = PFloat(0.8);
    alloc_array([missing expr], 7)[6] = PFloat(0.8);
    // <none>@334
    alloc_array([missing expr], 22)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("DiffuseFactor");
    alloc_array([missing expr], 5)[1] = PString("Number");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("Bump");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("NormalMap");
    alloc_array([missing expr], 7)[1] = PString("Vector3D");
    alloc_array([missing expr], 7)[2] = PString("Vector");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("BumpFactor");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("TransparentColor");
    alloc_array([missing expr], 7)[1] = PString("Color");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("TransparencyFactor");
    alloc_array([missing expr], 5)[1] = PString("Number");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("DisplacementColor");
    alloc_array([missing expr], 7)[1] = PString("ColorRGB");
    alloc_array([missing expr], 7)[2] = PString("Color");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[13] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("DisplacementFactor");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[14] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("VectorDisplacementColor");
    alloc_array([missing expr], 7)[1] = PString("ColorRGB");
    alloc_array([missing expr], 7)[2] = PString("Color");
    alloc_array([missing expr], 7)[3] = PString("");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[15] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("VectorDisplacementFactor");
    alloc_array([missing expr], 5)[1] = PString("double");
    alloc_array([missing expr], 5)[2] = PString("Number");
    alloc_array([missing expr], 5)[3] = PString("");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[16] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("SpecularColor");
    alloc_array([missing expr], 7)[1] = PString("Color");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PFloat(0.2);
    alloc_array([missing expr], 7)[5] = PFloat(0.2);
    alloc_array([missing expr], 7)[6] = PFloat(0.2);
    // <none>@334
    alloc_array([missing expr], 22)[17] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("SpecularFactor");
    alloc_array([missing expr], 5)[1] = PString("Number");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[18] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ShininessExponent");
    alloc_array([missing expr], 5)[1] = PString("Number");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(20);
    // <none>@334
    alloc_array([missing expr], 22)[19] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PString("ReflectionColor");
    alloc_array([missing expr], 7)[1] = PString("Color");
    alloc_array([missing expr], 7)[2] = PString("");
    alloc_array([missing expr], 7)[3] = PString("A");
    alloc_array([missing expr], 7)[4] = PInt(0);
    alloc_array([missing expr], 7)[5] = PInt(0);
    alloc_array([missing expr], 7)[6] = PInt(0);
    // <none>@334
    alloc_array([missing expr], 22)[20] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = PString("ReflectionFactor");
    alloc_array([missing expr], 5)[1] = PString("Number");
    alloc_array([missing expr], 5)[2] = PString("");
    alloc_array([missing expr], 5)[3] = PString("A");
    alloc_array([missing expr], 5)[4] = PInt(1);
    // <none>@334
    alloc_array([missing expr], 22)[21] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
    // <none>@334
    alloc_array([missing expr], 1)[0] = {childs: <none>(alloc_array([missing expr], 22)), name: "Properties70", props: null};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 1)), name: "PropertyTemplate", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    var defMaterial = {childs: <none>(alloc_array([missing expr], 2)), name: "ObjectType", props: <none>(alloc_array([missing expr], 1))};
    defCount = defCount + materialCount;
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(100);
    // <none>@334
    alloc_array([missing expr], 6)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(defCount);
    // <none>@334
    alloc_array([missing expr], 6)[1] = {childs: null, name: "Count", props: <none>(alloc_array([missing expr], 1))};
    alloc_array([missing expr], 6)[2] = defGlobalSettings;
    alloc_array([missing expr], 6)[3] = defModel;
    alloc_array([missing expr], 6)[4] = defGeometry;
    alloc_array([missing expr], 6)[5] = defMaterial;
    // <none>@334
    var definitions = {childs: <none>(alloc_array([missing expr], 6)), name: "Definitions", props: null};
    if (textureCount != 0) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("Texture");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(textureCount);
      // <none>@334
      alloc_array([missing expr], 2)[0] = {childs: null, name: "Count", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("FbxFileTexture");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("TextureTypeUse");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 16)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Texture alpha");
      alloc_array([missing expr], 5)[1] = PString("Number");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("A");
      alloc_array([missing expr], 5)[4] = PFloat(1);
      // <none>@334
      alloc_array([missing expr], 16)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("CurrentMappingType");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 16)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("WrapModeU");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 16)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("WrapModeV");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 16)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("UVSwap");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 16)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("PremultiplyAlpha");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(1);
      // <none>@334
      alloc_array([missing expr], 16)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Translation");
      alloc_array([missing expr], 7)[1] = PString("Vector");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(0);
      alloc_array([missing expr], 7)[5] = PFloat(0);
      alloc_array([missing expr], 7)[6] = PFloat(0);
      // <none>@334
      alloc_array([missing expr], 16)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Rotation");
      alloc_array([missing expr], 7)[1] = PString("Vector");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(0);
      alloc_array([missing expr], 7)[5] = PFloat(0);
      alloc_array([missing expr], 7)[6] = PFloat(0);
      // <none>@334
      alloc_array([missing expr], 16)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Scaling");
      alloc_array([missing expr], 7)[1] = PString("Vector");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(1);
      alloc_array([missing expr], 7)[5] = PFloat(1);
      alloc_array([missing expr], 7)[6] = PFloat(1);
      // <none>@334
      alloc_array([missing expr], 16)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("TextureRotationPivot");
      alloc_array([missing expr], 7)[1] = PString("Vector3D");
      alloc_array([missing expr], 7)[2] = PString("Vector");
      alloc_array([missing expr], 7)[3] = PString("");
      alloc_array([missing expr], 7)[4] = PFloat(0);
      alloc_array([missing expr], 7)[5] = PFloat(0);
      alloc_array([missing expr], 7)[6] = PFloat(0);
      // <none>@334
      alloc_array([missing expr], 16)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("TextureScalingPivot");
      alloc_array([missing expr], 7)[1] = PString("Vector3D");
      alloc_array([missing expr], 7)[2] = PString("Vector");
      alloc_array([missing expr], 7)[3] = PString("");
      alloc_array([missing expr], 7)[4] = PFloat(0);
      alloc_array([missing expr], 7)[5] = PFloat(0);
      alloc_array([missing expr], 7)[6] = PFloat(0);
      // <none>@334
      alloc_array([missing expr], 16)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("CurrentTextureBlendMode");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(1);
      // <none>@334
      alloc_array([missing expr], 16)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("UVSet");
      alloc_array([missing expr], 5)[1] = PString("KString");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PString("default");
      // <none>@334
      alloc_array([missing expr], 16)[13] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("UseMaterial");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 16)[14] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("UseMipMap");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 16)[15] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // <none>@334
      alloc_array([missing expr], 1)[0] = {childs: <none>(alloc_array([missing expr], 16)), name: "Properties70", props: null};
      // <none>@334
      alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 1)), name: "PropertyTemplate", props: <none>(alloc_array([missing expr], 1))};
      // <none>@334
      var defTexture = {childs: <none>(alloc_array([missing expr], 2)), name: "ObjectType", props: <none>(alloc_array([missing expr], 1))};
      defCount = defCount + textureCount;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("FbxVideo");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(textureCount);
      // <none>@334
      alloc_array([missing expr], 2)[0] = {childs: null, name: "Count", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("FbxFileTexture");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("ImageSequence");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("ImageSequenceOffset");
      alloc_array([missing expr], 5)[1] = PString("int");
      alloc_array([missing expr], 5)[2] = PString("Integer");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("FrameRate");
      alloc_array([missing expr], 5)[1] = PString("double");
      alloc_array([missing expr], 5)[2] = PString("Number");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("LastFrame");
      alloc_array([missing expr], 5)[1] = PString("int");
      alloc_array([missing expr], 5)[2] = PString("Integer");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Width");
      alloc_array([missing expr], 5)[1] = PString("int");
      alloc_array([missing expr], 5)[2] = PString("Integer");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Height");
      alloc_array([missing expr], 5)[1] = PString("int");
      alloc_array([missing expr], 5)[2] = PString("Integer");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Path");
      alloc_array([missing expr], 5)[1] = PString("KString");
      alloc_array([missing expr], 5)[2] = PString("XRefUrl");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PString("");
      // <none>@334
      alloc_array([missing expr], 15)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("StartFrame");
      alloc_array([missing expr], 5)[1] = PString("int");
      alloc_array([missing expr], 5)[2] = PString("Integer");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("StopFrame");
      alloc_array([missing expr], 5)[1] = PString("int");
      alloc_array([missing expr], 5)[2] = PString("Integer");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("PlaySpeed");
      alloc_array([missing expr], 5)[1] = PString("double");
      alloc_array([missing expr], 5)[2] = PString("Number");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Offset");
      alloc_array([missing expr], 5)[1] = PString("Ktime");
      alloc_array([missing expr], 5)[2] = PString("Time");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("InterlaceMode");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("FreeRunning");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Loop");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[13] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("AccessMode");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 15)[14] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // <none>@334
      alloc_array([missing expr], 1)[0] = {childs: <none>(alloc_array([missing expr], 15)), name: "Properties70", props: null};
      // <none>@334
      alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 1)), name: "PropertyTemplate", props: <none>(alloc_array([missing expr], 1))};
      // <none>@334
      var defVideo = {childs: <none>(alloc_array([missing expr], 2)), name: "ObjectType", props: <none>(alloc_array([missing expr], 1))};
      defCount = defCount + textureCount;
      // push@64
      // push@64
    }
    return definitions;
  }

  function buildObjects(params: hl.types.ArrayObj, objectRegistry: Dynamic, _: hl.types.ArrayDyn): other {
    // alloc_array@333
    // <none>@334
    var objectsNode = {childs: <none>(alloc_array([missing expr], 0)), name: "Objects", props: null};
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 1;
    0++;
    // allocI32@53
    var nextFreeId = allocI32(alloc_bytes(4), 1);
    // closure : <none>@36590
    var getUniqueId = nextFreeId.<none>;
    // closure capture
    <construct0>().0 = objectRegistry;
    // closure capture
    <construct0>().1 = objectsNode;
    // closure capture
    <construct0>().2 = getUniqueId;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@36591
    var buildObject = (object: other, params: h3d.scene.Object, isRoot: Dynamic, _: Bool) -> {
      var modelId = object.2();
      // getTransform@3946
      var modelTransform = params.getTransform(null);
      if (reg3) {
        var q = new h3d.Quat@656(null, null, null, null);
        if (isRoot["forward"] == "0") {
          if (isRoot["forwardSign"] == "1") {
            if (isRoot["up"] == "2") {
            }
          }
        }
        if (isRoot["upSign"] == "1") {
          q = new h3d.Quat@656(0, 0, 0);
        } else {
          if (isRoot["forward"] == "0") {
            if (isRoot["forwardSign"] == "-1") {
              if (isRoot["up"] == "2") {
              }
            }
          }
          if (isRoot["upSign"] == "1") {
            // initRotation@4351
            q.initRotation(0, 0, 1.5707963267948966);
          } else {
            // thrown@23
            throw thrown("Export params not yet implemented")
          }
        }
        // toMatrix@4363
        // multiply@4170
        new h3d.MatrixImpl@649().multiply(modelTransform, q.toMatrix(null));
        modelTransform = new h3d.MatrixImpl@649();
      }
      if (params.defaultTransform != null) {
        // multiply@4170
        new h3d.MatrixImpl@649().multiply(params.defaultTransform, modelTransform);
        modelTransform = new h3d.MatrixImpl@649();
      }
      modelTransform._12 = -modelTransform._12;
      modelTransform._13 = -modelTransform._13;
      modelTransform._21 = -modelTransform._21;
      modelTransform._31 = -modelTransform._31;
      modelTransform._41 = -modelTransform._41;
      // __add__@21
      // check@14
      if (h3d.scene.$Mesh.check(params)) {
      }
      if (null != null) {
      }
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Lcl Rotation");
      alloc_array([missing expr], 7)[1] = PString("Lcl Rotation");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      // getEulerAngles@4187
      alloc_array([missing expr], 7)[4] = PFloat(modelTransform.getEulerAngles().x * 180 / 3.141592653589793);
      // getEulerAngles@4187
      alloc_array([missing expr], 7)[5] = PFloat(modelTransform.getEulerAngles().y * 180 / 3.141592653589793);
      // getEulerAngles@4187
      alloc_array([missing expr], 7)[6] = PFloat(modelTransform.getEulerAngles().z * 180 / 3.141592653589793);
      // <none>@334
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = PInt(modelId);
      alloc_array([missing expr], 3)[1] = PString("Model::" + params.name);
      alloc_array([missing expr], 3)[2] = PString("Null");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(232);
      // <none>@334
      alloc_array([missing expr], 2)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("InheritType");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(1);
      // <none>@334
      alloc_array([missing expr], 5)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("DefaultAttributeIndex");
      alloc_array([missing expr], 5)[1] = PString("int");
      alloc_array([missing expr], 5)[2] = PString("Integer");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 5)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Lcl Translation");
      alloc_array([missing expr], 7)[1] = PString("Lcl Translation");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(modelTransform._41);
      alloc_array([missing expr], 7)[5] = PFloat(modelTransform._42);
      alloc_array([missing expr], 7)[6] = PFloat(modelTransform._43);
      // <none>@334
      alloc_array([missing expr], 5)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      alloc_array([missing expr], 5)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Lcl Scaling");
      alloc_array([missing expr], 7)[1] = PString("Lcl Scaling");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(math_sqrt(modelTransform._11 * modelTransform._11 + modelTransform._12 * modelTransform._12 + modelTransform._13 * modelTransform._13) * -1);
      alloc_array([missing expr], 7)[5] = PFloat(math_sqrt(modelTransform._21 * modelTransform._21 + modelTransform._22 * modelTransform._22 + modelTransform._23 * modelTransform._23) * -1);
      alloc_array([missing expr], 7)[6] = PFloat(math_sqrt(modelTransform._31 * modelTransform._31 + modelTransform._32 * modelTransform._32 + modelTransform._33 * modelTransform._33) * -1);
      // <none>@334
      alloc_array([missing expr], 5)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // <none>@334
      alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 5)), name: "Properties70", props: null};
      // <none>@334
      var model = {childs: <none>(alloc_array([missing expr], 2)), name: "Model", props: <none>(alloc_array([missing expr], 3))};
      // push@64
      // check@14
      var mesh = if (h3d.scene.$Mesh.check(params)) {
        params;
      } else {
        null;
      };
      if (mesh == null) {
        return;
      }
      var vertices = new hl.types.ArrayBytes_Float@36();
      var normals = new hl.types.ArrayBytes_Float@36();
      var uvs = new hl.types.ArrayObj@45();
      var indexes = new hl.types.ArrayBytes_Int@28();
      // getPrimitiveInfos@36576
      var infos = getPrimitiveInfos(mesh.primitive, null, null);
      var idxVertex = 0;
      while (infos.vertexBuffer.length > idxVertex) {
        if (infos.vertexBuffer.length <= idxVertex) {
        }
        // push@166
        if (infos.vertexBuffer.length <= idxVertex + 1) {
        }
        // push@166
        if (infos.vertexBuffer.length <= idxVertex + 2) {
        }
        // push@166
        var curIndex = idxVertex + 3;
        // hasInput@2700
        if (infos.vertexFormat.hasInput("normal", null)) {
          if (infos.vertexBuffer.length <= curIndex) {
          }
          // push@166
          if (infos.vertexBuffer.length <= curIndex + 1) {
          }
          // push@166
          if (infos.vertexBuffer.length <= curIndex + 2) {
          }
          // push@166
          curIndex = curIndex + 3;
        }
        // hasInput@2700
        if (infos.vertexFormat.hasInput("tangent", null)) {
          curIndex = curIndex + 3;
        }
        var uvIdx = 0;
        if (uvIdx == 0) {
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        var uvInput = "uv" + "" + uvIdx + 1;
        while (infos.vertexFormat.hasInput(uvInput, null)) {
          // hasInput@2700
          if (uvIdx + 1 > uvs.length) {
            // push@64
          }
          if (uvs.length <= uvIdx) {
          }
          if (infos.vertexBuffer.length <= curIndex) {
          }
          // push@166
          if (uvs.length <= uvIdx) {
          }
          if (infos.vertexBuffer.length <= curIndex + 1) {
          }
          // push@166
          curIndex = curIndex + 2;
          uvIdx++;
          if (uvIdx == 0) {
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          uvInput = "uv" + "" + uvIdx + 1;
        }
        idxVertex = idxVertex + infos.vertexFormat.stride;
      }
      var idxIndex = 0;
      while (infos.indexesBuffer.length > idxIndex) {
        if (infos.indexesBuffer.length <= idxIndex + 1) {
        }
        // push@302
        if (infos.indexesBuffer.length <= idxIndex) {
        }
        // push@302
        if (infos.indexesBuffer.length <= idxIndex + 2) {
        }
        // push@302
        idxIndex = idxIndex + 3;
      }
      var meshMaterials = mesh.children(null, null);
      // alloc_bytes@14396
      // allocI32@53
      var materialIndexes = allocI32(alloc_bytes(0), 0);
      while (meshMaterials.length > 0) {
        if (meshMaterials.length <= 0) {
        }
        reg69++;
        var idx = 0;
        var mat = meshMaterials.array[0];
        var materialId = -1;
        // get_length@552
        while (object.0.get_length() > 0) {
          var i = 0;
          i++;
          // __add__@21
          if (object.0.array(i)["name"] == "__mat" + mat.name) {
            materialId = object.0.array(i)["id"];
            break;
          }
        }
        if (materialId == -1) {
          materialId = object.2();
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = PInt(materialId);
          // __add__@21
          alloc_array([missing expr], 3)[1] = PString("Material::" + mat.name);
          alloc_array([missing expr], 3)[2] = PString("");
          // <none>@334
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PInt(102);
          // <none>@334
          alloc_array([missing expr], 4)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PString("phong");
          // <none>@334
          alloc_array([missing expr], 4)[1] = {childs: null, name: "ShadingModel", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 4)[2] = {childs: null, name: "MultiLayer", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("EmissiveColor");
          alloc_array([missing expr], 7)[1] = PString("Color");
          alloc_array([missing expr], 7)[2] = PString("");
          alloc_array([missing expr], 7)[3] = PString("A");
          alloc_array([missing expr], 7)[4] = PFloat(1);
          alloc_array([missing expr], 7)[5] = PFloat(1);
          alloc_array([missing expr], 7)[6] = PFloat(1);
          // <none>@334
          alloc_array([missing expr], 18)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("EmissiveFactor");
          alloc_array([missing expr], 5)[1] = PString("Number");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("A");
          alloc_array([missing expr], 5)[4] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("AmbientColor");
          alloc_array([missing expr], 7)[1] = PString("Color");
          alloc_array([missing expr], 7)[2] = PString("");
          alloc_array([missing expr], 7)[3] = PString("A");
          alloc_array([missing expr], 7)[4] = PFloat(0.05);
          alloc_array([missing expr], 7)[5] = PFloat(0.05);
          alloc_array([missing expr], 7)[6] = PFloat(0.05);
          // <none>@334
          alloc_array([missing expr], 18)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("AmbientFactor");
          alloc_array([missing expr], 5)[1] = PString("Number");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("A");
          alloc_array([missing expr], 5)[4] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("DiffuseColor");
          alloc_array([missing expr], 7)[1] = PString("Color");
          alloc_array([missing expr], 7)[2] = PString("");
          alloc_array([missing expr], 7)[3] = PString("A");
          alloc_array([missing expr], 7)[4] = PFloat(0.8);
          alloc_array([missing expr], 7)[5] = PFloat(0.8);
          alloc_array([missing expr], 7)[6] = PFloat(0.8);
          // <none>@334
          alloc_array([missing expr], 18)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("BumpFactor");
          alloc_array([missing expr], 5)[1] = PString("double");
          alloc_array([missing expr], 5)[2] = PString("Number");
          alloc_array([missing expr], 5)[3] = PString("");
          alloc_array([missing expr], 5)[4] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("SpecularColor");
          alloc_array([missing expr], 7)[1] = PString("Color");
          alloc_array([missing expr], 7)[2] = PString("");
          alloc_array([missing expr], 7)[3] = PString("A");
          alloc_array([missing expr], 7)[4] = PFloat(0.8);
          alloc_array([missing expr], 7)[5] = PFloat(0.8);
          alloc_array([missing expr], 7)[6] = PFloat(0.8);
          // <none>@334
          alloc_array([missing expr], 18)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("SpecularFactor");
          alloc_array([missing expr], 5)[1] = PString("Number");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("A");
          alloc_array([missing expr], 5)[4] = PFloat(0.25);
          // <none>@334
          alloc_array([missing expr], 18)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("ShininessExponent");
          alloc_array([missing expr], 5)[1] = PString("Number");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("A");
          alloc_array([missing expr], 5)[4] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("ReflectionColor");
          alloc_array([missing expr], 7)[1] = PString("Color");
          alloc_array([missing expr], 7)[2] = PString("");
          alloc_array([missing expr], 7)[3] = PString("A");
          alloc_array([missing expr], 7)[4] = PFloat(0.8);
          alloc_array([missing expr], 7)[5] = PFloat(0.8);
          alloc_array([missing expr], 7)[6] = PFloat(0.8);
          // <none>@334
          alloc_array([missing expr], 18)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("ReflectionFactor");
          alloc_array([missing expr], 5)[1] = PString("Number");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("A");
          alloc_array([missing expr], 5)[4] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("Shininess");
          alloc_array([missing expr], 5)[1] = PString("Number");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("A");
          alloc_array([missing expr], 5)[4] = PInt(25);
          // <none>@334
          alloc_array([missing expr], 18)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("Emissive");
          alloc_array([missing expr], 7)[1] = PString("Vector3D");
          alloc_array([missing expr], 7)[2] = PString("Vector");
          alloc_array([missing expr], 7)[3] = PString("");
          alloc_array([missing expr], 7)[4] = PInt(0);
          alloc_array([missing expr], 7)[5] = PInt(0);
          alloc_array([missing expr], 7)[6] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("Ambient");
          alloc_array([missing expr], 7)[1] = PString("Vector3D");
          alloc_array([missing expr], 7)[2] = PString("Vector");
          alloc_array([missing expr], 7)[3] = PString("");
          alloc_array([missing expr], 7)[4] = PInt(0);
          alloc_array([missing expr], 7)[5] = PInt(0);
          alloc_array([missing expr], 7)[6] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[13] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("Diffuse");
          alloc_array([missing expr], 7)[1] = PString("Vector3D");
          alloc_array([missing expr], 7)[2] = PString("Vector");
          alloc_array([missing expr], 7)[3] = PString("");
          alloc_array([missing expr], 7)[4] = PFloat(0.8);
          alloc_array([missing expr], 7)[5] = PFloat(0.8);
          alloc_array([missing expr], 7)[6] = PFloat(0.8);
          // <none>@334
          alloc_array([missing expr], 18)[14] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 7)[0] = PString("Specular");
          alloc_array([missing expr], 7)[1] = PString("Vector3D");
          alloc_array([missing expr], 7)[2] = PString("Vector");
          alloc_array([missing expr], 7)[3] = PString("");
          alloc_array([missing expr], 7)[4] = PFloat(0.2);
          alloc_array([missing expr], 7)[5] = PFloat(0.2);
          alloc_array([missing expr], 7)[6] = PFloat(0.2);
          // <none>@334
          alloc_array([missing expr], 18)[15] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("Opacity");
          alloc_array([missing expr], 5)[1] = PString("double");
          alloc_array([missing expr], 5)[2] = PString("Number");
          alloc_array([missing expr], 5)[3] = PString("");
          alloc_array([missing expr], 5)[4] = PInt(1);
          // <none>@334
          alloc_array([missing expr], 18)[16] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("Reflectivity");
          alloc_array([missing expr], 5)[1] = PString("double");
          alloc_array([missing expr], 5)[2] = PString("Number");
          alloc_array([missing expr], 5)[3] = PString("");
          alloc_array([missing expr], 5)[4] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 18)[17] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // <none>@334
          alloc_array([missing expr], 4)[3] = {childs: <none>(alloc_array([missing expr], 18)), name: "Properties70", props: null};
          // <none>@334
          var material = {childs: <none>(alloc_array([missing expr], 4)), name: "Material", props: <none>(alloc_array([missing expr], 3))};
          // push@64
        }
        // __add__@21
        // push@559
        if (infos.lib == null) {
          continue;
        }
        // check@14
        if (h3d.prim.$HMDModel.check(mesh.primitive)) {
          var hmd = mesh.primitive;
        }
        hmd = null;
        if (hmd != null) {
          // getMaterialIndexCount@4693
          var count = hmd.getMaterialIndexCount(idx, null);
          i = 0;
          while (count / 3 > i) {
            i++;
            // push@302
          }
        }
        var textures = new hl.types.ArrayDyn@122();
        while (infos.lib.header.materials.length > 0) {
          if (infos.lib.header.materials.length <= 0) {
            var matData = null;
          }
          matData = infos.lib.header.materials.array[0];
          0++;
          if (matData.name == mat.name) {
            if (matData.diffuseTexture != null) {
              // lastIndexOf@6
              // substr@8
              // resolvePathImpl@36578
              // push@559
            }
            if (matData.normalMap != null) {
              // lastIndexOf@6
              // substr@8
              // resolvePathImpl@36578
              // push@559
            }
            if (matData.specularTexture != null) {
              // lastIndexOf@6
              // substr@8
              // resolvePathImpl@36578
              // push@559
            }
          }
        }
        while (textures.get_length() > 0) {
          // get_length@552
          var t = textures.array(0);
          0++;
          var textureId = object.2();
          if (t["property"] == "DiffuseColor") {
          }
          if (t["property"] == "NormalMap") {
          }
          // __add__@21
          var textureProperty = "" + "specular_texture";
          // string@388
          // __add__@21
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = PInt(textureId);
          // __add__@21
          alloc_array([missing expr], 3)[1] = PString("Texture::" + textureProperty);
          alloc_array([missing expr], 3)[2] = PString("Clip");
          // <none>@334
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PString("TextureVideoClip");
          // <none>@334
          alloc_array([missing expr], 11)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PInt(202);
          // <none>@334
          alloc_array([missing expr], 11)[1] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          // __add__@21
          alloc_array([missing expr], 1)[0] = PString("Texture::" + textureProperty);
          // <none>@334
          alloc_array([missing expr], 11)[2] = {childs: null, name: "TextureName", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("UseMaterial");
          alloc_array([missing expr], 5)[1] = PString("bool");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("");
          alloc_array([missing expr], 5)[4] = PInt(1);
          // <none>@334
          alloc_array([missing expr], 2)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // alloc_array@333
          alloc_array([missing expr], 5)[0] = PString("AlphaSource");
          alloc_array([missing expr], 5)[1] = PString("enum");
          alloc_array([missing expr], 5)[2] = PString("");
          alloc_array([missing expr], 5)[3] = PString("");
          alloc_array([missing expr], 5)[4] = PInt(2);
          // <none>@334
          alloc_array([missing expr], 2)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
          // <none>@334
          alloc_array([missing expr], 11)[3] = {childs: <none>(alloc_array([missing expr], 2)), name: "Properties70", props: null};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PString("Video::" + string(t["name"]));
          // <none>@334
          alloc_array([missing expr], 11)[4] = {childs: null, name: "Media", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PString(t["path"]);
          // <none>@334
          alloc_array([missing expr], 11)[5] = {childs: null, name: "FileName", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PString("");
          // <none>@334
          alloc_array([missing expr], 11)[6] = {childs: null, name: "RelativeFilename", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = PFloat(0);
          alloc_array([missing expr], 2)[1] = PFloat(0);
          // <none>@334
          alloc_array([missing expr], 11)[7] = {childs: null, name: "ModelUVTranslation", props: <none>(alloc_array([missing expr], 2))};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = PFloat(1);
          alloc_array([missing expr], 2)[1] = PFloat(1);
          // <none>@334
          alloc_array([missing expr], 11)[8] = {childs: null, name: "ModelUVScaling", props: <none>(alloc_array([missing expr], 2))};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = PString("None");
          // <none>@334
          alloc_array([missing expr], 11)[9] = {childs: null, name: "Texture_Alpha_Source", props: <none>(alloc_array([missing expr], 1))};
          // alloc_array@333
          alloc_array([missing expr], 4)[0] = PInt(0);
          alloc_array([missing expr], 4)[1] = PInt(0);
          alloc_array([missing expr], 4)[2] = PInt(0);
          alloc_array([missing expr], 4)[3] = PInt(0);
          // <none>@334
          alloc_array([missing expr], 11)[10] = {childs: null, name: "Cropping", props: <none>(alloc_array([missing expr], 4))};
          // <none>@334
          var texture = {childs: <none>(alloc_array([missing expr], 11)), name: "Texture", props: <none>(alloc_array([missing expr], 3))};
          // push@64
          // string@388
          // __add__@21
          // push@559
          var videoId = -1;
          // get_length@552
          while (object.0.get_length() > 0) {
            idx = 0;
            idx++;
            // string@388
            // __add__@21
            if (object.0.array(idx)["name"] == "__video" + string(t["name"])) {
              videoId = object.0.array(idx)["id"];
              break;
            }
          }
          if (videoId == -1) {
            videoId = object.2();
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = PInt(videoId);
            // string@388
            // __add__@21
            alloc_array([missing expr], 3)[1] = PString("Video::" + string(t["name"]));
            alloc_array([missing expr], 3)[2] = PString("Clip");
            // <none>@334
            // alloc_array@333
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = PString("Clip");
            // <none>@334
            alloc_array([missing expr], 5)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
            // alloc_array@333
            // alloc_array@333
            alloc_array([missing expr], 4)[0] = PString("KString");
            alloc_array([missing expr], 4)[1] = PString("XRefUrl");
            alloc_array([missing expr], 4)[2] = PString("");
            alloc_array([missing expr], 4)[3] = PString(t["path"]);
            // <none>@334
            alloc_array([missing expr], 1)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 4))};
            // <none>@334
            alloc_array([missing expr], 5)[1] = {childs: <none>(alloc_array([missing expr], 1)), name: "Properties70", props: null};
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = PInt(0);
            // <none>@334
            alloc_array([missing expr], 5)[2] = {childs: null, name: "UseMipMap", props: <none>(alloc_array([missing expr], 1))};
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = PString(t["path"]);
            // <none>@334
            alloc_array([missing expr], 5)[3] = {childs: null, name: "FileName", props: <none>(alloc_array([missing expr], 1))};
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = PString("");
            // <none>@334
            alloc_array([missing expr], 5)[4] = {childs: null, name: "RelativeFilename", props: <none>(alloc_array([missing expr], 1))};
            // <none>@334
            var video = {childs: <none>(alloc_array([missing expr], 5)), name: "Video", props: <none>(alloc_array([missing expr], 3))};
            // push@64
          }
          // string@388
          // __add__@21
          // push@559
        }
      }
      var geometryId = object.2();
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = PInt(geometryId);
      // __add__@21
      alloc_array([missing expr], 3)[1] = PString("Geometry::" + mesh.name);
      alloc_array([missing expr], 3)[2] = PString("Mesh");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PFloats(vertices);
      // <none>@334
      alloc_array([missing expr], 4)[0] = {childs: null, name: "Vertices", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInts(indexes);
      // <none>@334
      alloc_array([missing expr], 4)[1] = {childs: null, name: "PolygonVertexIndex", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(124);
      // <none>@334
      alloc_array([missing expr], 4)[2] = {childs: null, name: "GeometryVersion", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(0);
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(101);
      // <none>@334
      alloc_array([missing expr], 5)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("");
      // <none>@334
      alloc_array([missing expr], 5)[1] = {childs: null, name: "Name", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("ByVertice");
      // <none>@334
      alloc_array([missing expr], 5)[2] = {childs: null, name: "MappingInformationType", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("Direct");
      // <none>@334
      alloc_array([missing expr], 5)[3] = {childs: null, name: "ReferenceInformationType", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PFloats(normals);
      // <none>@334
      alloc_array([missing expr], 5)[4] = {childs: null, name: "Normals", props: <none>(alloc_array([missing expr], 1))};
      // <none>@334
      alloc_array([missing expr], 4)[3] = {childs: <none>(alloc_array([missing expr], 5)), name: "LayerElementNormal", props: <none>(alloc_array([missing expr], 1))};
      // <none>@334
      var geometry = {childs: <none>(alloc_array([missing expr], 4)), name: "Geometry", props: <none>(alloc_array([missing expr], 3))};
      if (materialIndexes.length > 0) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(0);
        // <none>@334
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(101);
        // <none>@334
        alloc_array([missing expr], 5)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("");
        // <none>@334
        alloc_array([missing expr], 5)[1] = {childs: null, name: "Name", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("ByPolygon");
        // <none>@334
        alloc_array([missing expr], 5)[2] = {childs: null, name: "MappingInformationType", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("IndexToDirect");
        // <none>@334
        alloc_array([missing expr], 5)[3] = {childs: null, name: "ReferenceInformationType", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInts(materialIndexes);
        // <none>@334
        alloc_array([missing expr], 5)[4] = {childs: null, name: "Materials", props: <none>(alloc_array([missing expr], 1))};
        // <none>@334
        // push@64
      }
      while (uvs.length > 0) {
        if (uvs.length <= 0) {
          var uv = null;
        }
        uv = uvs.array[0];
        idx = 0;
        idx++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(idx);
        // <none>@334
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(101);
        // <none>@334
        alloc_array([missing expr], 5)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        // itos@24
        // __alloc__@16
        // __add__@21
        alloc_array([missing expr], 1)[0] = PString("UVMap" + idx);
        // <none>@334
        alloc_array([missing expr], 5)[1] = {childs: null, name: "Name", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("ByVertice");
        // <none>@334
        alloc_array([missing expr], 5)[2] = {childs: null, name: "MappingInformationType", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("Direct");
        // <none>@334
        alloc_array([missing expr], 5)[3] = {childs: null, name: "ReferenceInformationType", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PFloats(uv);
        // <none>@334
        alloc_array([missing expr], 5)[4] = {childs: null, name: "UV", props: <none>(alloc_array([missing expr], 1))};
        // <none>@334
        // push@64
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(0);
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(100);
      // <none>@334
      alloc_array([missing expr], 4)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("LayerElementNormal");
      // <none>@334
      alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
      // <none>@334
      alloc_array([missing expr], 4)[1] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("LayerElementMaterial");
      // <none>@334
      alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
      // <none>@334
      alloc_array([missing expr], 4)[2] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("LayerElementUV");
      // <none>@334
      alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
      // <none>@334
      alloc_array([missing expr], 4)[3] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
      // <none>@334
      // push@64
      while (reg82.length > 0) {
        if (reg82.length <= 0) {
          uv = null;
        }
        uv = reg82.array[0];
        idx = 0;
        idx++;
        if (idx == 0) {
          continue;
        }
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(idx);
        // <none>@334
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(100);
        // <none>@334
        alloc_array([missing expr], 2)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("LayerElementUV");
        // <none>@334
        alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(idx);
        // <none>@334
        alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
        // <none>@334
        alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
        // <none>@334
        // push@64
      }
      // push@64
      // push@559
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var build = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = params;
    // closure capture
    <construct0>().1 = objectRegistry;
    // closure capture
    <construct0>().2 = nextFreeId;
    // closure capture
    <construct0>().3 = buildObject;
    // closure capture
    <construct0>().4 = build;
    // closure : <none>@36592
    if (build.length <= 0) {
      // __expand@84
      build.__expand(0);
    }
    build.array[0] = (objects: other, parentId: hl.types.ArrayObj, _: Int) -> {
      while (parentId.length > 0) {
        if (parentId.length <= 0) {
          var o = null;
        }
        o = parentId.array[0];
        0++;
        if (objects.2.length <= 0) {
          var objectId = 0;
        }
        objectId = objects.2.bytes[objectId << 2];
        if (objects.2.length <= 0) {
        }
        // push@559
        if (reg2 == 0) {
        }
        objects.3(o, objects.0, false);
        if (objects.4.length <= 0) {
        }
        objects.4.array[0](o.children, objectId);
      }
    };
    if (build.length <= 0) {
    }
    build.array[0](objects, 0);
    return objectsNode;
  }

  function buildConnections(_: hl.types.ArrayDyn): other {
    // alloc_array@333
    // <none>@334
    var connections = {childs: <none>(alloc_array([missing expr], 0)), name: "Connections", props: null};
    while (objectRegistry.get_length() > 0) {
      // get_length@552
      var o = objectRegistry.array(0);
      0++;
      // alloc_array@333
      // string@388
      // __add__@21
      alloc_array([missing expr], 3)[0] = PString("O" + string(o["type"]));
      alloc_array([missing expr], 3)[1] = PInt(o["id"]);
      alloc_array([missing expr], 3)[2] = PInt(o["parentId"]);
      // <none>@334
      var connection = {childs: null, name: "C", props: <none>(alloc_array([missing expr], 3))};
      if (o["property"] != null) {
        // push@64
      }
      // push@64
    }
    return connections;
  }

  function write(params: hl.types.ArrayObj, _: Dynamic) {
    var old = this.out;
    var header = new haxe.io.BytesOutput@6880();
    this.out = header;
    var objectRegistry = new hl.types.ArrayDyn@122();
    // writeHeader@36582
    this.writeHeader();
    // buildHeaderExtension@36583
    // writeNode@36580
    this.writeNode(this.buildHeaderExtension(), null);
    // buildGlobalSettings@36584
    // writeNode@36580
    this.writeNode(this.buildGlobalSettings(), null);
    // buildDefinitions@36585
    // writeNode@36580
    this.writeNode(this.buildDefinitions(objects), null);
    // buildObjects@36586
    // writeNode@36580
    this.writeNode(this.buildObjects(objects, params, objectRegistry), null);
    // buildConnections@36587
    // writeNode@36580
    this.writeNode(this.buildConnections(objectRegistry), null);
    // getBytes@16676
    var bytes = header.getBytes();
    this.out = old;
    // write@466
    this.out.write(bytes);
  }

  function export(destinationPath: hl.types.ArrayObj, callb: <none>, params: Function, _: other) {
    if (this.out == null) {
      this.out = new haxe.io.BytesOutput@6880();
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var clean = <none>(alloc_array([missing expr], 1));
    // closure : <none>@36593
    if (clean.length <= 0) {
      // __expand@84
      clean.__expand(0);
    }
    clean.array[0] = clean.<none>;
    var roots = new hl.types.ArrayObj@45();
    while (toExport.length > 0) {
      if (toExport.length <= 0) {
        var o = null;
      }
      o = toExport.array[0];
      0++;
      if (clean.length <= 0) {
      }
      var t = clean.array[0](o);
      if (t != null) {
        // push@64
      }
    }
    if (destinationPath != null) {
      var out = new haxe.io.BytesOutput@6880();
      // write@36588
      new hxd.fmt.fbx.Writer@30813(out).write(roots, params);
      // getBytes@16676
      // saveBytes@15995
      saveBytes(destinationPath, out.getBytes());
      callb();
    }
  }
}

static function <none>(_: hl.types.ArrayBytes_Int): Int {
  if (reg0.length <= 0) {
    // __expand@332
    reg0.__expand(0);
  }
  reg0.bytes[0 << 2]++;
  reg0.bytes[0 << 2] = reg0.bytes[0 << 2];
  if (reg0.length <= 0) {
  }
  return reg0.bytes[0 << 2] - 1;
}

static function <none>(object: other, params: h3d.scene.Object, isRoot: Dynamic, _: Bool) {
  var modelId = object.2();
  // getTransform@3946
  var modelTransform = params.getTransform(null);
  if (reg3) {
    var q = new h3d.Quat@656(null, null, null, null);
    if (isRoot["forward"] == "0") {
      if (isRoot["forwardSign"] == "1") {
        if (isRoot["up"] == "2") {
        }
      }
    }
    if (isRoot["upSign"] == "1") {
      q = new h3d.Quat@656(0, 0, 0);
    } else {
      if (isRoot["forward"] == "0") {
        if (isRoot["forwardSign"] == "-1") {
          if (isRoot["up"] == "2") {
          }
        }
      }
      if (isRoot["upSign"] == "1") {
        // initRotation@4351
        q.initRotation(0, 0, 1.5707963267948966);
      } else {
        // thrown@23
        throw thrown("Export params not yet implemented")
      }
    }
    // toMatrix@4363
    // multiply@4170
    new h3d.MatrixImpl@649().multiply(modelTransform, q.toMatrix(null));
    modelTransform = new h3d.MatrixImpl@649();
  }
  if (params.defaultTransform != null) {
    // multiply@4170
    new h3d.MatrixImpl@649().multiply(params.defaultTransform, modelTransform);
    modelTransform = new h3d.MatrixImpl@649();
  }
  modelTransform._12 = -modelTransform._12;
  modelTransform._13 = -modelTransform._13;
  modelTransform._21 = -modelTransform._21;
  modelTransform._31 = -modelTransform._31;
  modelTransform._41 = -modelTransform._41;
  // __add__@21
  // check@14
  if (h3d.scene.$Mesh.check(params)) {
  }
  if (null != null) {
  }
  // alloc_array@333
  alloc_array([missing expr], 7)[0] = PString("Lcl Rotation");
  alloc_array([missing expr], 7)[1] = PString("Lcl Rotation");
  alloc_array([missing expr], 7)[2] = PString("");
  alloc_array([missing expr], 7)[3] = PString("A");
  // getEulerAngles@4187
  alloc_array([missing expr], 7)[4] = PFloat(modelTransform.getEulerAngles().x * 180 / 3.141592653589793);
  // getEulerAngles@4187
  alloc_array([missing expr], 7)[5] = PFloat(modelTransform.getEulerAngles().y * 180 / 3.141592653589793);
  // getEulerAngles@4187
  alloc_array([missing expr], 7)[6] = PFloat(modelTransform.getEulerAngles().z * 180 / 3.141592653589793);
  // <none>@334
  // math_sqrt@15808
  // math_sqrt@15808
  // math_sqrt@15808
  // math_sqrt@15808
  // math_sqrt@15808
  // math_sqrt@15808
  // math_sqrt@15808
  // math_sqrt@15808
  // math_sqrt@15808
  // alloc_array@333
  alloc_array([missing expr], 3)[0] = PInt(modelId);
  alloc_array([missing expr], 3)[1] = PString("Model::" + params.name);
  alloc_array([missing expr], 3)[2] = PString("Null");
  // <none>@334
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(232);
  // <none>@334
  alloc_array([missing expr], 2)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 5)[0] = PString("InheritType");
  alloc_array([missing expr], 5)[1] = PString("enum");
  alloc_array([missing expr], 5)[2] = PString("");
  alloc_array([missing expr], 5)[3] = PString("");
  alloc_array([missing expr], 5)[4] = PInt(1);
  // <none>@334
  alloc_array([missing expr], 5)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
  // alloc_array@333
  alloc_array([missing expr], 5)[0] = PString("DefaultAttributeIndex");
  alloc_array([missing expr], 5)[1] = PString("int");
  alloc_array([missing expr], 5)[2] = PString("Integer");
  alloc_array([missing expr], 5)[3] = PString("");
  alloc_array([missing expr], 5)[4] = PInt(0);
  // <none>@334
  alloc_array([missing expr], 5)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
  // alloc_array@333
  alloc_array([missing expr], 7)[0] = PString("Lcl Translation");
  alloc_array([missing expr], 7)[1] = PString("Lcl Translation");
  alloc_array([missing expr], 7)[2] = PString("");
  alloc_array([missing expr], 7)[3] = PString("A");
  alloc_array([missing expr], 7)[4] = PFloat(modelTransform._41);
  alloc_array([missing expr], 7)[5] = PFloat(modelTransform._42);
  alloc_array([missing expr], 7)[6] = PFloat(modelTransform._43);
  // <none>@334
  alloc_array([missing expr], 5)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
  alloc_array([missing expr], 5)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
  // alloc_array@333
  alloc_array([missing expr], 7)[0] = PString("Lcl Scaling");
  alloc_array([missing expr], 7)[1] = PString("Lcl Scaling");
  alloc_array([missing expr], 7)[2] = PString("");
  alloc_array([missing expr], 7)[3] = PString("A");
  alloc_array([missing expr], 7)[4] = PFloat(math_sqrt(modelTransform._11 * modelTransform._11 + modelTransform._12 * modelTransform._12 + modelTransform._13 * modelTransform._13) * -1);
  alloc_array([missing expr], 7)[5] = PFloat(math_sqrt(modelTransform._21 * modelTransform._21 + modelTransform._22 * modelTransform._22 + modelTransform._23 * modelTransform._23) * -1);
  alloc_array([missing expr], 7)[6] = PFloat(math_sqrt(modelTransform._31 * modelTransform._31 + modelTransform._32 * modelTransform._32 + modelTransform._33 * modelTransform._33) * -1);
  // <none>@334
  alloc_array([missing expr], 5)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
  // <none>@334
  alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 5)), name: "Properties70", props: null};
  // <none>@334
  var model = {childs: <none>(alloc_array([missing expr], 2)), name: "Model", props: <none>(alloc_array([missing expr], 3))};
  // push@64
  // check@14
  var mesh = if (h3d.scene.$Mesh.check(params)) {
    params;
  } else {
    null;
  };
  if (mesh == null) {
    return;
  }
  var vertices = new hl.types.ArrayBytes_Float@36();
  var normals = new hl.types.ArrayBytes_Float@36();
  var uvs = new hl.types.ArrayObj@45();
  var indexes = new hl.types.ArrayBytes_Int@28();
  // getPrimitiveInfos@36576
  var infos = getPrimitiveInfos(mesh.primitive, null, null);
  var idxVertex = 0;
  while (infos.vertexBuffer.length > idxVertex) {
    if (infos.vertexBuffer.length <= idxVertex) {
    }
    // push@166
    if (infos.vertexBuffer.length <= idxVertex + 1) {
    }
    // push@166
    if (infos.vertexBuffer.length <= idxVertex + 2) {
    }
    // push@166
    var curIndex = idxVertex + 3;
    // hasInput@2700
    if (infos.vertexFormat.hasInput("normal", null)) {
      if (infos.vertexBuffer.length <= curIndex) {
      }
      // push@166
      if (infos.vertexBuffer.length <= curIndex + 1) {
      }
      // push@166
      if (infos.vertexBuffer.length <= curIndex + 2) {
      }
      // push@166
      curIndex = curIndex + 3;
    }
    // hasInput@2700
    if (infos.vertexFormat.hasInput("tangent", null)) {
      curIndex = curIndex + 3;
    }
    var uvIdx = 0;
    if (uvIdx == 0) {
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    var uvInput = "uv" + "" + uvIdx + 1;
    while (infos.vertexFormat.hasInput(uvInput, null)) {
      // hasInput@2700
      if (uvIdx + 1 > uvs.length) {
        // push@64
      }
      if (uvs.length <= uvIdx) {
      }
      if (infos.vertexBuffer.length <= curIndex) {
      }
      // push@166
      if (uvs.length <= uvIdx) {
      }
      if (infos.vertexBuffer.length <= curIndex + 1) {
      }
      // push@166
      curIndex = curIndex + 2;
      uvIdx++;
      if (uvIdx == 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      uvInput = "uv" + "" + uvIdx + 1;
    }
    idxVertex = idxVertex + infos.vertexFormat.stride;
  }
  var idxIndex = 0;
  while (infos.indexesBuffer.length > idxIndex) {
    if (infos.indexesBuffer.length <= idxIndex + 1) {
    }
    // push@302
    if (infos.indexesBuffer.length <= idxIndex) {
    }
    // push@302
    if (infos.indexesBuffer.length <= idxIndex + 2) {
    }
    // push@302
    idxIndex = idxIndex + 3;
  }
  var meshMaterials = mesh.children(null, null);
  // alloc_bytes@14396
  // allocI32@53
  var materialIndexes = allocI32(alloc_bytes(0), 0);
  while (meshMaterials.length > 0) {
    if (meshMaterials.length <= 0) {
    }
    reg69++;
    var idx = 0;
    var mat = meshMaterials.array[0];
    var materialId = -1;
    // get_length@552
    while (object.0.get_length() > 0) {
      var i = 0;
      i++;
      // __add__@21
      if (object.0.array(i)["name"] == "__mat" + mat.name) {
        materialId = object.0.array(i)["id"];
        break;
      }
    }
    if (materialId == -1) {
      materialId = object.2();
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = PInt(materialId);
      // __add__@21
      alloc_array([missing expr], 3)[1] = PString("Material::" + mat.name);
      alloc_array([missing expr], 3)[2] = PString("");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(102);
      // <none>@334
      alloc_array([missing expr], 4)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("phong");
      // <none>@334
      alloc_array([missing expr], 4)[1] = {childs: null, name: "ShadingModel", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 4)[2] = {childs: null, name: "MultiLayer", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("EmissiveColor");
      alloc_array([missing expr], 7)[1] = PString("Color");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(1);
      alloc_array([missing expr], 7)[5] = PFloat(1);
      alloc_array([missing expr], 7)[6] = PFloat(1);
      // <none>@334
      alloc_array([missing expr], 18)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("EmissiveFactor");
      alloc_array([missing expr], 5)[1] = PString("Number");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("A");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("AmbientColor");
      alloc_array([missing expr], 7)[1] = PString("Color");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(0.05);
      alloc_array([missing expr], 7)[5] = PFloat(0.05);
      alloc_array([missing expr], 7)[6] = PFloat(0.05);
      // <none>@334
      alloc_array([missing expr], 18)[2] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("AmbientFactor");
      alloc_array([missing expr], 5)[1] = PString("Number");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("A");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[3] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("DiffuseColor");
      alloc_array([missing expr], 7)[1] = PString("Color");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(0.8);
      alloc_array([missing expr], 7)[5] = PFloat(0.8);
      alloc_array([missing expr], 7)[6] = PFloat(0.8);
      // <none>@334
      alloc_array([missing expr], 18)[4] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("BumpFactor");
      alloc_array([missing expr], 5)[1] = PString("double");
      alloc_array([missing expr], 5)[2] = PString("Number");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[5] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("SpecularColor");
      alloc_array([missing expr], 7)[1] = PString("Color");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(0.8);
      alloc_array([missing expr], 7)[5] = PFloat(0.8);
      alloc_array([missing expr], 7)[6] = PFloat(0.8);
      // <none>@334
      alloc_array([missing expr], 18)[6] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("SpecularFactor");
      alloc_array([missing expr], 5)[1] = PString("Number");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("A");
      alloc_array([missing expr], 5)[4] = PFloat(0.25);
      // <none>@334
      alloc_array([missing expr], 18)[7] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("ShininessExponent");
      alloc_array([missing expr], 5)[1] = PString("Number");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("A");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[8] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("ReflectionColor");
      alloc_array([missing expr], 7)[1] = PString("Color");
      alloc_array([missing expr], 7)[2] = PString("");
      alloc_array([missing expr], 7)[3] = PString("A");
      alloc_array([missing expr], 7)[4] = PFloat(0.8);
      alloc_array([missing expr], 7)[5] = PFloat(0.8);
      alloc_array([missing expr], 7)[6] = PFloat(0.8);
      // <none>@334
      alloc_array([missing expr], 18)[9] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("ReflectionFactor");
      alloc_array([missing expr], 5)[1] = PString("Number");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("A");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[10] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Shininess");
      alloc_array([missing expr], 5)[1] = PString("Number");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("A");
      alloc_array([missing expr], 5)[4] = PInt(25);
      // <none>@334
      alloc_array([missing expr], 18)[11] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Emissive");
      alloc_array([missing expr], 7)[1] = PString("Vector3D");
      alloc_array([missing expr], 7)[2] = PString("Vector");
      alloc_array([missing expr], 7)[3] = PString("");
      alloc_array([missing expr], 7)[4] = PInt(0);
      alloc_array([missing expr], 7)[5] = PInt(0);
      alloc_array([missing expr], 7)[6] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[12] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Ambient");
      alloc_array([missing expr], 7)[1] = PString("Vector3D");
      alloc_array([missing expr], 7)[2] = PString("Vector");
      alloc_array([missing expr], 7)[3] = PString("");
      alloc_array([missing expr], 7)[4] = PInt(0);
      alloc_array([missing expr], 7)[5] = PInt(0);
      alloc_array([missing expr], 7)[6] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[13] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Diffuse");
      alloc_array([missing expr], 7)[1] = PString("Vector3D");
      alloc_array([missing expr], 7)[2] = PString("Vector");
      alloc_array([missing expr], 7)[3] = PString("");
      alloc_array([missing expr], 7)[4] = PFloat(0.8);
      alloc_array([missing expr], 7)[5] = PFloat(0.8);
      alloc_array([missing expr], 7)[6] = PFloat(0.8);
      // <none>@334
      alloc_array([missing expr], 18)[14] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 7)[0] = PString("Specular");
      alloc_array([missing expr], 7)[1] = PString("Vector3D");
      alloc_array([missing expr], 7)[2] = PString("Vector");
      alloc_array([missing expr], 7)[3] = PString("");
      alloc_array([missing expr], 7)[4] = PFloat(0.2);
      alloc_array([missing expr], 7)[5] = PFloat(0.2);
      alloc_array([missing expr], 7)[6] = PFloat(0.2);
      // <none>@334
      alloc_array([missing expr], 18)[15] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 7))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Opacity");
      alloc_array([missing expr], 5)[1] = PString("double");
      alloc_array([missing expr], 5)[2] = PString("Number");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(1);
      // <none>@334
      alloc_array([missing expr], 18)[16] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("Reflectivity");
      alloc_array([missing expr], 5)[1] = PString("double");
      alloc_array([missing expr], 5)[2] = PString("Number");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 18)[17] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // <none>@334
      alloc_array([missing expr], 4)[3] = {childs: <none>(alloc_array([missing expr], 18)), name: "Properties70", props: null};
      // <none>@334
      var material = {childs: <none>(alloc_array([missing expr], 4)), name: "Material", props: <none>(alloc_array([missing expr], 3))};
      // push@64
    }
    // __add__@21
    // push@559
    if (infos.lib == null) {
      continue;
    }
    // check@14
    if (h3d.prim.$HMDModel.check(mesh.primitive)) {
      var hmd = mesh.primitive;
    }
    hmd = null;
    if (hmd != null) {
      // getMaterialIndexCount@4693
      var count = hmd.getMaterialIndexCount(idx, null);
      i = 0;
      while (count / 3 > i) {
        i++;
        // push@302
      }
    }
    var textures = new hl.types.ArrayDyn@122();
    while (infos.lib.header.materials.length > 0) {
      if (infos.lib.header.materials.length <= 0) {
        var matData = null;
      }
      matData = infos.lib.header.materials.array[0];
      0++;
      if (matData.name == mat.name) {
        if (matData.diffuseTexture != null) {
          // lastIndexOf@6
          // substr@8
          // resolvePathImpl@36578
          // push@559
        }
        if (matData.normalMap != null) {
          // lastIndexOf@6
          // substr@8
          // resolvePathImpl@36578
          // push@559
        }
        if (matData.specularTexture != null) {
          // lastIndexOf@6
          // substr@8
          // resolvePathImpl@36578
          // push@559
        }
      }
    }
    while (textures.get_length() > 0) {
      // get_length@552
      var t = textures.array(0);
      0++;
      var textureId = object.2();
      if (t["property"] == "DiffuseColor") {
      }
      if (t["property"] == "NormalMap") {
      }
      // __add__@21
      var textureProperty = "" + "specular_texture";
      // string@388
      // __add__@21
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = PInt(textureId);
      // __add__@21
      alloc_array([missing expr], 3)[1] = PString("Texture::" + textureProperty);
      alloc_array([missing expr], 3)[2] = PString("Clip");
      // <none>@334
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("TextureVideoClip");
      // <none>@334
      alloc_array([missing expr], 11)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PInt(202);
      // <none>@334
      alloc_array([missing expr], 11)[1] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      // __add__@21
      alloc_array([missing expr], 1)[0] = PString("Texture::" + textureProperty);
      // <none>@334
      alloc_array([missing expr], 11)[2] = {childs: null, name: "TextureName", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("UseMaterial");
      alloc_array([missing expr], 5)[1] = PString("bool");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(1);
      // <none>@334
      alloc_array([missing expr], 2)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = PString("AlphaSource");
      alloc_array([missing expr], 5)[1] = PString("enum");
      alloc_array([missing expr], 5)[2] = PString("");
      alloc_array([missing expr], 5)[3] = PString("");
      alloc_array([missing expr], 5)[4] = PInt(2);
      // <none>@334
      alloc_array([missing expr], 2)[1] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 5))};
      // <none>@334
      alloc_array([missing expr], 11)[3] = {childs: <none>(alloc_array([missing expr], 2)), name: "Properties70", props: null};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("Video::" + string(t["name"]));
      // <none>@334
      alloc_array([missing expr], 11)[4] = {childs: null, name: "Media", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString(t["path"]);
      // <none>@334
      alloc_array([missing expr], 11)[5] = {childs: null, name: "FileName", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("");
      // <none>@334
      alloc_array([missing expr], 11)[6] = {childs: null, name: "RelativeFilename", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = PFloat(0);
      alloc_array([missing expr], 2)[1] = PFloat(0);
      // <none>@334
      alloc_array([missing expr], 11)[7] = {childs: null, name: "ModelUVTranslation", props: <none>(alloc_array([missing expr], 2))};
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = PFloat(1);
      alloc_array([missing expr], 2)[1] = PFloat(1);
      // <none>@334
      alloc_array([missing expr], 11)[8] = {childs: null, name: "ModelUVScaling", props: <none>(alloc_array([missing expr], 2))};
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PString("None");
      // <none>@334
      alloc_array([missing expr], 11)[9] = {childs: null, name: "Texture_Alpha_Source", props: <none>(alloc_array([missing expr], 1))};
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = PInt(0);
      alloc_array([missing expr], 4)[1] = PInt(0);
      alloc_array([missing expr], 4)[2] = PInt(0);
      alloc_array([missing expr], 4)[3] = PInt(0);
      // <none>@334
      alloc_array([missing expr], 11)[10] = {childs: null, name: "Cropping", props: <none>(alloc_array([missing expr], 4))};
      // <none>@334
      var texture = {childs: <none>(alloc_array([missing expr], 11)), name: "Texture", props: <none>(alloc_array([missing expr], 3))};
      // push@64
      // string@388
      // __add__@21
      // push@559
      var videoId = -1;
      // get_length@552
      while (object.0.get_length() > 0) {
        idx = 0;
        idx++;
        // string@388
        // __add__@21
        if (object.0.array(idx)["name"] == "__video" + string(t["name"])) {
          videoId = object.0.array(idx)["id"];
          break;
        }
      }
      if (videoId == -1) {
        videoId = object.2();
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = PInt(videoId);
        // string@388
        // __add__@21
        alloc_array([missing expr], 3)[1] = PString("Video::" + string(t["name"]));
        alloc_array([missing expr], 3)[2] = PString("Clip");
        // <none>@334
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("Clip");
        // <none>@334
        alloc_array([missing expr], 5)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = PString("KString");
        alloc_array([missing expr], 4)[1] = PString("XRefUrl");
        alloc_array([missing expr], 4)[2] = PString("");
        alloc_array([missing expr], 4)[3] = PString(t["path"]);
        // <none>@334
        alloc_array([missing expr], 1)[0] = {childs: null, name: "P", props: <none>(alloc_array([missing expr], 4))};
        // <none>@334
        alloc_array([missing expr], 5)[1] = {childs: <none>(alloc_array([missing expr], 1)), name: "Properties70", props: null};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PInt(0);
        // <none>@334
        alloc_array([missing expr], 5)[2] = {childs: null, name: "UseMipMap", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString(t["path"]);
        // <none>@334
        alloc_array([missing expr], 5)[3] = {childs: null, name: "FileName", props: <none>(alloc_array([missing expr], 1))};
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = PString("");
        // <none>@334
        alloc_array([missing expr], 5)[4] = {childs: null, name: "RelativeFilename", props: <none>(alloc_array([missing expr], 1))};
        // <none>@334
        var video = {childs: <none>(alloc_array([missing expr], 5)), name: "Video", props: <none>(alloc_array([missing expr], 3))};
        // push@64
      }
      // string@388
      // __add__@21
      // push@559
    }
  }
  var geometryId = object.2();
  // alloc_array@333
  alloc_array([missing expr], 3)[0] = PInt(geometryId);
  // __add__@21
  alloc_array([missing expr], 3)[1] = PString("Geometry::" + mesh.name);
  alloc_array([missing expr], 3)[2] = PString("Mesh");
  // <none>@334
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PFloats(vertices);
  // <none>@334
  alloc_array([missing expr], 4)[0] = {childs: null, name: "Vertices", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInts(indexes);
  // <none>@334
  alloc_array([missing expr], 4)[1] = {childs: null, name: "PolygonVertexIndex", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(124);
  // <none>@334
  alloc_array([missing expr], 4)[2] = {childs: null, name: "GeometryVersion", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(0);
  // <none>@334
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(101);
  // <none>@334
  alloc_array([missing expr], 5)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PString("");
  // <none>@334
  alloc_array([missing expr], 5)[1] = {childs: null, name: "Name", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PString("ByVertice");
  // <none>@334
  alloc_array([missing expr], 5)[2] = {childs: null, name: "MappingInformationType", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PString("Direct");
  // <none>@334
  alloc_array([missing expr], 5)[3] = {childs: null, name: "ReferenceInformationType", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PFloats(normals);
  // <none>@334
  alloc_array([missing expr], 5)[4] = {childs: null, name: "Normals", props: <none>(alloc_array([missing expr], 1))};
  // <none>@334
  alloc_array([missing expr], 4)[3] = {childs: <none>(alloc_array([missing expr], 5)), name: "LayerElementNormal", props: <none>(alloc_array([missing expr], 1))};
  // <none>@334
  var geometry = {childs: <none>(alloc_array([missing expr], 4)), name: "Geometry", props: <none>(alloc_array([missing expr], 3))};
  if (materialIndexes.length > 0) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(0);
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(101);
    // <none>@334
    alloc_array([missing expr], 5)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("");
    // <none>@334
    alloc_array([missing expr], 5)[1] = {childs: null, name: "Name", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("ByPolygon");
    // <none>@334
    alloc_array([missing expr], 5)[2] = {childs: null, name: "MappingInformationType", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("IndexToDirect");
    // <none>@334
    alloc_array([missing expr], 5)[3] = {childs: null, name: "ReferenceInformationType", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInts(materialIndexes);
    // <none>@334
    alloc_array([missing expr], 5)[4] = {childs: null, name: "Materials", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    // push@64
  }
  while (uvs.length > 0) {
    if (uvs.length <= 0) {
      var uv = null;
    }
    uv = uvs.array[0];
    idx = 0;
    idx++;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(idx);
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(101);
    // <none>@334
    alloc_array([missing expr], 5)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    // itos@24
    // __alloc__@16
    // __add__@21
    alloc_array([missing expr], 1)[0] = PString("UVMap" + idx);
    // <none>@334
    alloc_array([missing expr], 5)[1] = {childs: null, name: "Name", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("ByVertice");
    // <none>@334
    alloc_array([missing expr], 5)[2] = {childs: null, name: "MappingInformationType", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("Direct");
    // <none>@334
    alloc_array([missing expr], 5)[3] = {childs: null, name: "ReferenceInformationType", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PFloats(uv);
    // <none>@334
    alloc_array([missing expr], 5)[4] = {childs: null, name: "UV", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    // push@64
  }
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(0);
  // <none>@334
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(100);
  // <none>@334
  alloc_array([missing expr], 4)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PString("LayerElementNormal");
  // <none>@334
  alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(0);
  // <none>@334
  alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
  // <none>@334
  alloc_array([missing expr], 4)[1] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PString("LayerElementMaterial");
  // <none>@334
  alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(0);
  // <none>@334
  alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
  // <none>@334
  alloc_array([missing expr], 4)[2] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
  // alloc_array@333
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PString("LayerElementUV");
  // <none>@334
  alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = PInt(0);
  // <none>@334
  alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
  // <none>@334
  alloc_array([missing expr], 4)[3] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
  // <none>@334
  // push@64
  while (reg82.length > 0) {
    if (reg82.length <= 0) {
      uv = null;
    }
    uv = reg82.array[0];
    idx = 0;
    idx++;
    if (idx == 0) {
      continue;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(idx);
    // <none>@334
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(100);
    // <none>@334
    alloc_array([missing expr], 2)[0] = {childs: null, name: "Version", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PString("LayerElementUV");
    // <none>@334
    alloc_array([missing expr], 2)[0] = {childs: null, name: "Type", props: <none>(alloc_array([missing expr], 1))};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PInt(idx);
    // <none>@334
    alloc_array([missing expr], 2)[1] = {childs: null, name: "TypedIndex", props: <none>(alloc_array([missing expr], 1))};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {childs: <none>(alloc_array([missing expr], 2)), name: "LayerElement", props: null};
    // <none>@334
    // push@64
  }
  // push@64
  // push@559
}

static function <none>(objects: other, parentId: hl.types.ArrayObj, _: Int) {
  while (parentId.length > 0) {
    if (parentId.length <= 0) {
      var o = null;
    }
    o = parentId.array[0];
    0++;
    if (objects.2.length <= 0) {
      var objectId = 0;
    }
    objectId = objects.2.bytes[objectId << 2];
    if (objects.2.length <= 0) {
    }
    // push@559
    if (reg2 == 0) {
    }
    objects.3(o, objects.0, false);
    if (objects.4.length <= 0) {
    }
    objects.4.array[0](o.children, objectId);
  }
}

static function <none>(obj: hl.types.ArrayObj, _: h3d.scene.Object): h3d.scene.Object {
  var supported = true;
  while (hxd.fmt.fbx.$Writer.unsuported.get_length() > 0) {
    // get_length@552
    var c = hxd.fmt.fbx.$Writer.unsuported.array(0);
    0++;
    // isOfType@387
    if (isOfType(reg1, c)) {
      supported = false;
      break;
    }
  }
  if (supported) {
  }
  if (reg1.flags && 2 == 0) {
    return null;
  }
  var o = new h3d.scene.Object@653(null);
  // check@14
  var multiMat = if (h3d.scene.$MultiMaterial.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (multiMat != null) {
    o = new h3d.scene.MultiMaterial@2301(multiMat.primitive, multiMat.materials, null);
  } else {
    // check@14
    var m = if (h3d.scene.$Mesh.check(reg1)) {
      reg1;
    } else {
      null;
    };
    if (m != null) {
    }
    // isOfType@387
    if (!isOfType(null, h3d.prim.$HMDModel)) {
      if (m != null) {
      }
      // isOfType@387
    }
    if (isOfType(null, h3d.prim.$Cube)) {
      o = new h3d.scene.Mesh@794(m.primitive, m.material, null);
    }
  }
  if (o.x != reg1.x) {
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
  }
  o.x = reg1.x;
  if (o.y != reg1.y) {
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
  }
  o.y = reg1.y;
  if (o.z != reg1.z) {
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
  }
  o.z = reg1.z;
  if (o.scaleX != reg1.scaleX) {
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
  }
  o.scaleX = reg1.scaleX;
  if (o.scaleY != reg1.scaleY) {
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
  }
  o.scaleY = reg1.scaleY;
  if (o.scaleZ != reg1.scaleZ) {
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
  }
  o.scaleZ = reg1.scaleZ;
  o.qRot.x = reg1.qRot.x;
  o.qRot.y = reg1.qRot.y;
  o.qRot.z = reg1.qRot.z;
  o.qRot.w = reg1.qRot.w;
  o.name = reg1.name;
  // set_follow@3927
  if (reg1.flags && 8 != 0) {
  }
  if (false) {
    o.flags = o.flags || 8;
  } else {
    o.flags = o.flags && 8 ^ -1;
  }
  if (reg1.flags && 2 != 0) {
  }
  if (false) {
    o.flags = o.flags || 2;
  } else {
    o.flags = o.flags && 2 ^ -1;
  }
  if (reg1.defaultTransform != null) {
    // clone@4182
    o.defaultTransform = reg1.defaultTransform.clone();
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
  }
  while (reg1.children.length > 0) {
    if (reg1.children.length <= 0) {
      c = null;
    }
    c = reg1.children.array[0];
    0++;
    if (obj.length <= 0) {
    }
    var c2 = obj.array[0](c);
    if (c2 == null) {
      continue;
    }
    c2.parent = o;
    // push@64
  }
  return o;
}

