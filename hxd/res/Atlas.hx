// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.$Atlas extends hl.Class {

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
  }
}

class hxd.res.Atlas extends hxd.res.Resource {
  var contents: haxe.ds.StringMap;

  static function __constructor__(entry: hxd.res.Atlas, _: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
  }

  function tileAlign(halign: h2d.Tile, valign: other, width: other, height: Int, _: Int): h2d.Tile {
    if (halign == null) {
      halign = [unknown enum variant];
    }
    if (valign == null) {
      valign = [unknown enum variant];
    }
    var dx = 0;
    var dy = 0;
    switch (halign.constructorIndex) {
      case 2:
        dx = width;
      case 3:
        dx = dx >> 1;
    }
    switch (valign.constructorIndex) {
      case 3:
        dy = height >> 1;
      case 4:
        dy = height;
    }
    // sub@8464
    return sub(t, 0, 0, t.width, t.height, t.dx - dx, t.dy - dy);
  }

  function get(horizontalAlign: <none>, verticalAlign: other, _: other): h2d.Tile {
    // getContents@23727
    // get@532
    var c = this.getContents().get(name);
    if (c == null) {
      return null;
    }
    var t = if (c.length <= 0) {
      null;
    } else {
      c.array[0];
    };
    if (t == null) {
      return null;
    }
    // tileAlign@23725
    return tileAlign(this, t.t, horizontalAlign, verticalAlign, t.width, t.height);
  }

