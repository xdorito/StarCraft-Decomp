// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$Convert extends hl.Class {
  var converts: haxe.ds.StringMap;

  dynamic function register(): Int {
    // get@532
    var dest = hxd.fs.$Convert.converts.get(c.destExt);
    if (dest == null) {
      // alloc_array@333
      // <none>@334
      dest = <none>(alloc_array([missing expr], 0));
      // set@533
      hxd.fs.$Convert.converts.set(c.destExt, dest);
    }
    // unshift@71
    dest.unshift(c);
    return 0;
  }

  dynamic function __constructor__(destExt: <none>, _: <none>) {
    if (sourceExts == null) {
    } else {
      // split@7
    }
    this.sourceExts = sourceExts.split(",");
    this.destExt = destExt;
    this.version = 0;
  }
}

class hxd.fs.Convert {
  var sourceExts: hl.types.ArrayObj;
  var destExt: <none>;
  var version: Int;
  var params: Dynamic;
  var localParams: Dynamic;
  var srcPath: <none>;
  var dstPath: <none>;
  var baseDir: <none>;
  var originalFilename: <none>;
  var srcBytes: haxe.io.Bytes;
  var hash: <none>;
  static var converts: haxe.ds.StringMap;

  static function register(c: hxd.fs.Convert): Int {
    // get@532
    var dest = hxd.fs.$Convert.converts.get(c.destExt);
    if (dest == null) {
      // alloc_array@333
      // <none>@334
      dest = <none>(alloc_array([missing expr], 0));
      // set@533
      hxd.fs.$Convert.converts.set(c.destExt, dest);
    }
    // unshift@71
    dest.unshift(c);
    return 0;
  }

  static function __constructor__(sourceExts: hxd.fs.Convert, destExt: <none>, _: <none>) {
    if (sourceExts == null) {
    } else {
      // split@7
    }
    this.sourceExts = sourceExts.split(",");
    this.destExt = destExt;
    this.version = 0;
  }

  function cleanup() {
    this.params = null;
    this.localParams = null;
    this.srcPath = null;
    this.dstPath = null;
    this.baseDir = null;
    this.originalFilename = null;
    this.srcBytes = null;
    this.hash = null;
  }

  function convert() {
    // thrown@23
    throw thrown("Not implemented")
  }

  function hasLocalParams(): Bool {
    return false;
  }

  function getLocalContext(): Dynamic {
    return null;
  }

  function computeLocalParams(_: Dynamic): Dynamic {
    return null;
  }

  function hasParam(_: <none>): Bool {
    // field@15987
    var f = field(this.params, name);
    if (f != null) {
    }
    if (f != false) {
    }
    return false;
  }

  function getParam(_: <none>): Dynamic {
    // field@15987
    var f = field(this.params, name);
    if (f == null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Missing required parameter '" + name + "' for converting " + this.srcPath + " to " + this.dstPath)
    }
    return f;
  }

  function save(_: haxe.io.Bytes) {
    // saveBytes@36292
    saveBytes(this.dstPath, bytes);
  }

  function command(args: <none>, _: hl.types.ArrayObj) {
    // command@459
    var code = command(cmd, args);
    if (code != 0) {
      // __add__@21
      if (args.length == 0) {
      } else {
        // join@61
        // __add__@21
      }
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Command '" + cmd + " " + args.join(" ") + "' failed with exit code " + code)
    }
  }
}

class hxd.fs.$CompressIMG extends hl.Class {
  var TEXCONV_FMT: haxe.ds.StringMap;
  var _: Int;

  dynamic function __constructor__(destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }
}

class hxd.fs.$ConvertFBX2HMD extends hl.Class {
  var _: Int;

  dynamic function __constructor__() {
    this.modelLibCache = new haxe.ds.StringMap@137();
    // __constructor__@25616
    __constructor__(this, "fbx", "hmd");
  }
}

class hxd.fs.$Command extends hl.Class {

  dynamic function __constructor__(to: <none>, cmd: <none>, args: <none>, _: hl.types.ArrayObj) {
    // __constructor__@25616
    __constructor__(this, fr, to);
    this.cmd = cmd;
    this.args = args;
  }
}

class hxd.fs.$ConvertWAV2MP3 extends hl.Class {
  var _: Int;

  dynamic function __constructor__() {
    // __constructor__@25616
    __constructor__(this, "wav", "mp3");
  }
}

class hxd.fs.$ConvertWAV2OGG extends hl.Class {
  var _: Int;

  dynamic function __constructor__() {
    // __constructor__@25616
    __constructor__(this, "wav", "ogg");
  }
}

class hxd.fs.$ConvertTGA2PNG extends hl.Class {
  var _: Int;

  dynamic function __constructor__() {
    // __constructor__@25616
    __constructor__(this, "tga", "png");
  }
}

class hxd.fs.$ConvertFNT2BFNT extends hl.Class {
  var _: Int;

  dynamic function __constructor__() {
    this.emptyTile = new h2d.Tile@1085(null, 0, 0, 0, 0, 0, 0);
    this.version = 1;
  }
}

