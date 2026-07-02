// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.gif.$Tools extends hl.Class {
  var LN2: Float;

  dynamic function loopCount(): Int {
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      if (block.constructorIndex == 1) {
        if (block.0.constructorIndex == 3) {
          if (block.0.0.constructorIndex == 0) {
            var loops = block.0.0.0;
            return loops;
          }
        }
      }
    }
    return 1;
  }

  dynamic function log2(): Float {
    // math_log@624
    return math_log(val) / format.gif.$Tools.LN2;
  }

  dynamic function frame(frameIndex: Int): other {
    var counter = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      if (block.constructorIndex == 0) {
        var frame = block.0;
        if (counter == frameIndex) {
          return frame;
        }
        counter++;
      }
    }
    return null;
  }

  dynamic function extractRGBA(frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frameCaret == frameIndex) {
            // alloc@350
            var bytes = alloc(frame.width * frame.height * 4);
            if (frame.localColorTable) {
              var ct = frame.colorTable;
            }
            ct = data.globalColorTable;
            if (ct == null) {
              // thrown@23
              throw thrown("Frame does not have a color table!")
            }
            if (gce != null) {
              if (gce.hasTransparentColor) {
                var transparentIndex = gce.transparentIndex * 3;
              }
            }
            transparentIndex = -1;
            var writeCaret = 0;
            while (frame.pixels.length > 0) {
              var i = 0;
              i++;
              // get@351
              var index = frame.pixels.get(i) * 3;
              // get@351
              // set@352
              bytes.set(writeCaret, ct.get(index));
              // get@351
              // set@352
              bytes.set(writeCaret + 1, ct.get(index + 1));
              // get@351
              // set@352
              bytes.set(writeCaret + 2, ct.get(index + 2));
              if (transparentIndex == index) {
                // set@352
                bytes.set(writeCaret + 3, 0);
              }
              // set@352
              bytes.set(writeCaret + 3, 255);
              writeCaret = writeCaret + 4;
            }
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return null;
  }

  dynamic function framesCount(): Int {
    var frames = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      if (block.constructorIndex == 0) {
        frames++;
      }
    }
    return frames;
  }

  dynamic function graphicControl(frameIndex: Int): other {
    var counter = 0;
    var gce = null;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (counter == frameIndex) {
            return gce;
          }
          gce = null;
          counter++;
        case 1:
          if (block.0.constructorIndex == 0) {
            var g = block.0.0;
            gce = g;
          }
      }
    }
    return null;
  }

  dynamic function extractFullRGBA(frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    // alloc@350
    var bytes = alloc(data.logicalScreenDescriptor.width * data.logicalScreenDescriptor.height * 4);
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frame.localColorTable) {
            var ct = frame.colorTable;
          }
          ct = data.globalColorTable;
          if (ct == null) {
            // thrown@23
            throw thrown("Frame does not have a color table!")
          }
          if (gce != null) {
            if (gce.hasTransparentColor) {
              var transparentIndex = gce.transparentIndex * 3;
            }
          }
          transparentIndex = -1;
          var pixels = frame.pixels;
          var x = 0;
          var writeCaret = frame.y * data.logicalScreenDescriptor.width + frame.x * 4;
          var lineSkip = data.logicalScreenDescriptor.width - frame.width * 4 + 4;
          if (frameCaret != frameIndex) {
            if (gce != null) {
              var disposalMethod = gce.disposalMethod;
            }
          }
          disposalMethod = [unknown enum variant];
          switch (disposalMethod.constructorIndex) {
            default:
              while (pixels.length > 0) {
                var i = 0;
                i++;
                // get@351
                var index = pixels.get(i) * 3;
                if (transparentIndex != index) {
                  // get@351
                  // set@352
                  bytes.set(writeCaret, ct.get(index));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 1, ct.get(index + 1));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 2, ct.get(index + 2));
                  // set@352
                  bytes.set(writeCaret + 3, 255);
                }
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 2:
              i = 0;
              while (pixels.length > i) {
                i++;
                // set@352
                bytes.set(writeCaret, 0);
                // set@352
                bytes.set(writeCaret + 1, 0);
                // set@352
                bytes.set(writeCaret + 2, 0);
                // set@352
                bytes.set(writeCaret + 3, 0);
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 3:
          }
          if (frameCaret == frameIndex) {
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return bytes;
  }

  dynamic function extractFullBGRA(frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    // alloc@350
    var bytes = alloc(data.logicalScreenDescriptor.width * data.logicalScreenDescriptor.height * 4);
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frame.localColorTable) {
            var ct = frame.colorTable;
          }
          ct = data.globalColorTable;
          if (ct == null) {
            // thrown@23
            throw thrown("Frame does not have a color table!")
          }
          if (gce != null) {
            if (gce.hasTransparentColor) {
              var transparentIndex = gce.transparentIndex * 3;
            }
          }
          transparentIndex = -1;
          var pixels = frame.pixels;
          var x = 0;
          var writeCaret = frame.y * data.logicalScreenDescriptor.width + frame.x * 4;
          var lineSkip = data.logicalScreenDescriptor.width - frame.width * 4 + 4;
          if (frameCaret != frameIndex) {
            if (gce != null) {
              var disposalMethod = gce.disposalMethod;
            }
          }
          disposalMethod = [unknown enum variant];
          switch (disposalMethod.constructorIndex) {
            default:
              while (pixels.length > 0) {
                var i = 0;
                i++;
                // get@351
                var index = pixels.get(i) * 3;
                if (transparentIndex != index) {
                  // get@351
                  // set@352
                  bytes.set(writeCaret, ct.get(index + 2));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 1, ct.get(index + 1));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 2, ct.get(index));
                  // set@352
                  bytes.set(writeCaret + 3, 255);
                }
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 2:
              i = 0;
              while (pixels.length > i) {
                i++;
                // set@352
                bytes.set(writeCaret, 0);
                // set@352
                bytes.set(writeCaret + 1, 0);
                // set@352
                bytes.set(writeCaret + 2, 0);
                // set@352
                bytes.set(writeCaret + 3, 0);
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 3:
          }
          if (frameCaret == frameIndex) {
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return bytes;
  }

  dynamic function extractBGRA(frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frameCaret == frameIndex) {
            // alloc@350
            var bytes = alloc(frame.width * frame.height * 4);
            if (frame.localColorTable) {
              var ct = frame.colorTable;
            }
            ct = data.globalColorTable;
            if (ct == null) {
              // thrown@23
              throw thrown("Frame does not have a color table!")
            }
            if (gce != null) {
              if (gce.hasTransparentColor) {
                var transparentIndex = gce.transparentIndex * 3;
              }
            }
            transparentIndex = -1;
            var writeCaret = 0;
            while (frame.pixels.length > 0) {
              var i = 0;
              i++;
              // get@351
              var index = frame.pixels.get(i) * 3;
              // get@351
              // set@352
              bytes.set(writeCaret, ct.get(index + 2));
              // get@351
              // set@352
              bytes.set(writeCaret + 1, ct.get(index + 1));
              // get@351
              // set@352
              bytes.set(writeCaret + 2, ct.get(index));
              if (transparentIndex == index) {
                // set@352
                bytes.set(writeCaret + 3, 0);
              }
              // set@352
              bytes.set(writeCaret + 3, 255);
              writeCaret = writeCaret + 4;
            }
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return null;
  }
}

