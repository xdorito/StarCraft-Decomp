// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.png.$Tools extends hl.Class {

  dynamic function buildGrey(height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgb = alloc(width * height + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgb.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        reg14++;
        // get@351
        // set@352
        rgb.set(reg10, data.get(r));
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColGrey(false), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgb, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  dynamic function build32BGRA(height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgba = alloc(width * height * 4 + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgba.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        // get@351
        // set@352
        rgba.set(reg10, data.get(r + 2));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 1));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 3));
        r = r + 4;
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColTrue(true), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgba, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  dynamic function getHeader(): other {
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 1) {
        var h = c.0;
        return h;
      }
    }
    // thrown@23
    throw thrown("Header not found")
  }

  dynamic function reverseBytes() {
    var p = 0;
    var i = 0;
    while (b.length >> 2 > i) {
      i++;
      // get@351
      b = b.get(p);
      // get@351
      var g = b.get(p + 1);
      // get@351
      var r = b.get(p + 2);
      // get@351
      var a = b.get(p + 3);
      reg10++;
      // set@352
      b.set(p, a);
      reg10++;
      // set@352
      b.set(reg10, r);
      reg10++;
      // set@352
      b.set(reg10, g);
      reg10++;
      // set@352
      b.set(reg10, b);
    }
  }

  dynamic function buildIndexed(height: Int, data: haxe.io.Bytes, palette: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgb = alloc(width * height + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg11++;
      // set@352
      rgb.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg14++;
        reg15++;
        // get@351
        // set@352
        rgb.set(reg11, data.get(r));
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: [unknown enum variant], height: reg10, interlaced: false, width: reg13}));
    // add@3043
    l.add(CPalette(palette));
    // run@28706
    // add@3043
    l.add(CData(run(rgb, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  dynamic function buildRGB(height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgb = alloc(width * height * 3 + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgb.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        // get@351
        // set@352
        rgb.set(reg10, data.get(r + 2));
        reg13++;
        // get@351
        // set@352
        rgb.set(reg13, data.get(r + 1));
        reg13++;
        // get@351
        // set@352
        rgb.set(reg13, data.get(r));
        r = r + 3;
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColTrue(false), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgb, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  dynamic function extractGrey(): haxe.io.Bytes {
    // getHeader@28692
    var h = getHeader(d);
    // alloc@350
    var grey = alloc(h.width * h.height);
    var data = null;
    var fullData = null;
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 2) {
        var b = c.0;
        if (fullData != null) {
          // __add@5200
          fullData.__add(b.b, 0, b.length);
        }
        if (data == null) {
          data = b;
        }
        fullData = new haxe.io.BytesBuffer@814();
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        data = null;
      }
    }
    if (fullData != null) {
      // getBytes@5201
      data = fullData.getBytes();
    }
    if (data == null) {
      // thrown@23
      throw thrown("Data not found")
    }
    // run@28703
    data = run(data);
    var r = 0;
    var w = 0;
    if (h.color.constructorIndex == 0) {
      var alpha = h.color.0;
      if (h.colbits != 8) {
        // thrown@23
        throw thrown("Unsupported color mode")
      }
      var width = h.width;
      if (alpha) {
      }
      var stride = 1 * width + 1;
      if (h.height * stride > data.length) {
        // thrown@23
        throw thrown("Not enough data")
      }
      var rinc = if (alpha) {
        2;
      } else {
        1;
      };
      while (h.height > 0) {
        var y = 0;
        y++;
        reg25++;
        // get@351
        var f = data.get(r);
        switch (f) {
          default:
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Invalid filter " + f)
            var x = 0;
            while (width > x) {
              x++;
              // get@351
              var v = data.get(reg25);
              r = reg25 + rinc;
              reg32++;
              // set@352
              grey.set(w, v);
            }
          case 1:
            var cv = 0;
            x = 0;
            while (reg29 > x) {
              x++;
              // get@351
              cv = cv + data.get(r);
              r = r + rinc;
              reg32++;
              // set@352
              grey.set(reg32, cv);
            }
          case 2:
            if (y == 0) {
              stride = 0;
            }
            stride = reg30;
            x = 0;
            while (stride > x) {
              x++;
              // get@351
              // get@351
              v = data.get(r) + grey.get(reg32 - stride);
              r = r + rinc;
              reg33++;
              // set@352
              grey.set(reg32, v);
            }
          case 3:
            cv = 0;
            if (y == 0) {
              stride = 0;
            }
            stride = reg30;
            x = 0;
            while (stride > x) {
              x++;
              // get@351
              // get@351
              cv = data.get(r) + cv + grey.get(reg33 - stride) >> 1 && 255;
              r = r + rinc;
              reg33++;
              // set@352
              grey.set(reg33, cv);
            }
          case 4:
            stride = reg31;
            cv = 0;
            while (stride > 0) {
              x = 0;
              x++;
              if (y == 0) {
              }
              // get@351
              if (x != 0) {
              }
              if (y == 0) {
              }
              // get@351
              if (0 > cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - cv) {
              }
              if (0 > cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride)) {
              }
              if (0 > cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride - 1)) {
              }
              if (-cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - cv <= -cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride)) {
                if (-cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - cv <= -cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride - 1)) {
                }
              }
              if (-cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride) <= -cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride - 1)) {
              }
              // get@351
              cv = grey.get(reg33 - stride - 1) + data.get(r) && 255;
              r = r + rinc;
              reg39++;
              // set@352
              grey.set(reg33, cv);
            }
        }
      }
    } else {
      // thrown@23
      throw thrown("Unsupported color mode")
    }
    return grey;
  }

  dynamic function extract(output: haxe.io.Bytes, expandAlpha: other): haxe.io.Bytes {
    expandAlpha = if (expandAlpha == null) {
      false;
    } else {
      expandAlpha;
    };
    // getHeader@28692
    var h = getHeader(d);
    var hasAlpha = false;
    switch (h.color.constructorIndex) {
      case 0:
        var alpha = h.color.0;
        hasAlpha = alpha;
        if (hasAlpha) {
        }
        var channels = 1;
      case 1:
        alpha = h.color.0;
        hasAlpha = alpha;
        if (hasAlpha) {
        }
        channels = 3;
      case 2:
        // thrown@23
        throw thrown("assert")
    }
    if (expandAlpha) {
      if (hasAlpha) {
        expandAlpha = false;
      }
    }
    var bpp = h.colbits >> 3;
    var outChannels = if (expandAlpha) {
      channels + 1;
    } else {
      channels;
    };
    if (output == null) {
      // alloc@350
      output = alloc(outChannels * bpp * h.width * h.height);
    }
    var data = null;
    var fullData = null;
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 2) {
        var b = c.0;
        if (fullData != null) {
          // __add@5200
          fullData.__add(b.b, 0, b.length);
        }
        if (data == null) {
          data = b;
        }
        fullData = new haxe.io.BytesBuffer@814();
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        data = null;
      }
    }
    if (fullData != null) {
      // getBytes@5201
      data = fullData.getBytes();
    }
    if (data == null) {
      // thrown@23
      throw thrown("Data not found")
    }
    // run@28703
    data = run(data);
    var r = 0;
    var w = 0;
    var width = h.width;
    var ncomps = outChannels * bpp;
    var upperLine = outChannels * bpp * width;
    var leftPixel = outChannels * bpp;
    if (h.height * ncomps * width + 1 > data.length) {
      // thrown@23
      throw thrown("Not enough data")
    }
    // alloc_bytes@14396
    // allocI32@53
    var i = 0;
    while (ncomps > i) {
      i++;
      // push@302
    }
    var tmp = allocI32(alloc_bytes(0), 0);
    while (h.height > 0) {
      var y = 0;
      y++;
      reg32++;
      // get@351
      var f = data.get(r);
      if (f != 0) {
        if (f != 2) {
          while (reg30 > 0) {
            i = 0;
            i++;
            if (tmp.length <= i) {
              // __expand@332
              tmp.__expand(i);
            }
            tmp.bytes[i << 2] = 0;
          }
        }
      }
      switch (f) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Invalid filter " + f)
          var x = 0;
          while (width > x) {
            x++;
            i = 0;
            while (reg36 > i) {
              i++;
              reg43++;
              reg44++;
              // get@351
              // set@352
              output.set(w, data.get(reg32));
            }
            if (expandAlpha) {
              reg38++;
              // set@352
              output.set(reg43, 255);
              if (bpp == 2) {
                reg38++;
                // set@352
                output.set(reg38, 255);
              }
            }
          }
        case 1:
          x = 0;
          while (reg36 > x) {
            x++;
            while (reg39 > 0) {
              i = 0;
              i++;
              if (tmp.length <= i) {
                // __expand@332
                tmp.__expand(i);
              }
              reg46++;
              // get@351
              tmp.bytes[i << 2] = tmp.bytes[i << 2] + data.get(reg44);
              reg43++;
              if (tmp.length <= i) {
              }
              // set@352
              output.set(reg38, tmp.bytes[i << 2]);
            }
            if (expandAlpha) {
              reg38++;
              // set@352
              output.set(reg43, 255);
              if (bpp == 2) {
                reg38++;
                // set@352
                output.set(reg38, 255);
              }
            }
          }
        case 2:
          if (y == 0) {
            var stride = 0;
          }
          stride = upperLine;
          x = 0;
          while (reg36 > x) {
            x++;
            i = 0;
            while (reg39 > i) {
              i++;
              reg44++;
              // get@351
              // get@351
              var v = data.get(reg46) + output.get(reg38 - stride);
              reg45++;
              // set@352
              output.set(reg38, v);
            }
            if (expandAlpha) {
              reg39++;
              // set@352
              output.set(reg45, 255);
              if (bpp == 2) {
                reg39++;
                // set@352
                output.set(reg39, 255);
              }
            }
          }
        case 3:
          if (y == 0) {
            stride = 0;
          }
          stride = stride;
          x = 0;
          while (reg37 > x) {
            x++;
            while (reg40 > 0) {
              i = 0;
              i++;
              reg45++;
              // get@351
              if (tmp.length <= i) {
              }
              // get@351
              if (tmp.length <= i) {
                // __expand@332
                tmp.__expand(i);
              }
              tmp.bytes[i << 2] = data.get(reg44) + tmp.bytes[i << 2] + output.get(reg39 - stride) >> 1 && 255;
              reg44++;
              if (tmp.length <= i) {
              }
              // set@352
              output.set(reg39, tmp.bytes[i << 2]);
            }
            if (expandAlpha) {
              reg39++;
              // set@352
              output.set(reg44, 255);
              if (bpp == 2) {
                reg39++;
                // set@352
                output.set(reg39, 255);
              }
            }
          }
        case 4:
          while (reg37 > 0) {
            x = 0;
            x++;
            while (reg40 > 0) {
              i = 0;
              i++;
              if (tmp.length <= i) {
              }
              if (y == 0) {
              }
              // get@351
              if (x != 0) {
              }
              if (y == 0) {
              }
              // get@351
              if (0 > tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - tmp.bytes[i << 2]) {
              }
              if (0 > tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride)) {
              }
              if (0 > tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride - leftPixel)) {
              }
              reg50++;
              if (-tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - tmp.bytes[i << 2] <= -tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride)) {
                if (-tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - tmp.bytes[i << 2] <= -tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride - leftPixel)) {
                }
              }
              if (-tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride) <= -tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride - leftPixel)) {
              }
              // get@351
              if (tmp.length <= i) {
                // __expand@332
                tmp.__expand(i);
              }
              tmp.bytes[i << 2] = output.get(reg39 - stride - leftPixel) + data.get(reg45) && 255;
              reg51++;
              if (tmp.length <= i) {
              }
              // set@352
              output.set(reg39, tmp.bytes[i << 2]);
            }
            if (expandAlpha) {
              reg38++;
              // set@352
              output.set(reg51, 255);
              if (bpp == 2) {
                reg38++;
                // set@352
                output.set(reg38, 255);
              }
            }
          }
      }
    }
    if (h.colbits == 16) {
      w = 0;
      x = 0;
      while (h.height * reg36 * outChannels > x) {
        x++;
        // get@351
        var a = output.get(w);
        // get@351
        b = output.get(w + 1);
        reg37++;
        // set@352
        output.set(w, b);
        reg37++;
        // set@352
        output.set(reg37, a);
      }
    }
    return output;
  }

  dynamic function extract32(bytes: haxe.io.Bytes, flipY: other): haxe.io.Bytes {
    // getHeader@28692
    var h = getHeader(d);
    var bgra = if (bytes == null) {
      // alloc@350
      alloc(h.width * h.height * 4);
    } else {
      bytes;
    };
    var data = null;
    var fullData = null;
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 2) {
        var b = c.0;
        if (fullData != null) {
          // __add@5200
          fullData.__add(b.b, 0, b.length);
        }
        if (data == null) {
          data = b;
        }
        fullData = new haxe.io.BytesBuffer@814();
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        data = null;
      }
    }
    if (fullData != null) {
      // getBytes@5201
      data = fullData.getBytes();
    }
    if (data == null) {
      // thrown@23
      throw thrown("Data not found")
    }
    // run@28703
    data = run(data);
    var r = 0;
    var w = 0;
    var lineDelta = 0;
    if (flipY) {
      lineDelta = -h.width * 8;
      w = h.height - 1 * h.width * 4;
    }
    flipY = if (flipY) {
      -1;
    } else {
      1;
    };
    switch (h.color.constructorIndex) {
      case 0:
        var alpha = h.color.0;
        if (h.colbits != 8) {
          // thrown@23
          throw thrown("Unsupported color mode")
        }
        var width = h.width;
        if (alpha) {
        }
        var stride = 1 * width + 1;
        if (h.height * stride > data.length) {
          // thrown@23
          throw thrown("Not enough data")
        }
        var alphvaIdx = -1;
        if (!alpha) {
          while (d.h != null) {
            var t = d.h.item;
            if (t.constructorIndex == 4) {
              if (t.0 == "tRNS") {
                data = t.1;
                if (2 <= data.length) {
                  // get@351
                  alphvaIdx = data.get(1);
                }
                break;
              }
            }
          }
        }
        while (h.height > 0) {
          var y = 0;
          y++;
          reg30++;
          // get@351
          var f = data.get(r);
          switch (f) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Invalid filter " + f)
              if (alpha) {
                var x = 0;
                while (width > x) {
                  x++;
                  reg35++;
                  // get@351
                  var v = data.get(reg30);
                  reg36++;
                  // set@352
                  bgra.set(w, v);
                  reg36++;
                  // set@352
                  bgra.set(reg36, v);
                  reg36++;
                  // set@352
                  bgra.set(reg36, v);
                  reg36++;
                  reg37++;
                  // get@351
                  // set@352
                  bgra.set(reg36, data.get(reg35));
                }
                break;
              }
              x = 0;
              while (reg33 > x) {
                x++;
                reg35++;
                // get@351
                v = data.get(reg37);
                reg36++;
                // set@352
                bgra.set(reg36, v);
                reg36++;
                // set@352
                bgra.set(reg36, v);
                reg36++;
                // set@352
                bgra.set(reg36, v);
                reg36++;
                if (v == alphvaIdx) {
                }
                // set@352
                bgra.set(reg36, 255);
              }
            case 1:
              var cv = 0;
              var ca = 0;
              if (alpha) {
                x = 0;
                while (reg33 > x) {
                  x++;
                  reg38++;
                  // get@351
                  cv = cv + data.get(reg35);
                  reg37++;
                  // set@352
                  bgra.set(reg36, cv);
                  reg37++;
                  // set@352
                  bgra.set(reg37, cv);
                  reg37++;
                  // set@352
                  bgra.set(reg37, cv);
                  reg38++;
                  // get@351
                  ca = ca + data.get(reg38);
                  reg37++;
                  // set@352
                  bgra.set(reg37, ca);
                }
                break;
              }
              x = 0;
              while (reg35 > x) {
                x++;
                reg38++;
                // get@351
                cv = cv + data.get(reg38);
                reg37++;
                // set@352
                bgra.set(reg37, cv);
                reg37++;
                // set@352
                bgra.set(reg37, cv);
                reg37++;
                // set@352
                bgra.set(reg37, cv);
                reg37++;
                if (cv == alphvaIdx) {
                }
                // set@352
                bgra.set(reg37, 255);
              }
            case 2:
              if (y == 0) {
                stride = 0;
              }
              stride = reg35 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg35 > x) {
                  x++;
                  reg36++;
                  // get@351
                  // get@351
                  v = data.get(reg38) + bgra.get(reg37 - stride);
                  reg37++;
                  // set@352
                  bgra.set(reg37, v);
                  reg37++;
                  // set@352
                  bgra.set(reg37, v);
                  reg37++;
                  // set@352
                  bgra.set(reg37, v);
                  reg37++;
                  // get@351
                  // get@351
                  var va = data.get(reg36) + bgra.get(reg37 - stride);
                  reg38++;
                  // set@352
                  bgra.set(reg37, va);
                }
                break;
              }
              x = 0;
              while (reg34 > x) {
                x++;
                reg36++;
                // get@351
                // get@351
                v = data.get(reg37) + bgra.get(reg38 - stride);
                reg37++;
                // set@352
                bgra.set(reg38, v);
                reg37++;
                // set@352
                bgra.set(reg37, v);
                reg37++;
                // set@352
                bgra.set(reg37, v);
                reg37++;
                if (v == alphvaIdx) {
                }
                // set@352
                bgra.set(reg37, 255);
              }
            case 3:
              cv = 0;
              ca = 0;
              if (y == 0) {
                stride = 0;
              }
              stride = reg34 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg34 > x) {
                  x++;
                  reg38++;
                  // get@351
                  // get@351
                  cv = data.get(reg36) + cv + bgra.get(reg37 - stride) >> 1 && 255;
                  reg38++;
                  // set@352
                  bgra.set(reg37, cv);
                  reg38++;
                  // set@352
                  bgra.set(reg38, cv);
                  reg38++;
                  // set@352
                  bgra.set(reg38, cv);
                  reg38++;
                  // get@351
                  // get@351
                  ca = data.get(reg38) + ca + bgra.get(reg38 - stride) >> 1 && 255;
                  reg38++;
                  // set@352
                  bgra.set(reg38, ca);
                }
                break;
              }
              x = 0;
              while (reg36 > x) {
                x++;
                reg38++;
                // get@351
                // get@351
                cv = data.get(reg38) + cv + bgra.get(reg38 - stride) >> 1 && 255;
                reg38++;
                // set@352
                bgra.set(reg38, cv);
                reg38++;
                // set@352
                bgra.set(reg38, cv);
                reg38++;
                // set@352
                bgra.set(reg38, cv);
                reg38++;
                if (cv == alphvaIdx) {
                }
                // set@352
                bgra.set(reg38, 255);
              }
            case 4:
              stride = reg36 * 4 * flipY;
              cv = 0;
              ca = 0;
              if (alpha) {
                while (reg36 > 0) {
                  x = 0;
                  x++;
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - cv) {
                  }
                  if (0 > cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride)) {
                  }
                  if (0 > cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride - 4)) {
                  }
                  reg44++;
                  if (-cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - cv <= -cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride)) {
                    if (-cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - cv <= -cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride - 4)) {
                    }
                  }
                  if (-cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride) <= -cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride - 4)) {
                  }
                  // get@351
                  cv = bgra.get(reg38 - stride - 4) + data.get(reg38) && 255;
                  reg45++;
                  // set@352
                  bgra.set(reg38, cv);
                  reg45++;
                  // set@352
                  bgra.set(reg45, cv);
                  reg45++;
                  // set@352
                  bgra.set(reg45, cv);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - ca) {
                  }
                  if (0 > ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride)) {
                  }
                  if (0 > ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride - 4)) {
                  }
                  reg51++;
                  if (-ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - ca <= -ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride)) {
                    if (-ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - ca <= -ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride - 4)) {
                    }
                  }
                  if (-ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride) <= -ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride - 4)) {
                  }
                  // get@351
                  ca = bgra.get(reg45 - stride - 4) + data.get(reg44) && 255;
                  reg52++;
                  // set@352
                  bgra.set(reg45, ca);
                }
                break;
              }
              while (reg36 > 0) {
                x = 0;
                x++;
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - cv) {
                }
                if (0 > cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride)) {
                }
                if (0 > cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride - 4)) {
                }
                reg44++;
                if (-cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - cv <= -cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride)) {
                  if (-cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - cv <= -cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride - 4)) {
                  }
                }
                if (-cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride) <= -cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride - 4)) {
                }
                // get@351
                cv = bgra.get(reg52 - stride - 4) + data.get(reg51) && 255;
                reg45++;
                // set@352
                bgra.set(reg52, cv);
                reg45++;
                // set@352
                bgra.set(reg45, cv);
                reg45++;
                // set@352
                bgra.set(reg45, cv);
                reg45++;
                if (cv == alphvaIdx) {
                }
                // set@352
                bgra.set(reg45, 255);
              }
          }
          w = reg45 + lineDelta;
        }
      case 1:
        alpha = h.color.0;
        if (h.colbits != 8) {
          // thrown@23
          throw thrown("Unsupported color mode")
        }
        width = h.width;
        if (alpha) {
        }
        stride = 3 * width + 1;
        if (h.height * stride > data.length) {
          // thrown@23
          throw thrown("Not enough data")
        }
        var alphaRed = -1;
        var alphaGreen = -1;
        var alphaBlue = -1;
        if (!alpha) {
          while (d.h != null) {
            t = d.h.item;
            if (t.constructorIndex == 4) {
              if (t.0 == "tRNS") {
                data = t.1;
                if (6 <= data.length) {
                  // get@351
                  alphaRed = data.get(1);
                  // get@351
                  alphaGreen = data.get(3);
                  // get@351
                  alphaBlue = data.get(5);
                }
                break;
              }
            }
          }
        }
        var cr = 0;
        var cg = 0;
        var cb = 0;
        ca = 0;
        while (h.height > 0) {
          y = 0;
          y++;
          reg37++;
          // get@351
          f = data.get(reg44);
          switch (f) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Invalid filter " + f)
              if (alpha) {
                x = 0;
                while (width > x) {
                  x++;
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(w, data.get(reg37 + 2));
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(reg37 + 1));
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(reg37));
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(reg37 + 3));
                  r = reg37 + 4;
                }
                break;
              }
              x = 0;
              while (reg39 > x) {
                x++;
                // get@351
                cb = data.get(r + 2);
                reg41++;
                // set@352
                bgra.set(reg41, cb);
                // get@351
                cg = data.get(r + 1);
                reg41++;
                // set@352
                bgra.set(reg41, cg);
                // get@351
                cr = data.get(r);
                reg41++;
                // set@352
                bgra.set(reg41, cr);
                reg41++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg41, 255);
                r = r + 3;
              }
            case 1:
              ca = 0;
              cb = ca;
              cg = cb;
              cr = cg;
              if (alpha) {
                x = 0;
                while (reg39 > x) {
                  x++;
                  // get@351
                  cb = cb + data.get(r + 2);
                  reg41++;
                  // set@352
                  bgra.set(reg41, cb);
                  // get@351
                  cg = cg + data.get(r + 1);
                  reg41++;
                  // set@352
                  bgra.set(reg41, cg);
                  // get@351
                  cr = cr + data.get(r);
                  reg41++;
                  // set@352
                  bgra.set(reg41, cr);
                  // get@351
                  ca = ca + data.get(r + 3);
                  reg41++;
                  // set@352
                  bgra.set(reg41, ca);
                  r = r + 4;
                }
                break;
              }
              x = 0;
              while (reg39 > x) {
                x++;
                // get@351
                cb = cb + data.get(r + 2);
                reg41++;
                // set@352
                bgra.set(reg41, cb);
                // get@351
                cg = cg + data.get(r + 1);
                reg41++;
                // set@352
                bgra.set(reg41, cg);
                // get@351
                cr = cr + data.get(r);
                reg41++;
                // set@352
                bgra.set(reg41, cr);
                reg41++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg41, 255);
                r = r + 3;
              }
            case 2:
              if (y == 0) {
                stride = 0;
              }
              stride = reg39 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg39 > x) {
                  x++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r + 2) + bgra.get(reg41 - stride));
                  reg41++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r + 1) + bgra.get(reg41 - stride));
                  reg41++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r) + bgra.get(reg41 - stride));
                  reg41++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r + 3) + bgra.get(reg41 - stride));
                  reg41++;
                  r = r + 4;
                }
                break;
              }
              x = 0;
              while (reg40 > x) {
                x++;
                // get@351
                // get@351
                cb = data.get(r + 2) + bgra.get(reg41 - stride);
                // set@352
                bgra.set(reg41, cb);
                reg41++;
                // get@351
                // get@351
                cg = data.get(r + 1) + bgra.get(reg41 - stride);
                // set@352
                bgra.set(reg41, cg);
                reg41++;
                // get@351
                // get@351
                cr = data.get(r) + bgra.get(reg41 - stride);
                // set@352
                bgra.set(reg41, cr);
                reg41++;
                reg42++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg41, 255);
                r = r + 3;
              }
            case 3:
              ca = 0;
              cb = ca;
              cg = cb;
              cr = cg;
              if (y == 0) {
                stride = 0;
              }
              stride = reg40 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg40 > x) {
                  x++;
                  // get@351
                  // get@351
                  cb = data.get(r + 2) + cb + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, cb);
                  // get@351
                  // get@351
                  cg = data.get(r + 1) + cg + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, cg);
                  // get@351
                  // get@351
                  cr = data.get(r) + cr + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, cr);
                  // get@351
                  // get@351
                  ca = data.get(r + 3) + ca + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, ca);
                  r = r + 4;
                }
                break;
              }
              x = 0;
              while (reg40 > x) {
                x++;
                // get@351
                // get@351
                cb = data.get(r + 2) + cb + bgra.get(reg42 - stride) >> 1 && 255;
                reg42++;
                // set@352
                bgra.set(reg42, cb);
                // get@351
                // get@351
                cg = data.get(r + 1) + cg + bgra.get(reg42 - stride) >> 1 && 255;
                reg42++;
                // set@352
                bgra.set(reg42, cg);
                // get@351
                // get@351
                cr = data.get(r) + cr + bgra.get(reg42 - stride) >> 1 && 255;
                reg42++;
                // set@352
                bgra.set(reg42, cr);
                reg42++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg42, 255);
                r = r + 3;
              }
            case 4:
              stride = reg40 * 4 * flipY;
              ca = 0;
              cb = ca;
              cg = cb;
              cr = cg;
              if (alpha) {
                while (reg40 > 0) {
                  x = 0;
                  x++;
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - cb) {
                  }
                  if (0 > cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride)) {
                  }
                  if (0 > cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride - 4)) {
                  }
                  if (-cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - cb <= -cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride)) {
                    if (-cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - cb <= -cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride - 4)) {
                    }
                  }
                  if (-cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride) <= -cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride - 4)) {
                  }
                  // get@351
                  cb = bgra.get(reg42 - stride - 4) + data.get(r + 2) && 255;
                  reg48++;
                  // set@352
                  bgra.set(reg42, cb);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg) {
                  }
                  if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                  }
                  if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                  }
                  if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                    if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                    }
                  }
                  if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride) <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                  }
                  // get@351
                  cg = bgra.get(reg48 - stride - 4) + data.get(r + 1) && 255;
                  reg54++;
                  // set@352
                  bgra.set(reg48, cg);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr) {
                  }
                  if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                  }
                  if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                  }
                  if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                    if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                    }
                  }
                  if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride) <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                  }
                  // get@351
                  cr = bgra.get(reg54 - stride - 4) + data.get(r) && 255;
                  reg60++;
                  // set@352
                  bgra.set(reg54, cr);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - ca) {
                  }
                  if (0 > ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride)) {
                  }
                  if (0 > ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride - 4)) {
                  }
                  if (-ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - ca <= -ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride)) {
                    if (-ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - ca <= -ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride - 4)) {
                    }
                  }
                  if (-ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride) <= -ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride - 4)) {
                  }
                  // get@351
                  ca = bgra.get(reg60 - stride - 4) + data.get(r + 3) && 255;
                  reg66++;
                  // set@352
                  bgra.set(reg60, ca);
                  r = r + 4;
                }
                break;
              }
              while (reg40 > 0) {
                x = 0;
                x++;
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - cb) {
                }
                if (0 > cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride)) {
                }
                if (0 > cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride - 4)) {
                }
                if (-cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - cb <= -cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride)) {
                  if (-cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - cb <= -cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride - 4)) {
                  }
                }
                if (-cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride) <= -cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride - 4)) {
                }
                // get@351
                cb = bgra.get(reg66 - stride - 4) + data.get(r + 2) && 255;
                reg48++;
                // set@352
                bgra.set(reg66, cb);
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg) {
                }
                if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                }
                if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                }
                if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                  if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                  }
                }
                if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride) <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                }
                // get@351
                cg = bgra.get(reg48 - stride - 4) + data.get(r + 1) && 255;
                reg54++;
                // set@352
                bgra.set(reg48, cg);
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr) {
                }
                if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                }
                if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                }
                if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                  if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                  }
                }
                if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride) <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                }
                // get@351
                cr = bgra.get(reg54 - stride - 4) + data.get(r) && 255;
                reg60++;
                // set@352
                bgra.set(reg54, cr);
                reg60++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg60, 255);
                r = r + 3;
              }
          }
          w = reg60 + lineDelta;
        }
      case 2:
        // getPalette@28699
        var pal = getPalette(d);
        if (pal == null) {
          // thrown@23
          throw thrown("PNG Palette is missing")
        }
        alpha = null;
        while (d.h != null) {
          t = d.h.item;
          if (t.constructorIndex == 4) {
            if (t.0 == "tRNS") {
              data = t.1;
              alpha = data;
              break;
            }
          }
        }
        if (alpha != null) {
          if (1 << h.colbits > alpha.length) {
            // alloc@350
            var alpha2 = alloc(1 << h.colbits);
            // blit@353
            blit(alpha2, 0, alpha, 0, alpha.length);
            // fill@354
            alpha2.fill(alpha.length, alpha2.length - alpha.length, 255);
            alpha = alpha2;
          }
        }
        width = h.width;
        // math_ceil@621
        stride = math_ceil(width * h.colbits / 8) + 1;
        if (h.height * stride > data.length) {
          // thrown@23
          throw thrown("Not enough data")
        }
        var rline = stride - 1;
        while (h.height > 0) {
          y = 0;
          y++;
          reg30++;
          // get@351
          f = data.get(r);
          if (f == 0) {
            r = reg30 + rline;
            continue;
          }
          switch (f) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Invalid filter " + f)
              c = 0;
              x = 0;
              while (width > x) {
                x++;
                // get@351
                v = data.get(r);
                c = c + v;
                reg37++;
                // set@352
                data.set(r, c && 255);
              }
            case 2:
              if (y == 0) {
                stride = 0;
              }
              stride = rline + 1;
              x = 0;
              while (reg34 > x) {
                x++;
                // get@351
                v = data.get(reg37);
                // get@351
                // set@352
                data.set(reg37, v + data.get(reg37 - stride));
                reg37++;
              }
            case 3:
              c = 0;
              if (y == 0) {
                stride = 0;
              }
              stride = rline + 1;
              x = 0;
              while (reg34 > x) {
                x++;
                // get@351
                v = data.get(reg37);
                // get@351
                c = v + c + data.get(reg37 - stride) >> 1 && 255;
                reg38++;
                // set@352
                data.set(reg37, c);
              }
            case 4:
              stride = rline + 1;
              c = 0;
              while (reg35 > 0) {
                x = 0;
                x++;
                // get@351
                v = data.get(reg38);
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - c) {
                }
                if (0 > c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride)) {
                }
                if (0 > c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride - 1)) {
                }
                if (-c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - c <= -c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride)) {
                  if (-c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - c <= -c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride - 1)) {
                  }
                }
                if (-c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride) <= -c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride - 1)) {
                }
                c = data.get(reg38 - stride - 1) + v && 255;
                reg44++;
                // set@352
                data.set(reg38, c);
              }
          }
        }
        r = 0;
        if (h.colbits == 8) {
          y = 0;
          while (h.height > y) {
            y++;
            r++;
            x = 0;
            while (h.width > x) {
              x++;
              reg35++;
              // get@351
              c = data.get(r);
              reg36++;
              // get@351
              // set@352
              bgra.set(w, pal.get(c * 3 + 2));
              reg36++;
              // get@351
              // set@352
              bgra.set(reg36, pal.get(c * 3 + 1));
              reg36++;
              // get@351
              // set@352
              bgra.set(reg36, pal.get(c * 3));
              reg36++;
              if (alpha != null) {
                // get@351
              }
              // set@352
              bgra.set(reg36, 255);
            }
            w = reg36 + lineDelta;
          }
        } else {
          if (8 > h.colbits) {
            var req = h.colbits;
            var mask = 1 << req - 1;
            y = 0;
            while (h.height > y) {
              y++;
              reg35++;
              var bits = 0;
              var nbits = 0;
              x = 0;
              while (h.width > x) {
                x++;
                if (req > nbits) {
                  reg40++;
                  // get@351
                  bits = bits << 8 || data.get(reg35);
                  nbits = nbits + 8;
                }
                c = bits >> nbits - req && mask;
                nbits = nbits - req;
                reg40++;
                // get@351
                // set@352
                bgra.set(w, pal.get(c * 3 + 2));
                reg40++;
                // get@351
                // set@352
                bgra.set(reg40, pal.get(c * 3 + 1));
                reg40++;
                // get@351
                // set@352
                bgra.set(reg40, pal.get(c * 3));
                reg40++;
                if (alpha != null) {
                  // get@351
                }
                // set@352
                bgra.set(reg40, 255);
              }
              w = reg40 + lineDelta;
            }
          } else {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown(h.colbits + " indexed bits per pixel not supported")
          }
        }
    }
    return bgra;
  }

  dynamic function build32ARGB(height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgba = alloc(width * height * 4 + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgba.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        // get@351
        // set@352
        rgba.set(reg10, data.get(r + 1));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 2));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 3));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r));
        r = r + 4;
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColTrue(true), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgba, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  dynamic function getPalette(): haxe.io.Bytes {
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 3) {
        var b = c.0;
        return b;
      }
    }
    return null;
  }

  dynamic function filter(x: Int, y: Int, stride: Int, prev: Int, p: Int, numChannels: other): Int {
    numChannels = if (numChannels == null) {
      4;
    } else {
      numChannels;
    };
    var b = if (y == 0) {
      0;
    } else {
      // get@351
      data.get(p - stride);
    };
    if (x != 0) {
    }
    var c = if (y == 0) {
      0;
    } else {
      // get@351
      data.get(p - stride - numChannels);
    };
    var k = prev + b - c;
    var pa = k - prev;
    if (0 > pa) {
      pa = -pa;
    }
    var pb = k - b;
    if (0 > pb) {
      pb = -pb;
    }
    var pc = k - c;
    if (0 > pc) {
      pc = -pc;
    }
    if (pa <= pb) {
      if (pa <= pc) {
        return prev;
      }
    }
    if (pb <= pc) {
      return b;
    }
    return c;
  }
}