  function getAnim(horizontalAlign: <none>, verticalAlign: other, _: other): hl.types.ArrayObj {
    if (name == null) {
      // getContents@23727
      // keys@536
      var cont = this.getContents().keys();
      name = cont.next();
      if (cont.hasNext()) {
        // array@15952
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Altas has several items in it " + string(array(this.contents)))
      }
    }
    // getContents@23727
    // get@532
    var c = this.getContents().get(name);
    if (c == null) {
      return null;
    }
    // alloc_array@333
    // <none>@334
    while (c.length > 0) {
      if (c.length <= 0) {
        var t = null;
      }
      t = c.array[0];
      0++;
      if (t == null) {
        // push@64
      }
      // tileAlign@23725
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getContents(): haxe.ds.StringMap {
    if (this.contents != null) {
      return this.contents;
    }
    this.contents = new haxe.ds.StringMap@137();
    // getText@3419
    // split@7
    var lines = this.entry.getText().split("
");
    // split@7
    var basePath = this.entry.<field10>().split("/");
    // pop@63
    // join@61
    basePath = basePath.join("/");
    if (basePath.length > 0) {
      // __add__@21
      basePath = basePath + "/";
    }
    while (lines.length > 0) {
      // shift@66
      // trim@15799
      var line = trim(lines.shift());
      if (line == "") {
        continue;
      }
      var scale = 1;
      // __add__@21
      // load@11797
      // toTile@11786
      var file = hxd.res.$Loader.currentInstance.load(basePath + line).toTile();
      while (lines.length > 0) {
        if (lines.length <= 0) {
        }
        // indexOf@5
        if (0 > lines.array[0].indexOf(":", null)) {
          break;
        }
        // shift@66
        // trim@15799
        // split@7
        line = trim(lines.shift()).split(": ");
        if (line.length <= 0) {
        }
        if (line.array[0] == "size") {
          if (line.length <= 1) {
          }
          // split@7
          var wh = line.array[1].split(",");
          if (wh.length <= 0) {
          }
          // parseInt@389
          var w = parseInt(wh.array[0]);
          scale = file.width / w;
        }
      }
      while (lines.length > 0) {
        // shift@66
        // trim@15799
        line = trim(lines.shift());
        if (line == "") {
          break;
        }
        // split@7
        var prop = line.split(": ");
        if (prop.length > 1) {
          continue;
        }
        var key = line;
        var tileX = 0;
        var tileY = 0;
        var tileW = 0;
        var tileH = 0;
        var tileDX = 0;
        var tileDY = 0;
        var origW = 0;
        var origH = 0;
        var index = 0;
        while (lines.length > 0) {
          // shift@66
          // trim@15799
          line = trim(lines.shift());
          // split@7
          prop = line.split(": ");
          if (prop.length == 1) {
            // unshift@71
            lines.unshift(line);
            break;
          }
          if (prop.length <= 1) {
            var v = null;
          }
          v = prop.array[1];
          if (prop.length <= 0) {
          }
          if (prop.array[0] != null) {
            if (prop.array[0].length == 5) {
              // string_compare@2484
            }
          }
          if (string_compare(prop.array[0].bytes, "index", prop.array[0].length) != 0) {
            if (prop.array[0] != null) {
              if (prop.array[0].length == 6) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(prop.array[0].bytes, "offset", prop.array[0].length) != 0) {
            if (prop.array[0] != null) {
              if (prop.array[0].length == 4) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(prop.array[0].bytes, "orig", prop.array[0].length) != 0) {
            if (prop.array[0] != null) {
              if (prop.array[0].length == 6) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(prop.array[0].bytes, "rotate", prop.array[0].length) != 0) {
            if (prop.array[0] != null) {
              if (prop.array[0].length == 4) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(prop.array[0].bytes, "size", prop.array[0].length) != 0) {
            if (prop.array[0] != null) {
              if (prop.array[0].length == 2) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(prop.array[0].bytes, "xy", prop.array[0].length) != 0) {
            if (prop.length <= 0) {
            }
            // __add__@21
            new dynobj@10325()["fileName"] = "hxd/res/Atlas.hx";
            new dynobj@10325()["lineNumber"] = 116;
            new dynobj@10325()["className"] = "hxd.res.Atlas";
            new dynobj@10325()["methodName"] = "getContents";
            trace("Unknown prop " + prop.array[0]);
            // parseInt@389
            index = parseInt(v);
            if (0 > index) {
              index = 0;
            }
            // split@7
            var vals = v.split(",");
            if (vals.length <= 0) {
            }
            // parseInt@389
            tileDX = parseInt(vals.array[0]);
            if (vals.length <= 1) {
            }
            // trim@15799
            // parseInt@389
            tileDY = parseInt(trim(vals.array[1]));
            // split@7
            vals = v.split(",");
            if (vals.length <= 0) {
            }
            // parseInt@389
            origW = parseInt(vals.array[0]);
            if (vals.length <= 1) {
            }
            // trim@15799
            // parseInt@389
            origH = parseInt(trim(vals.array[1]));
            if (v == "true") {
              // thrown@23
              throw thrown("Rotation not supported in atlas")
            }
            // split@7
            vals = v.split(",");
            if (vals.length <= 0) {
            }
            // parseInt@389
            tileW = parseInt(vals.array[0]);
            if (vals.length <= 1) {
            }
            // trim@15799
            // parseInt@389
            tileH = parseInt(trim(vals.array[1]));
          }
          // split@7
          vals = v.split(",");
          if (vals.length <= 0) {
          }
          // parseInt@389
          tileX = parseInt(vals.array[0]);
          if (vals.length <= 1) {
          }
          // trim@15799
          // parseInt@389
          tileY = parseInt(trim(vals.array[1]));
        }
        tileDY = origH - tileH + tileDY;
        // sub@8464
        var t = sub(file, tileX * scale, tileY * scale, tileW * scale, tileH * scale, tileDX, tileDY);
        if (scale != 1) {
          // scaleToSize@8471
          t.scaleToSize(tileW, tileH);
        }
        // get@532
        var tl = this.contents.get(key);
        if (tl == null) {
          // alloc_array@333
          // <none>@334
          tl = <none>(alloc_array([missing expr], 0));
          // set@533
          this.contents.set(key, tl);
        }
        if (tl.length <= index) {
          // __expand@84
          tl.__expand(index);
        }
        tl.array[index] = {height: origH, t: t, width: origW};
      }
    }
    // iterator@537
    tl = this.contents.iterator();
    while (tl.hasNext()) {
      tl = tl.next();
      if (tl.length > 1) {
        if (tl.length <= 0) {
        }
        if (tl.array[0] == null) {
          // shift@66
        }
      }
    }
    return this.contents;
  }
}

