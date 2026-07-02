// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hdr.$Reader extends hl.Class {

  dynamic function decode(sRGB: Bool): other {
    var f = new haxe.io.BytesInput@10629(bytes, null, null);
    var width = 0;
    var height = 0;
    var keys = new haxe.ds.StringMap@137();
    while (true) {
      // readLine@14342
      var line = f.readLine();
      if (line == "") {
        break;
      }
      // charCodeAt@3
      if (line.charCodeAt(0) != null) {
        if (line.charCodeAt(0) == 35) {
          continue;
        }
      }
      // split@7
      var nameValue = line.split("=");
      if (nameValue.length > 1) {
        // shift@66
        // join@61
        // set@533
        keys.set(nameValue.shift(), nameValue.join("="));
      }
    }
    // readLine@14342
    // split@7
    var parts = f.readLine().split(" ");
    if (parts.length <= 1) {
    }
    // parseInt@389
    height = parseInt(parts.array[1]);
    if (parts.length <= 3) {
    }
    // parseInt@389
    width = parseInt(parts.array[3]);
    // get@532
    var gamma = if (keys.get("GAMMA") == "1") {
      true;
    } else {
      false;
    };
    // alloc@350
    var data = alloc(width * height * 4 * 4);
    var exposure = 1;
    // get@532
    var exp = keys.get("EXPOSURE");
    if (exp != null) {
      // parseFloat@390
      exp = parseFloat(exp);
      if (0.000000000001 <= exp) {
      }
      exposure = exp;
    }
    var gammaCorrect = if (sRGB) {
      1;
    } else {
      0.45454545454545453;
    };
    // alloc_bytes@14396
    // allocF64@57
    while (256 > 0) {
      var e = 0;
      e++;
      // math_pow@620
      // push@166
    }
    var gammaVals = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    while (256 > 0) {
      e = 0;
      e++;
      // math_pow@620
      // math_pow@620
      // push@166
    }
    var exps = allocF64(alloc_bytes(0), 0);
    // get@532
    var fmt = keys.get("FORMAT");
    if (fmt == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unsupported HDR format " + fmt)
    }
    if (fmt == "32-bit_rle_rgbe") {
      var dataPos = f.pos;
      var scanLen = width * 4;
      // alloc@350
      var scanLine = alloc(scanLen);
      var widthBE = width >> 8 || width && 255 << 8;
      data = data.b;
      while (height > 0) {
        var y = 0;
        y++;
        // getInt32@361
        var h = bytes.getInt32(dataPos);
        if (h && 65535 == 514) {
        }
        if (h >> 16 != widthBE) {
          // blit@353
          blit(scanLine, 0, bytes, dataPos, width * 4);
          dataPos = dataPos + width * 4;
          break;
        }
        dataPos = dataPos + 4;
        var p = 0;
        var end = width * 4;
        while (end > p) {
          reg37++;
          // get@351
          var len = bytes.get(dataPos);
          if (len > 128) {
            len = len - 128;
            reg40++;
            // get@351
            // fill@354
            scanLine.fill(p, len, bytes.get(reg37));
          }
          // blit@353
          blit(scanLine, p, bytes, reg40, len);
          dataPos = reg40 + len;
          p = p + len;
        }
        var pos = y * width * 16;
        while (width > 0) {
          var x = 0;
          x++;
          // get@351
          if (exps.length <= scanLine.get(x + reg37 * 3)) {
            e = 0;
          }
          e = exps.bytes[scanLine.get(x + reg37 * 3) << 3];
          // get@351
          if (gammaVals.length <= scanLine.get(x)) {
          }
          data[pos] = gammaVals.bytes[scanLine.get(x) << 3] * e;
          pos = pos + 4;
          // get@351
          if (gammaVals.length <= scanLine.get(x + reg37)) {
          }
          data[pos] = gammaVals.bytes[scanLine.get(x + reg37) << 3] * e;
          pos = pos + 4;
          // get@351
          if (gammaVals.length <= scanLine.get(x + reg37 << 1)) {
          }
          data[pos] = gammaVals.bytes[scanLine.get(x + reg37 << 1) << 3] * e;
          pos = pos + 4;
          data[pos] = 1;
          pos = pos + 4;
        }
      }
    } else {
      // __add__@21
      // thrown@23
      throw thrown("Unsupported HDR format " + fmt)
    }
    return {bytes: data, gamma: gamma, height: reg32, width: reg37};
  }
}