class format.gif.Tools {
  static var LN2: Float;

  static function loopCount(data: other): Int {
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      if (block.constructorIndex == 1) {
        if (block.0.constructorIndex == 3) {
          if (block.0.0.constructorIndex == 0) {
            var loops = block.0.0.0;
            return loops;
          }
        }
      }
    }
    return 1;
  }

  static function log2(val: Float): Float {
    // math_log@624
    return math_log(val) / format.gif.$Tools.LN2;
  }

  static function frame(data: other, frameIndex: Int): other {
    var counter = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      if (block.constructorIndex == 0) {
        var frame = block.0;
        if (counter == frameIndex) {
          return frame;
        }
        counter++;
      }
    }
    return null;
  }

  static function extractRGBA(data: other, frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frameCaret == frameIndex) {
            // alloc@350
            var bytes = alloc(frame.width * frame.height * 4);
            if (frame.localColorTable) {
              var ct = frame.colorTable;
            }
            ct = data.globalColorTable;
            if (ct == null) {
              // thrown@23
              throw thrown("Frame does not have a color table!")
            }
            if (gce != null) {
              if (gce.hasTransparentColor) {
                var transparentIndex = gce.transparentIndex * 3;
              }
            }
            transparentIndex = -1;
            var writeCaret = 0;
            while (frame.pixels.length > 0) {
              var i = 0;
              i++;
              // get@351
              var index = frame.pixels.get(i) * 3;
              // get@351
              // set@352
              bytes.set(writeCaret, ct.get(index));
              // get@351
              // set@352
              bytes.set(writeCaret + 1, ct.get(index + 1));
              // get@351
              // set@352
              bytes.set(writeCaret + 2, ct.get(index + 2));
              if (transparentIndex == index) {
                // set@352
                bytes.set(writeCaret + 3, 0);
              }
              // set@352
              bytes.set(writeCaret + 3, 255);
              writeCaret = writeCaret + 4;
            }
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return null;
  }

  static function framesCount(data: other): Int {
    var frames = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      if (block.constructorIndex == 0) {
        frames++;
      }
    }
    return frames;
  }

  static function graphicControl(data: other, frameIndex: Int): other {
    var counter = 0;
    var gce = null;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (counter == frameIndex) {
            return gce;
          }
          gce = null;
          counter++;
        case 1:
          if (block.0.constructorIndex == 0) {
            var g = block.0.0;
            gce = g;
          }
      }
    }
    return null;
  }

  static function extractFullRGBA(data: other, frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    // alloc@350
    var bytes = alloc(data.logicalScreenDescriptor.width * data.logicalScreenDescriptor.height * 4);
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frame.localColorTable) {
            var ct = frame.colorTable;
          }
          ct = data.globalColorTable;
          if (ct == null) {
            // thrown@23
            throw thrown("Frame does not have a color table!")
          }
          if (gce != null) {
            if (gce.hasTransparentColor) {
              var transparentIndex = gce.transparentIndex * 3;
            }
          }
          transparentIndex = -1;
          var pixels = frame.pixels;
          var x = 0;
          var writeCaret = frame.y * data.logicalScreenDescriptor.width + frame.x * 4;
          var lineSkip = data.logicalScreenDescriptor.width - frame.width * 4 + 4;
          if (frameCaret != frameIndex) {
            if (gce != null) {
              var disposalMethod = gce.disposalMethod;
            }
          }
          disposalMethod = [unknown enum variant];
          switch (disposalMethod.constructorIndex) {
            default:
              while (pixels.length > 0) {
                var i = 0;
                i++;
                // get@351
                var index = pixels.get(i) * 3;
                if (transparentIndex != index) {
                  // get@351
                  // set@352
                  bytes.set(writeCaret, ct.get(index));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 1, ct.get(index + 1));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 2, ct.get(index + 2));
                  // set@352
                  bytes.set(writeCaret + 3, 255);
                }
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 2:
              i = 0;
              while (pixels.length > i) {
                i++;
                // set@352
                bytes.set(writeCaret, 0);
                // set@352
                bytes.set(writeCaret + 1, 0);
                // set@352
                bytes.set(writeCaret + 2, 0);
                // set@352
                bytes.set(writeCaret + 3, 0);
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 3:
          }
          if (frameCaret == frameIndex) {
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return bytes;
  }

  static function extractFullBGRA(data: other, frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    // alloc@350
    var bytes = alloc(data.logicalScreenDescriptor.width * data.logicalScreenDescriptor.height * 4);
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frame.localColorTable) {
            var ct = frame.colorTable;
          }
          ct = data.globalColorTable;
          if (ct == null) {
            // thrown@23
            throw thrown("Frame does not have a color table!")
          }
          if (gce != null) {
            if (gce.hasTransparentColor) {
              var transparentIndex = gce.transparentIndex * 3;
            }
          }
          transparentIndex = -1;
          var pixels = frame.pixels;
          var x = 0;
          var writeCaret = frame.y * data.logicalScreenDescriptor.width + frame.x * 4;
          var lineSkip = data.logicalScreenDescriptor.width - frame.width * 4 + 4;
          if (frameCaret != frameIndex) {
            if (gce != null) {
              var disposalMethod = gce.disposalMethod;
            }
          }
          disposalMethod = [unknown enum variant];
          switch (disposalMethod.constructorIndex) {
            default:
              while (pixels.length > 0) {
                var i = 0;
                i++;
                // get@351
                var index = pixels.get(i) * 3;
                if (transparentIndex != index) {
                  // get@351
                  // set@352
                  bytes.set(writeCaret, ct.get(index + 2));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 1, ct.get(index + 1));
                  // get@351
                  // set@352
                  bytes.set(writeCaret + 2, ct.get(index));
                  // set@352
                  bytes.set(writeCaret + 3, 255);
                }
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 2:
              i = 0;
              while (pixels.length > i) {
                i++;
                // set@352
                bytes.set(writeCaret, 0);
                // set@352
                bytes.set(writeCaret + 1, 0);
                // set@352
                bytes.set(writeCaret + 2, 0);
                // set@352
                bytes.set(writeCaret + 3, 0);
                x++;
                if (x == frame.width) {
                  x = 0;
                  writeCaret = writeCaret + lineSkip;
                }
                writeCaret = writeCaret + 4;
              }
            case 3:
          }
          if (frameCaret == frameIndex) {
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return bytes;
  }

  static function extractBGRA(data: other, frameIndex: Int): haxe.io.Bytes {
    var gce = null;
    var frameCaret = 0;
    while (data.blocks.h != null) {
      var block = data.blocks.h.item;
      switch (block.constructorIndex) {
        case 0:
          var frame = block.0;
          if (frameCaret == frameIndex) {
            // alloc@350
            var bytes = alloc(frame.width * frame.height * 4);
            if (frame.localColorTable) {
              var ct = frame.colorTable;
            }
            ct = data.globalColorTable;
            if (ct == null) {
              // thrown@23
              throw thrown("Frame does not have a color table!")
            }
            if (gce != null) {
              if (gce.hasTransparentColor) {
                var transparentIndex = gce.transparentIndex * 3;
              }
            }
            transparentIndex = -1;
            var writeCaret = 0;
            while (frame.pixels.length > 0) {
              var i = 0;
              i++;
              // get@351
              var index = frame.pixels.get(i) * 3;
              // get@351
              // set@352
              bytes.set(writeCaret, ct.get(index + 2));
              // get@351
              // set@352
              bytes.set(writeCaret + 1, ct.get(index + 1));
              // get@351
              // set@352
              bytes.set(writeCaret + 2, ct.get(index));
              if (transparentIndex == index) {
                // set@352
                bytes.set(writeCaret + 3, 0);
              }
              // set@352
              bytes.set(writeCaret + 3, 255);
              writeCaret = writeCaret + 4;
            }
            return bytes;
          }
          frameCaret++;
          gce = null;
        case 1:
          var ext = block.0;
          if (ext.constructorIndex == 0) {
            var g = ext.0;
            gce = g;
          }
      }
    }
    return null;
  }
}