class format.png.Tools {

  static function buildGrey(width: Int, height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgb = alloc(width * height + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgb.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        reg14++;
        // get@351
        // set@352
        rgb.set(reg10, data.get(r));
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColGrey(false), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgb, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  static function build32BGRA(width: Int, height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgba = alloc(width * height * 4 + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgba.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        // get@351
        // set@352
        rgba.set(reg10, data.get(r + 2));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 1));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 3));
        r = r + 4;
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColTrue(true), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgba, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  static function getHeader(d: haxe.ds.List): other {
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 1) {
        var h = c.0;
        return h;
      }
    }
    // thrown@23
    throw thrown("Header not found")
  }

  static function reverseBytes(b: haxe.io.Bytes) {
    var p = 0;
    var i = 0;
    while (b.length >> 2 > i) {
      i++;
      // get@351
      b = b.get(p);
      // get@351
      var g = b.get(p + 1);
      // get@351
      var r = b.get(p + 2);
      // get@351
      var a = b.get(p + 3);
      reg10++;
      // set@352
      b.set(p, a);
      reg10++;
      // set@352
      b.set(reg10, r);
      reg10++;
      // set@352
      b.set(reg10, g);
      reg10++;
      // set@352
      b.set(reg10, b);
    }
  }

  static function buildIndexed(width: Int, height: Int, data: haxe.io.Bytes, palette: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgb = alloc(width * height + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg11++;
      // set@352
      rgb.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg14++;
        reg15++;
        // get@351
        // set@352
        rgb.set(reg11, data.get(r));
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: [unknown enum variant], height: reg10, interlaced: false, width: reg13}));
    // add@3043
    l.add(CPalette(palette));
    // run@28706
    // add@3043
    l.add(CData(run(rgb, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  static function buildRGB(width: Int, height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgb = alloc(width * height * 3 + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgb.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        // get@351
        // set@352
        rgb.set(reg10, data.get(r + 2));
        reg13++;
        // get@351
        // set@352
        rgb.set(reg13, data.get(r + 1));
        reg13++;
        // get@351
        // set@352
        rgb.set(reg13, data.get(r));
        r = r + 3;
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColTrue(false), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgb, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  static function extractGrey(d: haxe.ds.List): haxe.io.Bytes {
    // getHeader@28692
    var h = getHeader(d);
    // alloc@350
    var grey = alloc(h.width * h.height);
    var data = null;
    var fullData = null;
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 2) {
        var b = c.0;
        if (fullData != null) {
          // __add@5200
          fullData.__add(b.b, 0, b.length);
        }
        if (data == null) {
          data = b;
        }
        fullData = new haxe.io.BytesBuffer@814();
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        data = null;
      }
    }
    if (fullData != null) {
      // getBytes@5201
      data = fullData.getBytes();
    }
    if (data == null) {
      // thrown@23
      throw thrown("Data not found")
    }
    // run@28703
    data = run(data);
    var r = 0;
    var w = 0;
    if (h.color.constructorIndex == 0) {
      var alpha = h.color.0;
      if (h.colbits != 8) {
        // thrown@23
        throw thrown("Unsupported color mode")
      }
      var width = h.width;
      if (alpha) {
      }
      var stride = 1 * width + 1;
      if (h.height * stride > data.length) {
        // thrown@23
        throw thrown("Not enough data")
      }
      var rinc = if (alpha) {
        2;
      } else {
        1;
      };
      while (h.height > 0) {
        var y = 0;
        y++;
        reg25++;
        // get@351
        var f = data.get(r);
        switch (f) {
          default:
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Invalid filter " + f)
            var x = 0;
            while (width > x) {
              x++;
              // get@351
              var v = data.get(reg25);
              r = reg25 + rinc;
              reg32++;
              // set@352
              grey.set(w, v);
            }
          case 1:
            var cv = 0;
            x = 0;
            while (reg29 > x) {
              x++;
              // get@351
              cv = cv + data.get(r);
              r = r + rinc;
              reg32++;
              // set@352
              grey.set(reg32, cv);
            }
          case 2:
            if (y == 0) {
              stride = 0;
            }
            stride = reg30;
            x = 0;
            while (stride > x) {
              x++;
              // get@351
              // get@351
              v = data.get(r) + grey.get(reg32 - stride);
              r = r + rinc;
              reg33++;
              // set@352
              grey.set(reg32, v);
            }
          case 3:
            cv = 0;
            if (y == 0) {
              stride = 0;
            }
            stride = reg30;
            x = 0;
            while (stride > x) {
              x++;
              // get@351
              // get@351
              cv = data.get(r) + cv + grey.get(reg33 - stride) >> 1 && 255;
              r = r + rinc;
              reg33++;
              // set@352
              grey.set(reg33, cv);
            }
          case 4:
            stride = reg31;
            cv = 0;
            while (stride > 0) {
              x = 0;
              x++;
              if (y == 0) {
              }
              // get@351
              if (x != 0) {
              }
              if (y == 0) {
              }
              // get@351
              if (0 > cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - cv) {
              }
              if (0 > cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride)) {
              }
              if (0 > cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride - 1)) {
              }
              if (-cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - cv <= -cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride)) {
                if (-cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - cv <= -cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride - 1)) {
                }
              }
              if (-cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride) <= -cv + grey.get(reg33 - stride) - grey.get(reg33 - stride - 1) - grey.get(reg33 - stride - 1)) {
              }
              // get@351
              cv = grey.get(reg33 - stride - 1) + data.get(r) && 255;
              r = r + rinc;
              reg39++;
              // set@352
              grey.set(reg33, cv);
            }
        }
      }
    } else {
      // thrown@23
      throw thrown("Unsupported color mode")
    }
    return grey;
  }

  static function extract(d: haxe.ds.List, output: haxe.io.Bytes, expandAlpha: other): haxe.io.Bytes {
    expandAlpha = if (expandAlpha == null) {
      false;
    } else {
      expandAlpha;
    };
    // getHeader@28692
    var h = getHeader(d);
    var hasAlpha = false;
    switch (h.color.constructorIndex) {
      case 0:
        var alpha = h.color.0;
        hasAlpha = alpha;
        if (hasAlpha) {
        }
        var channels = 1;
      case 1:
        alpha = h.color.0;
        hasAlpha = alpha;
        if (hasAlpha) {
        }
        channels = 3;
      case 2:
        // thrown@23
        throw thrown("assert")
    }
    if (expandAlpha) {
      if (hasAlpha) {
        expandAlpha = false;
      }
    }
    var bpp = h.colbits >> 3;
    var outChannels = if (expandAlpha) {
      channels + 1;
    } else {
      channels;
    };
    if (output == null) {
      // alloc@350
      output = alloc(outChannels * bpp * h.width * h.height);
    }
    var data = null;
    var fullData = null;
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 2) {
        var b = c.0;
        if (fullData != null) {
          // __add@5200
          fullData.__add(b.b, 0, b.length);
        }
        if (data == null) {
          data = b;
        }
        fullData = new haxe.io.BytesBuffer@814();
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        data = null;
      }
    }
    if (fullData != null) {
      // getBytes@5201
      data = fullData.getBytes();
    }
    if (data == null) {
      // thrown@23
      throw thrown("Data not found")
    }
    // run@28703
    data = run(data);
    var r = 0;
    var w = 0;
    var width = h.width;
    var ncomps = outChannels * bpp;
    var upperLine = outChannels * bpp * width;
    var leftPixel = outChannels * bpp;
    if (h.height * ncomps * width + 1 > data.length) {
      // thrown@23
      throw thrown("Not enough data")
    }
    // alloc_bytes@14396
    // allocI32@53
    var i = 0;
    while (ncomps > i) {
      i++;
      // push@302
    }
    var tmp = allocI32(alloc_bytes(0), 0);
    while (h.height > 0) {
      var y = 0;
      y++;
      reg32++;
      // get@351
      var f = data.get(r);
      if (f != 0) {
        if (f != 2) {
          while (reg30 > 0) {
            i = 0;
            i++;
            if (tmp.length <= i) {
              // __expand@332
              tmp.__expand(i);
            }
            tmp.bytes[i << 2] = 0;
          }
        }
      }
      switch (f) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Invalid filter " + f)
          var x = 0;
          while (width > x) {
            x++;
            i = 0;
            while (reg36 > i) {
              i++;
              reg43++;
              reg44++;
              // get@351
              // set@352
              output.set(w, data.get(reg32));
            }
            if (expandAlpha) {
              reg38++;
              // set@352
              output.set(reg43, 255);
              if (bpp == 2) {
                reg38++;
                // set@352
                output.set(reg38, 255);
              }
            }
          }
        case 1:
          x = 0;
          while (reg36 > x) {
            x++;
            while (reg39 > 0) {
              i = 0;
              i++;
              if (tmp.length <= i) {
                // __expand@332
                tmp.__expand(i);
              }
              reg46++;
              // get@351
              tmp.bytes[i << 2] = tmp.bytes[i << 2] + data.get(reg44);
              reg43++;
              if (tmp.length <= i) {
              }
              // set@352
              output.set(reg38, tmp.bytes[i << 2]);
            }
            if (expandAlpha) {
              reg38++;
              // set@352
              output.set(reg43, 255);
              if (bpp == 2) {
                reg38++;
                // set@352
                output.set(reg38, 255);
              }
            }
          }
        case 2:
          if (y == 0) {
            var stride = 0;
          }
          stride = upperLine;
          x = 0;
          while (reg36 > x) {
            x++;
            i = 0;
            while (reg39 > i) {
              i++;
              reg44++;
              // get@351
              // get@351
              var v = data.get(reg46) + output.get(reg38 - stride);
              reg45++;
              // set@352
              output.set(reg38, v);
            }
            if (expandAlpha) {
              reg39++;
              // set@352
              output.set(reg45, 255);
              if (bpp == 2) {
                reg39++;
                // set@352
                output.set(reg39, 255);
              }
            }
          }
        case 3:
          if (y == 0) {
            stride = 0;
          }
          stride = stride;
          x = 0;
          while (reg37 > x) {
            x++;
            while (reg40 > 0) {
              i = 0;
              i++;
              reg45++;
              // get@351
              if (tmp.length <= i) {
              }
              // get@351
              if (tmp.length <= i) {
                // __expand@332
                tmp.__expand(i);
              }
              tmp.bytes[i << 2] = data.get(reg44) + tmp.bytes[i << 2] + output.get(reg39 - stride) >> 1 && 255;
              reg44++;
              if (tmp.length <= i) {
              }
              // set@352
              output.set(reg39, tmp.bytes[i << 2]);
            }
            if (expandAlpha) {
              reg39++;
              // set@352
              output.set(reg44, 255);
              if (bpp == 2) {
                reg39++;
                // set@352
                output.set(reg39, 255);
              }
            }
          }
        case 4:
          while (reg37 > 0) {
            x = 0;
            x++;
            while (reg40 > 0) {
              i = 0;
              i++;
              if (tmp.length <= i) {
              }
              if (y == 0) {
              }
              // get@351
              if (x != 0) {
              }
              if (y == 0) {
              }
              // get@351
              if (0 > tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - tmp.bytes[i << 2]) {
              }
              if (0 > tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride)) {
              }
              if (0 > tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride - leftPixel)) {
              }
              reg50++;
              if (-tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - tmp.bytes[i << 2] <= -tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride)) {
                if (-tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - tmp.bytes[i << 2] <= -tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride - leftPixel)) {
                }
              }
              if (-tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride) <= -tmp.bytes[i << 2] + output.get(reg39 - stride) - output.get(reg39 - stride - leftPixel) - output.get(reg39 - stride - leftPixel)) {
              }
              // get@351
              if (tmp.length <= i) {
                // __expand@332
                tmp.__expand(i);
              }
              tmp.bytes[i << 2] = output.get(reg39 - stride - leftPixel) + data.get(reg45) && 255;
              reg51++;
              if (tmp.length <= i) {
              }
              // set@352
              output.set(reg39, tmp.bytes[i << 2]);
            }
            if (expandAlpha) {
              reg38++;
              // set@352
              output.set(reg51, 255);
              if (bpp == 2) {
                reg38++;
                // set@352
                output.set(reg38, 255);
              }
            }
          }
      }
    }
    if (h.colbits == 16) {
      w = 0;
      x = 0;
      while (h.height * reg36 * outChannels > x) {
        x++;
        // get@351
        var a = output.get(w);
        // get@351
        b = output.get(w + 1);
        reg37++;
        // set@352
        output.set(w, b);
        reg37++;
        // set@352
        output.set(reg37, a);
      }
    }
    return output;
  }

  static function extract32(d: haxe.ds.List, bytes: haxe.io.Bytes, flipY: other): haxe.io.Bytes {
    // getHeader@28692
    var h = getHeader(d);
    var bgra = if (bytes == null) {
      // alloc@350
      alloc(h.width * h.height * 4);
    } else {
      bytes;
    };
    var data = null;
    var fullData = null;
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 2) {
        var b = c.0;
        if (fullData != null) {
          // __add@5200
          fullData.__add(b.b, 0, b.length);
        }
        if (data == null) {
          data = b;
        }
        fullData = new haxe.io.BytesBuffer@814();
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        // __add@5200
        fullData.__add(data.b, 0, data.length);
        data = null;
      }
    }
    if (fullData != null) {
      // getBytes@5201
      data = fullData.getBytes();
    }
    if (data == null) {
      // thrown@23
      throw thrown("Data not found")
    }
    // run@28703
    data = run(data);
    var r = 0;
    var w = 0;
    var lineDelta = 0;
    if (flipY) {
      lineDelta = -h.width * 8;
      w = h.height - 1 * h.width * 4;
    }
    flipY = if (flipY) {
      -1;
    } else {
      1;
    };
    switch (h.color.constructorIndex) {
      case 0:
        var alpha = h.color.0;
        if (h.colbits != 8) {
          // thrown@23
          throw thrown("Unsupported color mode")
        }
        var width = h.width;
        if (alpha) {
        }
        var stride = 1 * width + 1;
        if (h.height * stride > data.length) {
          // thrown@23
          throw thrown("Not enough data")
        }
        var alphvaIdx = -1;
        if (!alpha) {
          while (d.h != null) {
            var t = d.h.item;
            if (t.constructorIndex == 4) {
              if (t.0 == "tRNS") {
                data = t.1;
                if (2 <= data.length) {
                  // get@351
                  alphvaIdx = data.get(1);
                }
                break;
              }
            }
          }
        }
        while (h.height > 0) {
          var y = 0;
          y++;
          reg30++;
          // get@351
          var f = data.get(r);
          switch (f) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Invalid filter " + f)
              if (alpha) {
                var x = 0;
                while (width > x) {
                  x++;
                  reg35++;
                  // get@351
                  var v = data.get(reg30);
                  reg36++;
                  // set@352
                  bgra.set(w, v);
                  reg36++;
                  // set@352
                  bgra.set(reg36, v);
                  reg36++;
                  // set@352
                  bgra.set(reg36, v);
                  reg36++;
                  reg37++;
                  // get@351
                  // set@352
                  bgra.set(reg36, data.get(reg35));
                }
                break;
              }
              x = 0;
              while (reg33 > x) {
                x++;
                reg35++;
                // get@351
                v = data.get(reg37);
                reg36++;
                // set@352
                bgra.set(reg36, v);
                reg36++;
                // set@352
                bgra.set(reg36, v);
                reg36++;
                // set@352
                bgra.set(reg36, v);
                reg36++;
                if (v == alphvaIdx) {
                }
                // set@352
                bgra.set(reg36, 255);
              }
            case 1:
              var cv = 0;
              var ca = 0;
              if (alpha) {
                x = 0;
                while (reg33 > x) {
                  x++;
                  reg38++;
                  // get@351
                  cv = cv + data.get(reg35);
                  reg37++;
                  // set@352
                  bgra.set(reg36, cv);
                  reg37++;
                  // set@352
                  bgra.set(reg37, cv);
                  reg37++;
                  // set@352
                  bgra.set(reg37, cv);
                  reg38++;
                  // get@351
                  ca = ca + data.get(reg38);
                  reg37++;
                  // set@352
                  bgra.set(reg37, ca);
                }
                break;
              }
              x = 0;
              while (reg35 > x) {
                x++;
                reg38++;
                // get@351
                cv = cv + data.get(reg38);
                reg37++;
                // set@352
                bgra.set(reg37, cv);
                reg37++;
                // set@352
                bgra.set(reg37, cv);
                reg37++;
                // set@352
                bgra.set(reg37, cv);
                reg37++;
                if (cv == alphvaIdx) {
                }
                // set@352
                bgra.set(reg37, 255);
              }
            case 2:
              if (y == 0) {
                stride = 0;
              }
              stride = reg35 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg35 > x) {
                  x++;
                  reg36++;
                  // get@351
                  // get@351
                  v = data.get(reg38) + bgra.get(reg37 - stride);
                  reg37++;
                  // set@352
                  bgra.set(reg37, v);
                  reg37++;
                  // set@352
                  bgra.set(reg37, v);
                  reg37++;
                  // set@352
                  bgra.set(reg37, v);
                  reg37++;
                  // get@351
                  // get@351
                  var va = data.get(reg36) + bgra.get(reg37 - stride);
                  reg38++;
                  // set@352
                  bgra.set(reg37, va);
                }
                break;
              }
              x = 0;
              while (reg34 > x) {
                x++;
                reg36++;
                // get@351
                // get@351
                v = data.get(reg37) + bgra.get(reg38 - stride);
                reg37++;
                // set@352
                bgra.set(reg38, v);
                reg37++;
                // set@352
                bgra.set(reg37, v);
                reg37++;
                // set@352
                bgra.set(reg37, v);
                reg37++;
                if (v == alphvaIdx) {
                }
                // set@352
                bgra.set(reg37, 255);
              }
            case 3:
              cv = 0;
              ca = 0;
              if (y == 0) {
                stride = 0;
              }
              stride = reg34 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg34 > x) {
                  x++;
                  reg38++;
                  // get@351
                  // get@351
                  cv = data.get(reg36) + cv + bgra.get(reg37 - stride) >> 1 && 255;
                  reg38++;
                  // set@352
                  bgra.set(reg37, cv);
                  reg38++;
                  // set@352
                  bgra.set(reg38, cv);
                  reg38++;
                  // set@352
                  bgra.set(reg38, cv);
                  reg38++;
                  // get@351
                  // get@351
                  ca = data.get(reg38) + ca + bgra.get(reg38 - stride) >> 1 && 255;
                  reg38++;
                  // set@352
                  bgra.set(reg38, ca);
                }
                break;
              }
              x = 0;
              while (reg36 > x) {
                x++;
                reg38++;
                // get@351
                // get@351
                cv = data.get(reg38) + cv + bgra.get(reg38 - stride) >> 1 && 255;
                reg38++;
                // set@352
                bgra.set(reg38, cv);
                reg38++;
                // set@352
                bgra.set(reg38, cv);
                reg38++;
                // set@352
                bgra.set(reg38, cv);
                reg38++;
                if (cv == alphvaIdx) {
                }
                // set@352
                bgra.set(reg38, 255);
              }
            case 4:
              stride = reg36 * 4 * flipY;
              cv = 0;
              ca = 0;
              if (alpha) {
                while (reg36 > 0) {
                  x = 0;
                  x++;
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - cv) {
                  }
                  if (0 > cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride)) {
                  }
                  if (0 > cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride - 4)) {
                  }
                  reg44++;
                  if (-cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - cv <= -cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride)) {
                    if (-cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - cv <= -cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride - 4)) {
                    }
                  }
                  if (-cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride) <= -cv + bgra.get(reg38 - stride) - bgra.get(reg38 - stride - 4) - bgra.get(reg38 - stride - 4)) {
                  }
                  // get@351
                  cv = bgra.get(reg38 - stride - 4) + data.get(reg38) && 255;
                  reg45++;
                  // set@352
                  bgra.set(reg38, cv);
                  reg45++;
                  // set@352
                  bgra.set(reg45, cv);
                  reg45++;
                  // set@352
                  bgra.set(reg45, cv);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - ca) {
                  }
                  if (0 > ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride)) {
                  }
                  if (0 > ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride - 4)) {
                  }
                  reg51++;
                  if (-ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - ca <= -ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride)) {
                    if (-ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - ca <= -ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride - 4)) {
                    }
                  }
                  if (-ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride) <= -ca + bgra.get(reg45 - stride) - bgra.get(reg45 - stride - 4) - bgra.get(reg45 - stride - 4)) {
                  }
                  // get@351
                  ca = bgra.get(reg45 - stride - 4) + data.get(reg44) && 255;
                  reg52++;
                  // set@352
                  bgra.set(reg45, ca);
                }
                break;
              }
              while (reg36 > 0) {
                x = 0;
                x++;
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - cv) {
                }
                if (0 > cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride)) {
                }
                if (0 > cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride - 4)) {
                }
                reg44++;
                if (-cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - cv <= -cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride)) {
                  if (-cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - cv <= -cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride - 4)) {
                  }
                }
                if (-cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride) <= -cv + bgra.get(reg52 - stride) - bgra.get(reg52 - stride - 4) - bgra.get(reg52 - stride - 4)) {
                }
                // get@351
                cv = bgra.get(reg52 - stride - 4) + data.get(reg51) && 255;
                reg45++;
                // set@352
                bgra.set(reg52, cv);
                reg45++;
                // set@352
                bgra.set(reg45, cv);
                reg45++;
                // set@352
                bgra.set(reg45, cv);
                reg45++;
                if (cv == alphvaIdx) {
                }
                // set@352
                bgra.set(reg45, 255);
              }
          }
          w = reg45 + lineDelta;
        }
      case 1:
        alpha = h.color.0;
        if (h.colbits != 8) {
          // thrown@23
          throw thrown("Unsupported color mode")
        }
        width = h.width;
        if (alpha) {
        }
        stride = 3 * width + 1;
        if (h.height * stride > data.length) {
          // thrown@23
          throw thrown("Not enough data")
        }
        var alphaRed = -1;
        var alphaGreen = -1;
        var alphaBlue = -1;
        if (!alpha) {
          while (d.h != null) {
            t = d.h.item;
            if (t.constructorIndex == 4) {
              if (t.0 == "tRNS") {
                data = t.1;
                if (6 <= data.length) {
                  // get@351
                  alphaRed = data.get(1);
                  // get@351
                  alphaGreen = data.get(3);
                  // get@351
                  alphaBlue = data.get(5);
                }
                break;
              }
            }
          }
        }
        var cr = 0;
        var cg = 0;
        var cb = 0;
        ca = 0;
        while (h.height > 0) {
          y = 0;
          y++;
          reg37++;
          // get@351
          f = data.get(reg44);
          switch (f) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Invalid filter " + f)
              if (alpha) {
                x = 0;
                while (width > x) {
                  x++;
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(w, data.get(reg37 + 2));
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(reg37 + 1));
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(reg37));
                  reg41++;
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(reg37 + 3));
                  r = reg37 + 4;
                }
                break;
              }
              x = 0;
              while (reg39 > x) {
                x++;
                // get@351
                cb = data.get(r + 2);
                reg41++;
                // set@352
                bgra.set(reg41, cb);
                // get@351
                cg = data.get(r + 1);
                reg41++;
                // set@352
                bgra.set(reg41, cg);
                // get@351
                cr = data.get(r);
                reg41++;
                // set@352
                bgra.set(reg41, cr);
                reg41++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg41, 255);
                r = r + 3;
              }
            case 1:
              ca = 0;
              cb = ca;
              cg = cb;
              cr = cg;
              if (alpha) {
                x = 0;
                while (reg39 > x) {
                  x++;
                  // get@351
                  cb = cb + data.get(r + 2);
                  reg41++;
                  // set@352
                  bgra.set(reg41, cb);
                  // get@351
                  cg = cg + data.get(r + 1);
                  reg41++;
                  // set@352
                  bgra.set(reg41, cg);
                  // get@351
                  cr = cr + data.get(r);
                  reg41++;
                  // set@352
                  bgra.set(reg41, cr);
                  // get@351
                  ca = ca + data.get(r + 3);
                  reg41++;
                  // set@352
                  bgra.set(reg41, ca);
                  r = r + 4;
                }
                break;
              }
              x = 0;
              while (reg39 > x) {
                x++;
                // get@351
                cb = cb + data.get(r + 2);
                reg41++;
                // set@352
                bgra.set(reg41, cb);
                // get@351
                cg = cg + data.get(r + 1);
                reg41++;
                // set@352
                bgra.set(reg41, cg);
                // get@351
                cr = cr + data.get(r);
                reg41++;
                // set@352
                bgra.set(reg41, cr);
                reg41++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg41, 255);
                r = r + 3;
              }
            case 2:
              if (y == 0) {
                stride = 0;
              }
              stride = reg39 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg39 > x) {
                  x++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r + 2) + bgra.get(reg41 - stride));
                  reg41++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r + 1) + bgra.get(reg41 - stride));
                  reg41++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r) + bgra.get(reg41 - stride));
                  reg41++;
                  // get@351
                  // get@351
                  // set@352
                  bgra.set(reg41, data.get(r + 3) + bgra.get(reg41 - stride));
                  reg41++;
                  r = r + 4;
                }
                break;
              }
              x = 0;
              while (reg40 > x) {
                x++;
                // get@351
                // get@351
                cb = data.get(r + 2) + bgra.get(reg41 - stride);
                // set@352
                bgra.set(reg41, cb);
                reg41++;
                // get@351
                // get@351
                cg = data.get(r + 1) + bgra.get(reg41 - stride);
                // set@352
                bgra.set(reg41, cg);
                reg41++;
                // get@351
                // get@351
                cr = data.get(r) + bgra.get(reg41 - stride);
                // set@352
                bgra.set(reg41, cr);
                reg41++;
                reg42++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg41, 255);
                r = r + 3;
              }
            case 3:
              ca = 0;
              cb = ca;
              cg = cb;
              cr = cg;
              if (y == 0) {
                stride = 0;
              }
              stride = reg40 * 4 * flipY;
              if (alpha) {
                x = 0;
                while (reg40 > x) {
                  x++;
                  // get@351
                  // get@351
                  cb = data.get(r + 2) + cb + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, cb);
                  // get@351
                  // get@351
                  cg = data.get(r + 1) + cg + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, cg);
                  // get@351
                  // get@351
                  cr = data.get(r) + cr + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, cr);
                  // get@351
                  // get@351
                  ca = data.get(r + 3) + ca + bgra.get(reg42 - stride) >> 1 && 255;
                  reg42++;
                  // set@352
                  bgra.set(reg42, ca);
                  r = r + 4;
                }
                break;
              }
              x = 0;
              while (reg40 > x) {
                x++;
                // get@351
                // get@351
                cb = data.get(r + 2) + cb + bgra.get(reg42 - stride) >> 1 && 255;
                reg42++;
                // set@352
                bgra.set(reg42, cb);
                // get@351
                // get@351
                cg = data.get(r + 1) + cg + bgra.get(reg42 - stride) >> 1 && 255;
                reg42++;
                // set@352
                bgra.set(reg42, cg);
                // get@351
                // get@351
                cr = data.get(r) + cr + bgra.get(reg42 - stride) >> 1 && 255;
                reg42++;
                // set@352
                bgra.set(reg42, cr);
                reg42++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg42, 255);
                r = r + 3;
              }
            case 4:
              stride = reg40 * 4 * flipY;
              ca = 0;
              cb = ca;
              cg = cb;
              cr = cg;
              if (alpha) {
                while (reg40 > 0) {
                  x = 0;
                  x++;
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - cb) {
                  }
                  if (0 > cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride)) {
                  }
                  if (0 > cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride - 4)) {
                  }
                  if (-cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - cb <= -cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride)) {
                    if (-cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - cb <= -cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride - 4)) {
                    }
                  }
                  if (-cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride) <= -cb + bgra.get(reg42 - stride) - bgra.get(reg42 - stride - 4) - bgra.get(reg42 - stride - 4)) {
                  }
                  // get@351
                  cb = bgra.get(reg42 - stride - 4) + data.get(r + 2) && 255;
                  reg48++;
                  // set@352
                  bgra.set(reg42, cb);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg) {
                  }
                  if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                  }
                  if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                  }
                  if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                    if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                    }
                  }
                  if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride) <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                  }
                  // get@351
                  cg = bgra.get(reg48 - stride - 4) + data.get(r + 1) && 255;
                  reg54++;
                  // set@352
                  bgra.set(reg48, cg);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr) {
                  }
                  if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                  }
                  if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                  }
                  if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                    if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                    }
                  }
                  if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride) <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                  }
                  // get@351
                  cr = bgra.get(reg54 - stride - 4) + data.get(r) && 255;
                  reg60++;
                  // set@352
                  bgra.set(reg54, cr);
                  if (y == 0) {
                  }
                  // get@351
                  if (x != 0) {
                  }
                  if (y == 0) {
                  }
                  // get@351
                  if (0 > ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - ca) {
                  }
                  if (0 > ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride)) {
                  }
                  if (0 > ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride - 4)) {
                  }
                  if (-ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - ca <= -ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride)) {
                    if (-ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - ca <= -ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride - 4)) {
                    }
                  }
                  if (-ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride) <= -ca + bgra.get(reg60 - stride) - bgra.get(reg60 - stride - 4) - bgra.get(reg60 - stride - 4)) {
                  }
                  // get@351
                  ca = bgra.get(reg60 - stride - 4) + data.get(r + 3) && 255;
                  reg66++;
                  // set@352
                  bgra.set(reg60, ca);
                  r = r + 4;
                }
                break;
              }
              while (reg40 > 0) {
                x = 0;
                x++;
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - cb) {
                }
                if (0 > cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride)) {
                }
                if (0 > cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride - 4)) {
                }
                if (-cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - cb <= -cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride)) {
                  if (-cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - cb <= -cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride - 4)) {
                  }
                }
                if (-cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride) <= -cb + bgra.get(reg66 - stride) - bgra.get(reg66 - stride - 4) - bgra.get(reg66 - stride - 4)) {
                }
                // get@351
                cb = bgra.get(reg66 - stride - 4) + data.get(r + 2) && 255;
                reg48++;
                // set@352
                bgra.set(reg66, cb);
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg) {
                }
                if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                }
                if (0 > cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                }
                if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride)) {
                  if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - cg <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                  }
                }
                if (-cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride) <= -cg + bgra.get(reg48 - stride) - bgra.get(reg48 - stride - 4) - bgra.get(reg48 - stride - 4)) {
                }
                // get@351
                cg = bgra.get(reg48 - stride - 4) + data.get(r + 1) && 255;
                reg54++;
                // set@352
                bgra.set(reg48, cg);
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr) {
                }
                if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                }
                if (0 > cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                }
                if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride)) {
                  if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - cr <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                  }
                }
                if (-cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride) <= -cr + bgra.get(reg54 - stride) - bgra.get(reg54 - stride - 4) - bgra.get(reg54 - stride - 4)) {
                }
                // get@351
                cr = bgra.get(reg54 - stride - 4) + data.get(r) && 255;
                reg60++;
                // set@352
                bgra.set(reg54, cr);
                reg60++;
                if (cr == alphaRed) {
                  if (cg == alphaGreen) {
                    if (cb == alphaBlue) {
                    }
                  }
                }
                // set@352
                bgra.set(reg60, 255);
                r = r + 3;
              }
          }
          w = reg60 + lineDelta;
        }
      case 2:
        // getPalette@28699
        var pal = getPalette(d);
        if (pal == null) {
          // thrown@23
          throw thrown("PNG Palette is missing")
        }
        alpha = null;
        while (d.h != null) {
          t = d.h.item;
          if (t.constructorIndex == 4) {
            if (t.0 == "tRNS") {
              data = t.1;
              alpha = data;
              break;
            }
          }
        }
        if (alpha != null) {
          if (1 << h.colbits > alpha.length) {
            // alloc@350
            var alpha2 = alloc(1 << h.colbits);
            // blit@353
            blit(alpha2, 0, alpha, 0, alpha.length);
            // fill@354
            alpha2.fill(alpha.length, alpha2.length - alpha.length, 255);
            alpha = alpha2;
          }
        }
        width = h.width;
        // math_ceil@621
        stride = math_ceil(width * h.colbits / 8) + 1;
        if (h.height * stride > data.length) {
          // thrown@23
          throw thrown("Not enough data")
        }
        var rline = stride - 1;
        while (h.height > 0) {
          y = 0;
          y++;
          reg30++;
          // get@351
          f = data.get(r);
          if (f == 0) {
            r = reg30 + rline;
            continue;
          }
          switch (f) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Invalid filter " + f)
              c = 0;
              x = 0;
              while (width > x) {
                x++;
                // get@351
                v = data.get(r);
                c = c + v;
                reg37++;
                // set@352
                data.set(r, c && 255);
              }
            case 2:
              if (y == 0) {
                stride = 0;
              }
              stride = rline + 1;
              x = 0;
              while (reg34 > x) {
                x++;
                // get@351
                v = data.get(reg37);
                // get@351
                // set@352
                data.set(reg37, v + data.get(reg37 - stride));
                reg37++;
              }
            case 3:
              c = 0;
              if (y == 0) {
                stride = 0;
              }
              stride = rline + 1;
              x = 0;
              while (reg34 > x) {
                x++;
                // get@351
                v = data.get(reg37);
                // get@351
                c = v + c + data.get(reg37 - stride) >> 1 && 255;
                reg38++;
                // set@352
                data.set(reg37, c);
              }
            case 4:
              stride = rline + 1;
              c = 0;
              while (reg35 > 0) {
                x = 0;
                x++;
                // get@351
                v = data.get(reg38);
                if (y == 0) {
                }
                // get@351
                if (x != 0) {
                }
                if (y == 0) {
                }
                // get@351
                if (0 > c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - c) {
                }
                if (0 > c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride)) {
                }
                if (0 > c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride - 1)) {
                }
                if (-c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - c <= -c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride)) {
                  if (-c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - c <= -c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride - 1)) {
                  }
                }
                if (-c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride) <= -c + data.get(reg38 - stride) - data.get(reg38 - stride - 1) - data.get(reg38 - stride - 1)) {
                }
                c = data.get(reg38 - stride - 1) + v && 255;
                reg44++;
                // set@352
                data.set(reg38, c);
              }
          }
        }
        r = 0;
        if (h.colbits == 8) {
          y = 0;
          while (h.height > y) {
            y++;
            r++;
            x = 0;
            while (h.width > x) {
              x++;
              reg35++;
              // get@351
              c = data.get(r);
              reg36++;
              // get@351
              // set@352
              bgra.set(w, pal.get(c * 3 + 2));
              reg36++;
              // get@351
              // set@352
              bgra.set(reg36, pal.get(c * 3 + 1));
              reg36++;
              // get@351
              // set@352
              bgra.set(reg36, pal.get(c * 3));
              reg36++;
              if (alpha != null) {
                // get@351
              }
              // set@352
              bgra.set(reg36, 255);
            }
            w = reg36 + lineDelta;
          }
        } else {
          if (8 > h.colbits) {
            var req = h.colbits;
            var mask = 1 << req - 1;
            y = 0;
            while (h.height > y) {
              y++;
              reg35++;
              var bits = 0;
              var nbits = 0;
              x = 0;
              while (h.width > x) {
                x++;
                if (req > nbits) {
                  reg40++;
                  // get@351
                  bits = bits << 8 || data.get(reg35);
                  nbits = nbits + 8;
                }
                c = bits >> nbits - req && mask;
                nbits = nbits - req;
                reg40++;
                // get@351
                // set@352
                bgra.set(w, pal.get(c * 3 + 2));
                reg40++;
                // get@351
                // set@352
                bgra.set(reg40, pal.get(c * 3 + 1));
                reg40++;
                // get@351
                // set@352
                bgra.set(reg40, pal.get(c * 3));
                reg40++;
                if (alpha != null) {
                  // get@351
                }
                // set@352
                bgra.set(reg40, 255);
              }
              w = reg40 + lineDelta;
            }
          } else {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown(h.colbits + " indexed bits per pixel not supported")
          }
        }
    }
    return bgra;
  }

  static function build32ARGB(width: Int, height: Int, data: haxe.io.Bytes, level: other): haxe.ds.List {
    if (level == null) {
    }
    // alloc@350
    var rgba = alloc(width * height * 4 + height);
    var w = 0;
    var r = 0;
    var y = 0;
    while (height > y) {
      y++;
      reg10++;
      // set@352
      rgba.set(w, 0);
      var x = 0;
      while (width > x) {
        x++;
        reg13++;
        // get@351
        // set@352
        rgba.set(reg10, data.get(r + 1));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 2));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r + 3));
        reg13++;
        // get@351
        // set@352
        rgba.set(reg13, data.get(r));
        r = r + 4;
      }
    }
    var l = new haxe.ds.List@325();
    // add@3043
    l.add(CHeader({colbits: 8, color: ColTrue(true), height: reg9, interlaced: false, width: reg12}));
    // run@28706
    // add@3043
    l.add(CData(run(rgba, 9)));
    // add@3043
    l.add([unknown enum variant]);
    return l;
  }

  static function getPalette(d: haxe.ds.List): haxe.io.Bytes {
    while (d.h != null) {
      var c = d.h.item;
      if (c.constructorIndex == 3) {
        var b = c.0;
        return b;
      }
    }
    return null;
  }

  static function filter(data: haxe.io.Bytes, x: Int, y: Int, stride: Int, prev: Int, p: Int, numChannels: other): Int {
    numChannels = if (numChannels == null) {
      4;
    } else {
      numChannels;
    };
    var b = if (y == 0) {
      0;
    } else {
      // get@351
      data.get(p - stride);
    };
    if (x != 0) {
    }
    var c = if (y == 0) {
      0;
    } else {
      // get@351
      data.get(p - stride - numChannels);
    };
    var k = prev + b - c;
    var pa = k - prev;
    if (0 > pa) {
      pa = -pa;
    }
    var pb = k - b;
    if (0 > pb) {
      pb = -pb;
    }
    var pc = k - c;
    if (0 > pc) {
      pc = -pc;
    }
    if (pa <= pb) {
      if (pa <= pc) {
        return prev;
      }
    }
    if (pb <= pc) {
      return b;
    }
    return c;
  }
}