class hxd.fmt.hdr.Reader {

  static function decode(bytes: haxe.io.Bytes, sRGB: Bool): other {
    var f = new haxe.io.BytesInput@10629(bytes, null, null);
    var width = 0;
    var height = 0;
    var keys = new haxe.ds.StringMap@137();
    while (true) {
      // readLine@14342
      var line = f.readLine();
      if (line == "") {
        break;
      }
      // charCodeAt@3
      if (line.charCodeAt(0) != null) {
        if (line.charCodeAt(0) == 35) {
          continue;
        }
      }
      // split@7
      var nameValue = line.split("=");
      if (nameValue.length > 1) {
        // shift@66
        // join@61
        // set@533
        keys.set(nameValue.shift(), nameValue.join("="));
      }
    }
    // readLine@14342
    // split@7
    var parts = f.readLine().split(" ");
    if (parts.length <= 1) {
    }
    // parseInt@389
    height = parseInt(parts.array[1]);
    if (parts.length <= 3) {
    }
    // parseInt@389
    width = parseInt(parts.array[3]);
    // get@532
    var gamma = if (keys.get("GAMMA") == "1") {
      true;
    } else {
      false;
    };
    // alloc@350
    var data = alloc(width * height * 4 * 4);
    var exposure = 1;
    // get@532
    var exp = keys.get("EXPOSURE");
    if (exp != null) {
      // parseFloat@390
      exp = parseFloat(exp);
      if (0.000000000001 <= exp) {
      }
      exposure = exp;
    }
    var gammaCorrect = if (sRGB) {
      1;
    } else {
      0.45454545454545453;
    };
    // alloc_bytes@14396
    // allocF64@57
    while (256 > 0) {
      var e = 0;
      e++;
      // math_pow@620
      // push@166
    }
    var gammaVals = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    while (256 > 0) {
      e = 0;
      e++;
      // math_pow@620
      // math_pow@620
      // push@166
    }
    var exps = allocF64(alloc_bytes(0), 0);
    // get@532
    var fmt = keys.get("FORMAT");
    if (fmt == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unsupported HDR format " + fmt)
    }
    if (fmt == "32-bit_rle_rgbe") {
      var dataPos = f.pos;
      var scanLen = width * 4;
      // alloc@350
      var scanLine = alloc(scanLen);
      var widthBE = width >> 8 || width && 255 << 8;
      data = data.b;
      while (height > 0) {
        var y = 0;
        y++;
        // getInt32@361
        var h = bytes.getInt32(dataPos);
        if (h && 65535 == 514) {
        }
        if (h >> 16 != widthBE) {
          // blit@353
          blit(scanLine, 0, bytes, dataPos, width * 4);
          dataPos = dataPos + width * 4;
          break;
        }
        dataPos = dataPos + 4;
        var p = 0;
        var end = width * 4;
        while (end > p) {
          reg37++;
          // get@351
          var len = bytes.get(dataPos);
          if (len > 128) {
            len = len - 128;
            reg40++;
            // get@351
            // fill@354
            scanLine.fill(p, len, bytes.get(reg37));
          }
          // blit@353
          blit(scanLine, p, bytes, reg40, len);
          dataPos = reg40 + len;
          p = p + len;
        }
        var pos = y * width * 16;
        while (width > 0) {
          var x = 0;
          x++;
          // get@351
          if (exps.length <= scanLine.get(x + reg37 * 3)) {
            e = 0;
          }
          e = exps.bytes[scanLine.get(x + reg37 * 3) << 3];
          // get@351
          if (gammaVals.length <= scanLine.get(x)) {
          }
          data[pos] = gammaVals.bytes[scanLine.get(x) << 3] * e;
          pos = pos + 4;
          // get@351
          if (gammaVals.length <= scanLine.get(x + reg37)) {
          }
          data[pos] = gammaVals.bytes[scanLine.get(x + reg37) << 3] * e;
          pos = pos + 4;
          // get@351
          if (gammaVals.length <= scanLine.get(x + reg37 << 1)) {
          }
          data[pos] = gammaVals.bytes[scanLine.get(x + reg37 << 1) << 3] * e;
          pos = pos + 4;
          data[pos] = 1;
          pos = pos + 4;
        }
      }
    } else {
      // __add__@21
      // thrown@23
      throw thrown("Unsupported HDR format " + fmt)
    }
    return {bytes: data, gamma: gamma, height: reg32, width: reg37};
  }
}