class hxd.fs.$DummyConvert extends hl.Class {
  var _: hl.types.ArrayBytes_Int;

  dynamic function __constructor__(destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }
}

class hxd.fs.$ConvertBinJSON extends hl.Class {
  var _: hl.types.ArrayBytes_Int;

  dynamic function __constructor__(destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }
}

class hxd.fs.$ConvertSVGToMSDF extends hl.Class {
  var _: Int;

  dynamic function __constructor__(destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }
}

class hxd.fs.CompressIMG extends hxd.fs.Convert {
  static var TEXCONV_FMT: haxe.ds.StringMap;
  static var _: Int;

  static function __constructor__(sourceExts: hxd.fs.CompressIMG, destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }

  function makeImage(_: <none>): hxd.res.Image {
    return new hxd.res.Image@974(new hxd.fs.BytesFileEntry@12837(path, [missing expr]));
  }

  function runTexconv(dstPath: <none>, args: <none>, outExt: hl.types.ArrayObj, _: <none>): <none> {
    if (outExt == null) {
    }
    var tmpPath = new haxe.io.Path@10522(dstPath);
    // __add__@21
    tmpPath.ext = "tmp." + new haxe.io.Path@10522(srcPath).ext;
    // toString@16006
    var input = tmpPath.toString();
    try {
      // deleteFile@447
      deleteFile(input);
    }
    if (false) {
      throw [missing expr]
    }
    // copy@16004
    copy(srcPath, input);
    try {
      // deleteFile@447
      deleteFile(dstPath);
    }
    if (false) {
      throw [missing expr]
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "-y";
    alloc_array([missing expr], 2)[1] = "-nologo";
    // <none>@334
    // concat@60
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = input;
    // <none>@334
    // concat@60
    // command@25614
    this.command("texconv", <none>(alloc_array([missing expr], 2)).concat(args).concat(<none>(alloc_array([missing expr], 1))));
    // __add__@21
    tmpPath.ext = "tmp." + "dds";
    // toString@16006
    var output = tmpPath.toString();
    // exists@407
    if (exists(output)) {
      // rename@412
      rename(output, dstPath);
    }
    try {
      // deleteFile@447
      deleteFile(input);
    }
    if (false) {
      throw [missing expr]
    }
    return dstPath;
  }

  function convert() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var cleanupFiles = <none>(alloc_array([missing expr], 1));
    // closure : <none>@36626
    var cleanup = cleanupFiles.<none>;
    // closure : <none>@36627
    var tempFile = cleanupFiles.<none>;
    var cachedImage = null;
    // getParam@25612
    var dstFmt = this.getParam("format");
    // hasParam@25611
    if (this.hasParam("mips")) {
      // getParam@25612
    }
    var mips = if (this.getParam("mips") == true) {
      true;
    } else {
      false;
    };
    // hasParam@25611
    if (this.hasParam("size")) {
      // getParam@25612
      var maxSize = this.getParam("size");
      if (cachedImage == null) {
        // makeImage@33732
        cachedImage = this.makeImage(this.srcPath);
      }
      // getPixels@7797
      var pxls = cachedImage.getPixels(null, null);
      // getInfo@7796
      // string@388
      var srcFmt = string(cachedImage.getInfo().pixelFormat);
      // get@532
      var fmt = if (hxd.fs.$CompressIMG.TEXCONV_FMT.get(srcFmt) != null) {
        hxd.fs.$CompressIMG.TEXCONV_FMT.get(srcFmt);
      } else {
        "RGBA";
      };
      if (pxls.width == pxls.height) {
        if (pxls.width > maxSize) {
          var resized = tempFile(this.srcPath, "resized", "dds");
          // itos@24
          // __alloc__@16
          // __add__@21
          var ssize = "" + maxSize;
          // alloc_array@333
          alloc_array([missing expr], 9)[0] = "-m";
          alloc_array([missing expr], 9)[1] = "0";
          alloc_array([missing expr], 9)[2] = "-sepalpha";
          alloc_array([missing expr], 9)[3] = "-w";
          alloc_array([missing expr], 9)[4] = ssize;
          alloc_array([missing expr], 9)[5] = "-h";
          alloc_array([missing expr], 9)[6] = ssize;
          alloc_array([missing expr], 9)[7] = "-f";
          alloc_array([missing expr], 9)[8] = fmt;
          // <none>@334
          var args = <none>(alloc_array([missing expr], 9));
          // hasParam@25611
          if (this.hasParam("filter")) {
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = "-if";
            // getParam@25612
            alloc_array([missing expr], 2)[1] = this.getParam("filter");
            // <none>@334
            // concat@60
            args = args.concat(<none>(alloc_array([missing expr], 2)));
          }
          // runTexconv@33733
          this.srcPath = resized;
          cachedImage = null;
        }
      }
    }
    // indexOf@5
    var isBCFormat = if (dstFmt.indexOf("BC", null) == 0) {
      true;
    } else {
      false;
    };
    var fix4x4 = if (isBCFormat) {
      if (cachedImage == null) {
        // makeImage@33732
        cachedImage = this.makeImage(this.srcPath);
      }
      // getInfo@7796
      if (cachedImage.getInfo().width && 3 == 0) {
      }
      if (cachedImage.getInfo().height && 3 == 0) {
      }
      !false;
    } else {
      false;
    };
    if (isBCFormat) {
    }
    if (!fix4x4) {
      if (cachedImage == null) {
        // makeImage@33732
        cachedImage = this.makeImage(this.srcPath);
      }
      // getInfo@7796
      switch (cachedImage.getInfo().pixelFormat.constructorIndex) {
        default:
          var useTc = false;
        case 3:
          useTc = true;
      }
    } else {
      useTc = true;
    }
    var tcFmt = if (useTc) {
      // get@532
      hxd.fs.$CompressIMG.TEXCONV_FMT.get(dstFmt);
    } else {
      null;
    };
    if (tcFmt != null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = "-f";
      alloc_array([missing expr], 3)[1] = tcFmt;
      alloc_array([missing expr], 3)[2] = "-srgb";
      // <none>@334
      args = <none>(alloc_array([missing expr], 3));
      if (!mips) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = "-m";
        alloc_array([missing expr], 2)[1] = "1";
        // <none>@334
        // concat@60
        args = <none>(alloc_array([missing expr], 2)).concat(args);
      }
      // hasParam@25611
      if (this.hasParam("alpha")) {
        if (dstFmt == "BC1") {
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = "-at";
          // getParam@25612
          // string@388
          // __add__@21
          // parseInt@389
          // ftos@618
          // __alloc__@16
          // __add__@21
          alloc_array([missing expr], 2)[1] = "" + __alloc__(ftos(parseInt("" + string(this.getParam("alpha"))) / 256, parseInt("" + string(this.getParam("alpha")))), parseInt("" + string(this.getParam("alpha"))));
          // <none>@334
          // concat@60
          args = <none>(alloc_array([missing expr], 2)).concat(args);
        }
      }
      // runTexconv@33733
      if (fix4x4) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "-fixbc4x4";
        // <none>@334
        // runTexconv@33733
      }
      cleanup();
      return;
    }
    var path = new haxe.io.Path@10522(this.srcPath);
    if (path.ext == "dds") {
      // makeImage@33732
      var image = this.makeImage(this.srcPath);
      // getInfo@7796
      var info = image.getInfo();
      if (info.layerCount > 1) {
        if (info.dataFormat == 4) {
          var oldBytes = this.srcBytes;
          var oldPath = this.srcPath;
          while (info.layerCount > 0) {
            var layer = 0;
            layer++;
            // alloc_array@333
            // <none>@334
            var layerPixels = <none>(alloc_array([missing expr], 0));
            while (info.mipLevels > 0) {
              var mip = 0;
              mip++;
              // getPixels@7797
              var pixels = image.getPixels(null, layer * info.mipLevels + mip);
              // push@64
            }
            // toDDSLayers@2930
            var layerBytes = toDDSLayers(layerPixels, null);
            while (layerPixels.length > 0) {
              if (layerPixels.length <= 0) {
                pixels = null;
              }
              pixels = layerPixels.array[0];
              0++;
              // dispose@2916
              pixels.dispose();
            }
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // __add__@21
            var tmpPath = this.dstPath + path.file + "_" + layer + "." + path.ext;
            // saveBytes@15995
            saveBytes(tmpPath, layerBytes);
            this.srcBytes = layerBytes;
            this.srcPath = tmpPath;
            // convert@33734
            this.convert();
            // deleteFile@447
            deleteFile(tmpPath);
          }
          this.srcBytes = oldBytes;
          this.srcPath = oldPath;
          // alloc_array@333
          // <none>@334
          var convertPixels = <none>(alloc_array([missing expr], 0));
          while (info.layerCount > 0) {
            layer = 0;
            layer++;
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            var layerPath = this.dstPath + path.file + "_" + layer + "_dds_" + dstFmt + "." + path.ext;
            // makeImage@33732
            image = this.makeImage(layerPath);
            while (info.mipLevels > 0) {
              mip = 0;
              mip++;
              // getPixels@7797
              pixels = image.getPixels(null, mip);
              // push@64
            }
            // deleteFile@447
            deleteFile(layerPath);
          }
          // toDDSLayers@2930
          var convertBytes = toDDSLayers(convertPixels, null);
          while (convertPixels.length > 0) {
            if (convertPixels.length <= 0) {
              pixels = null;
            }
            pixels = convertPixels.array[0];
            0++;
            // dispose@2916
            pixels.dispose();
          }
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          tmpPath = this.dstPath + path.file + "_" + dstFmt + "." + path.ext;
          // saveBytes@15995
          saveBytes(tmpPath, convertBytes);
          cleanup();
          return;
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "-silent";
    // <none>@334
    args = <none>(alloc_array([missing expr], 1));
    if (mips) {
      // push@64
      // push@64
    }
    // split@7
    // pop@63
    var ext = this.srcPath.split(".").pop();
    tmpPath = null;
    if (ext != "envd") {
    }
    if (ext == "envs") {
      tmpPath = tempFile(this.dstPath, "tmp", "dds");
      // getBytes@15993
      // saveBytes@15995
      saveBytes(tmpPath, getBytes(this.srcPath));
    }
    // hasParam@25611
    if (this.hasParam("alpha")) {
      if (dstFmt == "BC1") {
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = "-DXT1UseAlpha";
        alloc_array([missing expr], 4)[1] = "1";
        alloc_array([missing expr], 4)[2] = "-AlphaThreshold";
        // getParam@25612
        // string@388
        // __add__@21
        alloc_array([missing expr], 4)[3] = "" + string(this.getParam("alpha"));
        // <none>@334
        // concat@60
        args = args.concat(<none>(alloc_array([missing expr], 4)));
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = "-fd";
    // getParam@25612
    // string@388
    // __add__@21
    alloc_array([missing expr], 4)[1] = "" + string(this.getParam("format"));
    if (tmpPath == null) {
    }
    alloc_array([missing expr], 4)[2] = tmpPath;
    alloc_array([missing expr], 4)[3] = this.dstPath;
    // <none>@334
    // concat@60
    args = args.concat(<none>(alloc_array([missing expr], 4)));
    // command@25614
    this.command("CompressonatorCLI", args);
    cleanup();
  }
}

class hxd.fs.ConvertFBX2HMD extends hxd.fs.Convert {
  var lastModelPropsPath: <none>;
  var lastModelProps: Dynamic;
  var modelLibCache: haxe.ds.StringMap;
  var foundModelProps: Bool;
  var modelCollides: haxe.ds.StringMap;
  var fbx: other;
  var matNames: hl.types.ArrayObj;
  static var _: Int;

  static function __constructor__(_: hxd.fs.ConvertFBX2HMD) {
    this.modelLibCache = new haxe.ds.StringMap@137();
    // __constructor__@25616
    __constructor__(this, "fbx", "hmd");
  }

  function cleanup() {
    // cleanup@25606
    this.cleanup();
    this.foundModelProps = false;
    this.modelCollides = null;
    this.fbx = null;
    this.matNames = null;
  }

  function hasLocalParams(): Bool {
    // lastIndexOf@6
    // substring@9
    var filePath = this.srcPath.substring(this.srcPath.lastIndexOf("/", null) + 1, null);
    // lastIndexOf@6
    // substring@9
    var dirPath = this.srcPath.substring(0, this.srcPath.lastIndexOf("/", null));
    // __add__@21
    // __add__@21
    var modelPropsPath = dirPath + "/" + h3d.prim.$ModelDatabase.FILE_NAME;
    this.modelCollides = new haxe.ds.StringMap@137();
    // parseModelProps@36611
    this.foundModelProps = this.parseModelProps(modelPropsPath, filePath, this.modelCollides);
    if (this.params != null) {
    }
    if (this.params["collide"] == null) {
    }
    if (!this.foundModelProps) {
    }
    return true;
  }

  function parseModelProps(filePath: <none>, modelCollides: <none>, _: haxe.ds.StringMap): Bool {
    var foundModelProps = false;
    var modelProps = null;
    try {
      modelProps = if (modelPropsPath == this.lastModelPropsPath) {
        this.lastModelProps;
      } else {
        // getBytes@33737
        // toString@365
        var res = getBytes(modelPropsPath).toString();
        // doParse@16689
        new haxe.format.JsonParser@10669(res).doParse();
      };
    }
    if (false) {
      throw modelProps
    }
    if (modelProps != null) {
      // fields@15986
      while (fields(modelProps).length > 0) {
        if (fields(modelProps).length <= 0) {
          var mp = null;
        }
        mp = fields(modelProps).array[0];
        0++;
        // lastIndexOf@6
        // substring@9
        var mpFile = mp.substring(0, mp.lastIndexOf("/", null));
        if (mpFile == filePath) {
          // field@15987
          var mpProps = field(modelProps, mp);
          // hasField@15988
          if (hasField(mpProps, h3d.prim.$ModelDatabase.COLLIDE_CONFIG)) {
            var collide = mpProps.collide;
            if (collide != null) {
              // isOfType@387
            }
            if (isOfType(collide, hl.types.$ArrayBase)) {
              // lastIndexOf@6
              // substring@9
              var mpModel = mp.substring(mp.lastIndexOf("/", null) + 1, null);
              // set@533
              modelCollides.set(mpModel, collide);
              foundModelProps = true;
            }
          }
        }
      }
    }
    this.lastModelPropsPath = modelPropsPath;
    this.lastModelProps = modelProps;
    return foundModelProps;
  }

  function getLocalContext(): Dynamic {
    return {matNames: this.matNames};
  }

  function computeLocalParams(_: Dynamic): Dynamic {
    // lastIndexOf@6
    // substring@9
    var filePath = this.srcPath.substring(this.srcPath.lastIndexOf("/", null) + 1, null);
    // lastIndexOf@6
    // substring@9
    var dirPath = this.srcPath.substring(0, this.srcPath.lastIndexOf("/", null));
    if (this.modelCollides == null) {
      // __add__@21
      // __add__@21
      var modelPropsPath = dirPath + "/" + h3d.prim.$ModelDatabase.FILE_NAME;
      this.modelCollides = new haxe.ds.StringMap@137();
      // parseModelProps@36611
      this.foundModelProps = this.parseModelProps(modelPropsPath, filePath, this.modelCollides);
    }
    if (context != null) {
      if (context["matNames"] != null) {
        // isOfType@387
        if (isOfType(context["matNames"], hl.types.$ArrayBase)) {
          this.matNames = context["matNames"];
        }
      }
    }
    if (this.matNames == null) {
      try {
        // parse@36465
      }
      // caught@2493
      var e = caught(context["matNames"]).__exceptionMessage();
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(string(e) + " in " + this.srcPath)
      this.fbx = parse(this.srcBytes);
      // getAll@36468
      var matNodes = getAll(this.fbx, "Objects.Material");
      // alloc_array@333
      // <none>@334
      this.matNames = <none>(alloc_array([missing expr], 0));
      while (matNodes.length > 0) {
        if (matNodes.length <= 0) {
          var o = null;
        }
        o = matNodes.array[0];
        0++;
        // getName@36472
        var name = getName(o);
        // push@64
      }
    }
    // alloc_array@333
    // <none>@334
    var ignoredMaterials = <none>(alloc_array([missing expr], 0));
    // __add__@21
    var matPropsPath = dirPath + "/materials.props";
    var matProps = null;
    try {
      // getBytes@33737
      // toString@365
      var res = getBytes(matPropsPath).toString();
      // doParse@16689
      matProps = new haxe.format.JsonParser@10669(res).doParse()["materials"];
    }
    if (false) {
      throw matProps
    }
    if (matProps != null) {
      // fields@15986
      while (fields(matProps).length > 0) {
        if (fields(matProps).length <= 0) {
          var config = null;
        }
        config = fields(matProps).array[0];
        0++;
        // field@15987
        var configProps = field(matProps, config);
        while (this.matNames.length > 0) {
          if (this.matNames.length <= 0) {
            var matName = null;
          }
          matName = this.matNames.array[0];
          0++;
          // __add__@21
          // __add__@21
          // field@15987
          var m = field(configProps, matName + "/" + filePath);
          if (m == null) {
            // field@15987
            m = field(configProps, matName);
          }
          if (m == null) {
            continue;
          }
          if (m.ignoreCollide == true) {
            // push@64
            continue;
          }
          if (m.__ref != null) {
            if (m.name != null) {
              // get@532
              var libchildren = this.modelLibCache.get(m.__ref);
              if (libchildren == null) {
                try {
                  // doParse@16689
                  var lib = new haxe.format.JsonParser@10669(this.baseDir).doParse();
                }
                if (true) {
                  lib = null;
                }
                throw new haxe.format.JsonParser@10669(this.baseDir).doParse()
                if (lib != null) {
                }
                if (null != null) {
                }
                // alloc_array@333
                // <none>@334
                // alloc@626
                libchildren = alloc(<none>(alloc_array([missing expr], 0)), true);
                // set@533
                this.modelLibCache.set(m.__ref, libchildren);
              }
              while (libchildren.get_length() > 0) {
                // get_length@552
                var c = libchildren.array(0);
                0++;
                if (c["type"] == "material") {
                  if (c["name"] == m.name) {
                    if (c["props"] != null) {
                    }
                    if (null != null) {
                    }
                    if (null == true) {
                      // push@64
                    }
                    break;
                  }
                }
              }
            }
          }
        }
      }
    }
    var localParams = new dynobj@10325();
    if (ignoredMaterials.length > 0) {
      // setField@15989
      setField(localParams, "ignoreCollideMaterials", ignoredMaterials);
    }
    if (this.foundModelProps) {
      // setField@15989
      setField(localParams, "modelCollides", this.modelCollides);
    }
    // fields@15986
    if (fields(localParams).length == 0) {
      localParams = null;
    }
    return localParams;
  }

  function convert() {
    if (this.fbx == null) {
      try {
        // parse@36465
      }
      // caught@2493
      var e = caught([missing expr]).__exceptionMessage();
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(string(e) + " in " + this.srcPath)
      this.fbx = parse(this.srcBytes);
    }
    var hmdout = new hxd.fmt.fbx.HMDOut@30740(this.srcPath);
    if (this.params != null) {
      if (this.params["normals"]) {
        hmdout.generateNormals = true;
      }
      if (this.params["precise"]) {
        hmdout.highPrecision = true;
        hmdout.fourBonesByVertex = true;
      }
      if (this.params["maxBones"] != null) {
        hmdout.maxBonesPerSkin = this.params["maxBones"];
      }
      if (this.params["tangents"] != null) {
        hmdout.generateTangents = true;
      }
      if (this.params["collide"] != null) {
        var collide = this.params["collide"];
        new dynobj@10325()["precision"] = collide.precision;
        new dynobj@10325()["maxConvexHulls"] = collide.maxConvexHulls;
        new dynobj@10325()["maxSubdiv"] = collide.maxSubdiv;
        hmdout.generateCollides = new dynobj@10325();
      }
      if (this.params["lowp"] != null) {
        var m = this.params["lowp"];
        hmdout.lowPrecConfig = new haxe.ds.StringMap@137();
        // fields@15986
        while (fields(m).length > 0) {
          if (fields(m).length <= 0) {
            var k = null;
          }
          k = fields(m).array[0];
          0++;
          // field@15987
          var x = field(m, k);
          if (x == null) {
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Invalid precision '" + x + "' should be u8|s8|f16")
          }
          if (x != null) {
            if (x.length == 3) {
              // string_compare@2484
            }
          }
          if (string_compare(x.bytes, "f16", x.length) != 0) {
            if (x != null) {
              if (x.length == 6) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(x.bytes, "remove", x.length) != 0) {
            if (x != null) {
              if (x.length == 2) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(x.bytes, "s8", x.length) != 0) {
            if (x != null) {
              if (x.length == 2) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(x.bytes, "u8", x.length) != 0) {
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Invalid precision '" + x + "' should be u8|s8|f16")
            var prec = 1;
            if (k == "color") {
              hmdout.noColor = true;
            }
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Removal of attribute " + k + " is not supported")
            prec = -1;
            prec = 3;
          }
          prec = 2;
          if (prec != -1) {
            // set@533
            hmdout.lowPrecConfig.set(k, prec);
          }
        }
      }
      if (this.params["optimizeMesh"] != null) {
        hmdout.optimizeMesh = this.params["optimizeMesh"];
      }
      if (this.params["lodsDecimation"] != null) {
        var config = this.params["lodsDecimation"];
        // alloc_bytes@14396
        // allocF64@57
        while (config.length > 0) {
          if (config.length <= 0) {
            var lod = 0;
          }
          lod = config.bytes[0 << 3];
          0++;
          // push@166
        }
        hmdout.lodsDecimation = allocF64(alloc_bytes(0), 0);
      }
      if (this.params["collisionThresholdHeight"] != null) {
        hmdout.collisionThresholdHeight = this.params["collisionThresholdHeight"];
      }
      if (this.params["collisionUseLowLod"] != null) {
        hmdout.collisionUseLowLod = this.params["collisionUseLowLod"];
      }
      if (this.params["noCollision"] != null) {
        hmdout.noCollision = this.params["noCollision"];
      }
      if (this.params["legacyScaleAxisConversion"] != null) {
        hmdout.legacyScaleAxisConversion = this.params["legacyScaleAxisConversion"];
      }
      if (this.params["legacySkinImport"] != null) {
        hmdout.legacySkinImport = this.params["legacySkinImport"];
      }
      if (this.params["maxUVs"] != null) {
        hmdout.maxUVs = this.params["maxUVs"];
      }
    }
    if (this.localParams != null) {
      if (this.localParams["ignoreCollideMaterials"] != null) {
        hmdout.ignoreCollides = this.localParams["ignoreCollideMaterials"];
      }
      if (this.localParams["modelCollides"] != null) {
        hmdout.modelCollides = this.localParams["modelCollides"];
      }
    }
    // load@36427
    hmdout.load(this.fbx);
    // isAnimation@4896
    var isAnim = isAnimation(this.originalFilename);
    // toHMD@36522
    var hmd = hmdout.toHMD(null, !isAnim);
    var out = new haxe.io.BytesOutput@6880();
    // write@33727
    new hxd.fmt.hmd.Writer@27956(out).write(hmd);
    // getBytes@16676
    // save@25613
    this.save(out.getBytes());
  }
}

class hxd.fs.Command extends hxd.fs.Convert {
  var cmd: <none>;
  var args: hl.types.ArrayObj;

  static function __constructor__(fr: hxd.fs.Command, to: <none>, cmd: <none>, args: <none>, _: hl.types.ArrayObj) {
    // __constructor__@25616
    __constructor__(this, fr, to);
    this.cmd = cmd;
    this.args = args;
  }

  function convert() {
    // alloc_array@333
    // <none>@334
    while (this.args.length > 0) {
      if (this.args.length <= 0) {
        var a = null;
      }
      a = this.args.array[0];
      0++;
      if (a == "%SRC") {
        // push@64
      }
      if (a == "%DST") {
        // push@64
      }
      // push@64
    }
    // command@25614
    this.command(this.cmd, <none>(alloc_array([missing expr], 0)));
  }
}

class hxd.fs.ConvertWAV2MP3 extends hxd.fs.Convert {
  static var _: Int;

  static function __constructor__(_: hxd.fs.ConvertWAV2MP3) {
    // __constructor__@25616
    __constructor__(this, "wav", "mp3");
  }

  function convert() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "--silent";
    // <none>@334
    var args = <none>(alloc_array([missing expr], 1));
    var sampleRate = 44100;
    // hasParam@25611
    if (this.hasParam("samplerate")) {
      // getParam@25612
      sampleRate = this.getParam("samplerate");
    }
    // hasParam@25611
    if (this.hasParam("mono")) {
      // read@15996
      var f = read(this.srcPath, null);
      // read@28711
      var wav = new format.wav.Reader@21425(f).read();
      // close@15999
      f.close();
      if (2 <= wav.header.channels) {
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = "-m";
        alloc_array([missing expr], 3)[1] = "m";
        alloc_array([missing expr], 3)[2] = "-a";
        // <none>@334
        // concat@60
        args = args.concat(<none>(alloc_array([missing expr], 3)));
      }
    }
    // hasParam@25611
    if (this.hasParam("bitrate")) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = "-b";
      // getParam@25612
      // string@388
      alloc_array([missing expr], 2)[1] = string(this.getParam("bitrate"));
      // <none>@334
      // concat@60
      args = args.concat(<none>(alloc_array([missing expr], 2)));
    } else {
      // push@64
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "--resample";
    // string@388
    alloc_array([missing expr], 2)[1] = string(sampleRate);
    // <none>@334
    // concat@60
    args = args.concat(<none>(alloc_array([missing expr], 2)));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.srcPath;
    alloc_array([missing expr], 2)[1] = this.dstPath;
    // <none>@334
    // concat@60
    args = args.concat(<none>(alloc_array([missing expr], 2)));
    // command@25614
    this.command("lame", args);
  }
}

class hxd.fs.ConvertWAV2OGG extends hxd.fs.Convert {
  static var _: Int;

  static function __constructor__(_: hxd.fs.ConvertWAV2OGG) {
    // __constructor__@25616
    __constructor__(this, "wav", "ogg");
  }

  function convert() {
    var cmd = "oggenc";
    if (systemName() == "Windows") {
      cmd = "oggenc2";
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "--quiet";
    // <none>@334
    var args = <none>(alloc_array([missing expr], 1));
    var sampleRate = 44100;
    // hasParam@25611
    if (this.hasParam("samplerate")) {
      // getParam@25612
      sampleRate = this.getParam("samplerate");
    }
    // hasParam@25611
    if (this.hasParam("mono")) {
      // read@15996
      var f = read(this.srcPath, null);
      // read@28711
      var wav = new format.wav.Reader@21425(f).read();
      // close@15999
      f.close();
      if (2 <= wav.header.channels) {
        // push@64
      }
    }
    // hasParam@25611
    if (this.hasParam("bitrate")) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = "-b";
      // getParam@25612
      // string@388
      alloc_array([missing expr], 2)[1] = string(this.getParam("bitrate"));
      // <none>@334
      // concat@60
      args = args.concat(<none>(alloc_array([missing expr], 2)));
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "--resample";
    // string@388
    alloc_array([missing expr], 2)[1] = string(sampleRate);
    // <none>@334
    // concat@60
    args = args.concat(<none>(alloc_array([missing expr], 2)));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = this.srcPath;
    alloc_array([missing expr], 3)[1] = "-o";
    alloc_array([missing expr], 3)[2] = this.dstPath;
    // <none>@334
    // concat@60
    args = args.concat(<none>(alloc_array([missing expr], 3)));
    // command@25614
    this.command(cmd, args);
  }
}

class hxd.fs.ConvertTGA2PNG extends hxd.fs.Convert {
  static var _: Int;

  static function __constructor__(_: hxd.fs.ConvertTGA2PNG) {
    // __constructor__@25616
    __constructor__(this, "tga", "png");
  }

  function convert() {
    var input = new haxe.io.BytesInput@10629([missing expr], null, null);
    // read@19872
    var r = new format.tga.Reader@12432(input).read();
    if (r.header.imageType == [unknown enum variant]) {
    }
    if (r.header.bitsPerPixel != 32) {
      // string@388
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Not supported " + string(r.header.imageType) + "/" + r.header.bitsPerPixel)
    }
    var w = r.header.width;
    var h = r.header.height;
    // alloc@2929
    var pix = alloc(w, h, [unknown enum variant]);
    // fromPixels@19885
    var access = fromPixels(pix);
    var p = 0;
    while (h > 0) {
      var y = 0;
      y++;
      while (w > 0) {
        var x = 0;
        x++;
        if (r.imageData.length <= x + y * reg26) {
          var c = 0;
        }
        c = r.imageData.bytes[c << 2];
        // setInt32@363
        access.bytes.setInt32(x + y * access.width << 2 + access.offset, c >> 24 || c >> 8 && 65280 || c << 8 && 16711680 || c << 24);
      }
    }
    switch (r.header.imageOrigin.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Not supported " + string(r.header.imageOrigin))
        // flipY@2910
        pix.flipY();
      case 2:
    }
    // toPNG@2918
    // saveBytes@15995
    saveBytes(this.dstPath, pix.toPNG(null));
  }
}

class hxd.fs.ConvertFNT2BFNT extends hxd.fs.Convert {
  var emptyTile: h2d.Tile;
  static var _: Int;

  static function __constructor__(_: hxd.fs.ConvertFNT2BFNT) {
    this.emptyTile = new h2d.Tile@1085(null, 0, 0, 0, 0, 0, 0);
    this.version = 1;
  }

  function convert() {
    // closure : resolveTile@36625
    // parse@20500
    var font = parse(this.srcBytes, this.srcPath, this.resolveTile);
    var out = new haxe.io.BytesOutput@6880();
    // write@36408
    new hxd.fmt.bfnt.Writer@30653(out).write(font);
    // getBytes@16676
    // save@25613
    this.save(out.getBytes());
  }

  function resolveTile(_: <none>): h2d.Tile {
    // exists@407
    if (!exists(path)) {
      // __add__@21
      // thrown@23
      throw thrown("Could not resolve BitmapFont texture reference at path: " + path)
    }
    return this.emptyTile;
  }
}

class hxd.fs.DummyConvert extends hxd.fs.Convert {
  static var _: hl.types.ArrayBytes_Int;

  static function __constructor__(sourceExts: hxd.fs.DummyConvert, destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }

  function convert() {
    // alloc@350
    // save@25613
    this.save(alloc(0));
  }
}

class hxd.fs.ConvertBinJSON extends hxd.fs.Convert {
  static var _: hl.types.ArrayBytes_Int;

  static function __constructor__(sourceExts: hxd.fs.ConvertBinJSON, destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }

  function convert() {
    // doParse@16689
    var json = new haxe.format.JsonParser@10669([missing expr]).doParse();
    var out = new haxe.io.BytesOutput@6880();
    // write@36595
    new hxd.fmt.hbson.Writer@30840(out).write(json);
    // getBytes@16676
    // save@25613
    this.save(out.getBytes());
  }
}

class hxd.fs.ConvertSVGToMSDF extends hxd.fs.Convert {
  static var _: Int;

  static function __constructor__(sourceExts: hxd.fs.ConvertSVGToMSDF, destExt: <none>, _: <none>) {
    // __constructor__@25616
    __constructor__(this, sourceExts, destExt);
  }

  function convert() {
    // hasParam@25611
    var size = if (this.hasParam("size")) {
      // getParam@25612
      this.getParam("size");
    } else {
      128;
    };
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = "-svg";
    alloc_array([missing expr], 8)[1] = this.srcPath;
    alloc_array([missing expr], 8)[2] = "-size";
    // itos@24
    // __alloc__@16
    // __add__@21
    alloc_array([missing expr], 8)[3] = "" + size;
    // itos@24
    // __alloc__@16
    // __add__@21
    alloc_array([missing expr], 8)[4] = "" + reg7;
    alloc_array([missing expr], 8)[5] = "-autoframe";
    alloc_array([missing expr], 8)[6] = "-o";
    alloc_array([missing expr], 8)[7] = this.dstPath;
    // <none>@334
    // command@25614
    this.command("msdfgen.exe", <none>(alloc_array([missing expr], 8)));
  }
}

static function <none>(_: hl.types.ArrayObj) {
  if (reg0.length <= 0) {
  }
  if (reg0.array[0] == null) {
    return;
  }
  while (reg0.array[0].length > 0) {
    if (reg0.length <= 0) {
    }
    if (reg0.length <= 0) {
    }
    if (reg0.array[0].length <= 0) {
      var file = null;
    }
    file = reg0.array[0].array[0];
    0++;
    try {
      // deleteFile@447
      deleteFile(file);
    }
  }
}

static function <none>(path: hl.types.ArrayObj, tag: <none>, ext: <none>, _: <none>): <none> {
  var spath = new haxe.io.Path@10522(tag);
  // getEnv@457
  // __add__@21
  // __add__@21
  // __add__@21
  // __add__@21
  // __add__@21
  if (reg3 != null) {
  }
  // __add__@21
  var tmp = getEnv("TEMP") + "/" + spath.file + "." + ext + "." + spath.ext;
  // normalize@16010
  tmp = normalize(tmp);
  if (path.length <= 0) {
  }
  if (path.array[0] == null) {
    // alloc_array@333
    // <none>@334
    if (path.length <= 0) {
      // __expand@84
      path.__expand(0);
    }
    path.array[0] = <none>(alloc_array([missing expr], 0));
  }
  if (path.length <= 0) {
  }
  // push@64
  return tmp;
}

static function <none>(): haxe.ds.StringMap {
  // set@533
  new haxe.ds.StringMap@137().set("R16F", "R16_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("R32F", "R32_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("RG16F", "R16G16_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("RG32F", "R32G32_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("RGB16F", "R16G16B16_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("RGB32F", "R32G32B32_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("RGBA16F", "R16G16B16A16_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("RGBA32F", "R32G32B32A32_FLOAT");
  // set@533
  new haxe.ds.StringMap@137().set("R8", "R8_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("RG8", "R8G8_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("RGBA", "R8G8B8A8_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("R16U", "R16_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("RG16U", "R16G16_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("RGBA16U", "R16G16B16A16_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("BC1", "BC1_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("BC3", "BC3_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("BC4", "BC4_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("BC5", "BC5_UNORM");
  // set@533
  new haxe.ds.StringMap@137().set("BC7", "BC7_UNORM");
  return new haxe.ds.StringMap@137();
}

