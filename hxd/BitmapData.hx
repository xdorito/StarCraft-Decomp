// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$BitmapInnerDataImpl extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.$BitmapData extends hl.Class {

  dynamic function __constructor__(height: Int, _: Int) {
    if (width == -101) {
    }
    if (height != -102) {
      this.data = new hxd.BitmapInnerDataImpl@383();
      // alloc_bytes@25
      this.data.pixels = alloc_bytes(width * height * 4);
      // bytes_fill@340
      bytes_fill(this.data.pixels, 0, width * height * 4, 0);
      this.data.width = width;
      this.data.height = height;
    }
  }

  dynamic function fromNative(): hxd.BitmapData {
    var b = new hxd.BitmapData@384(-101, -102);
    b.data = data;
    return b;
  }

  dynamic function notImplemented() {
    // thrown@23
    throw thrown("Not implemented")
  }
}

class hxd.BitmapData {
  var data: hxd.BitmapInnerDataImpl;

  static function __constructor__(width: hxd.BitmapData, height: Int, _: Int) {
    if (width == -101) {
    }
    if (height != -102) {
      this.data = new hxd.BitmapInnerDataImpl@383();
      // alloc_bytes@25
      this.data.pixels = alloc_bytes(width * height * 4);
      // bytes_fill@340
      bytes_fill(this.data.pixels, 0, width * height * 4, 0);
      this.data.width = width;
      this.data.height = height;
    }
  }

  static function fromNative(data: hxd.BitmapInnerDataImpl): hxd.BitmapData {
    var b = new hxd.BitmapData@384(-101, -102);
    b.data = data;
    return b;
  }

  static function notImplemented() {
    // thrown@23
    throw thrown("Not implemented")
  }

  function clear(_: Int) {
    // fill@2933
    fill(this, 0, 0, this.data.width, this.data.height, color);
  }

  function fill(y: Int, width: Int, height: Int, color: Int, _: Int) {
    if (0 > x) {
      width = width + x;
      x = 0;
    }
    if (0 > y) {
      height = height + y;
      y = 0;
    }
    if (x + width > this.data.width) {
      width = this.data.width - x;
    }
    if (y + height > this.data.height) {
      height = this.data.height - y;
    }
    while (height > 0) {
      var dy = 0;
      dy++;
      var p = x + y + dy * this.data.width;
      var dx = 0;
      while (width > dx) {
        dx++;
        reg14++;
        this.data.pixels[p << 2] = color;
      }
    }
  }

  function draw(y: Int, src: Int, srcX: hxd.BitmapData, srcY: Int, width: Int, height: Int, blendMode: Int, _: other) {
    // drawScaled@2935
    drawScaled(this, x, y, width, height, src, srcX, srcY, width, height, blendMode, null);
  }

  function drawScaled(y: Int, width: Int, height: Int, src: Int, srcX: hxd.BitmapData, srcY: Int, srcWidth: Int, srcHeight: Int, blendMode: Int, smooth: other, _: other) {
    smooth = if (smooth == null) {
      true;
    } else {
      smooth;
    };
    if (blendMode == null) {
      blendMode = [unknown enum variant];
    }
    if (blendMode != [unknown enum variant]) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("BitmapData.drawScaled blendMode no supported : " + string(blendMode))
    }
    if (0 <= x) {
      if (0 <= y) {
        if (0 <= width) {
          if (0 <= height) {
            if (0 <= srcX) {
              if (0 <= srcY) {
                if (0 <= srcWidth) {
                  if (0 <= srcHeight) {
                    if (x + width <= this.data.width) {
                      if (y + height <= this.data.height) {
                        if (srcX + srcWidth <= src.data.width) {
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    if (srcY + srcHeight > src.data.height) {
      // thrown@23
      throw thrown("Outside bounds")
    }
    if (smooth) {
    }
    // img_scale@28619
    img_scale(this.data.pixels, x + y * this.data.width << 2, this.data.width << 2, width, height, src.data.pixels, srcX + srcY * src.data.width << 2, src.data.width << 2, srcWidth, srcHeight, 0);
  }

  function line(y0: Int, x1: Int, y1: Int, color: Int, _: Int) {
    var dx = x1 - x0;
    var dy = y1 - y0;
    if (dx == 0) {
      if (y0 > y1) {
        var tmp = y0;
        y0 = y1;
        y1 = tmp;
      }
      if (0 > y0) {
        y0 = 0;
      }
      if (y1 > this.data.height - 1) {
        y1 = this.data.height - 1;
      }
      while (y1 + 1 > y0) {
        var y = y0;
        y++;
        // setPixel@2943
        this.setPixel(x0, y, color);
      }
    } else {
      if (dy == 0) {
        if (x0 > x1) {
          tmp = x0;
          x0 = x1;
          x1 = tmp;
        }
        if (0 > x0) {
          x0 = 0;
        }
        if (x1 > this.data.width - 1) {
          x1 = this.data.width - 1;
        }
        while (x1 + 1 > x0) {
          var x = x0;
          x++;
          // setPixel@2943
          this.setPixel(x, reg9, color);
        }
      } else {
        var clip_x1 = if (x1 > reg9) {
          if (this.data.width > reg9) {
          }
          if (0 > x1) {
            return;
          }
          var sx = 1;
          var clip_x0 = 0;
          this.data.width - 1;
        } else {
          if (this.data.width > x1) {
          }
          if (0 > reg9) {
            return;
          }
          sx = -1;
          x1 = -x1;
          x0 = -reg9;
          clip_x0 = 1 - this.data.width;
          0;
        };
        var clip_y1 = if (y1 > reg9) {
          if (this.data.height > reg9) {
          }
          if (0 > y1) {
            return;
          }
          var sy = 1;
          var clip_y0 = 0;
          this.data.height - 1;
        } else {
          if (this.data.height > y1) {
          }
          if (0 > reg9) {
            return;
          }
          sy = -1;
          y1 = -y1;
          y0 = -reg9;
          clip_y0 = 1 - this.data.height;
          0;
        };
        dx = x1 - x0;
        dy = y1 - y0;
        var d2x = dx << 1;
        var d2y = dy << 1;
        x = x0;
        y = y0;
        if (dy <= dx) {
          var delta = d2y - dx;
          var tracing_can_start = false;
          if (clip_y0 > y) {
            var temp = d2x;
            temp = temp * clip_y0 - y - dx;
            var xinc = temp / d2y;
            x = x + xinc;
            if (x > clip_x1) {
              return;
            }
            if (clip_x0 <= x) {
              temp = temp - xinc * d2y;
              delta = delta - temp + dx;
              y = clip_y0;
              x++;
              delta = delta + d2y;
              tracing_can_start = true;
            }
          }
          if (!tracing_can_start) {
            if (clip_x0 > x) {
              temp = d2y;
              temp = temp * clip_x0 - x;
              var yinc = temp / d2x;
              y = y + yinc;
              temp = temp % d2x;
              if (y <= clip_y1) {
              }
              if (y == clip_y1) {
                return;
              }
              x = clip_x0;
              delta = delta + temp;
              y++;
              delta = delta - d2x;
            }
          }
          var xend = x1;
          if (y1 > clip_y1) {
            temp = d2x;
            temp = temp * clip_y1 - y1 + dx;
            xinc = temp / d2y;
            xend = xend + xinc;
            if (temp - xinc * d2y == 0) {
              xend--;
            }
          }
          if (xend > clip_x1) {
            xend = clip_x1 + 1;
          } else {
            xend++;
          }
          if (sx == -1) {
            x = -x;
            xend = -xend;
          }
          if (sy == -1) {
            y = -y;
          }
          d2x = d2x - d2y;
          while (x != xend) {
            // setPixel@2943
            this.setPixel(x, y, color);
            if (0 <= delta) {
              y = y + sy;
              delta = delta - d2x;
            }
            delta = delta + d2y;
            x = x + sx;
          }
        } else {
          delta = d2x - dy;
          tracing_can_start = false;
          if (x > x) {
            temp = d2y;
            temp = temp * x - x - dy;
            yinc = temp / d2x;
            y = y + yinc;
            if (y > clip_y1) {
              return;
            }
            if (y <= y) {
              temp = temp - yinc * d2x;
              delta = delta - temp + dy;
              x = x;
              y++;
              delta = delta + d2x;
              tracing_can_start = true;
            }
          }
          if (!tracing_can_start) {
            if (y > y) {
              temp = d2x;
              temp = temp * y - y;
              xinc = temp / d2y;
              x = x + xinc;
              temp = temp % d2y;
              if (x <= clip_x1) {
              }
              if (x == clip_x1) {
                return;
              }
              y = y;
              delta = delta + temp;
              x++;
              delta = delta - d2y;
            }
          }
          var yend = y1;
          if (xend > clip_x1) {
            temp = d2y;
            temp = temp * clip_x1 - xend + dy;
            yinc = temp / d2x;
            yend = yend + yinc;
            if (temp - yinc * d2x == 0) {
              yend--;
            }
          }
          if (yend > clip_y1) {
            yend = clip_y1 + 1;
          } else {
            yend++;
          }
          if (sx == -1) {
            x = -x;
          }
          if (sy == -1) {
            y = -y;
            yend = -yend;
          }
          d2y = d2y - d2x;
          while (y != yend) {
            // setPixel@2943
            this.setPixel(x, y, color);
            if (0 <= delta) {
              x = x + sx;
              delta = delta - d2y;
            }
            delta = delta + d2x;
            y = y + sy;
          }
        }
      }
    }
  }

  function dispose() {
    this.data = null;
  }

  function clone(): hxd.BitmapData {
    // sub@2939
    return sub(this, 0, 0, this.data.width, this.data.height);
  }

  function sub(y: Int, w: Int, h: Int, _: Int): hxd.BitmapData {
    if (0 <= x) {
      if (0 <= y) {
        if (0 <= w) {
          if (0 <= h) {
            if (x + w <= this.data.width) {
            }
          }
        }
      }
    }
    if (y + h > this.data.height) {
      // thrown@23
      throw thrown("Outside bounds")
    }
    var b = new hxd.BitmapInnerDataImpl@383();
    b.width = w;
    b.height = h;
    // alloc_bytes@25
    b.pixels = alloc_bytes(w * h * 4);
    while (h > 0) {
      var dy = 0;
      dy++;
      // bytes_blit@28
      bytes_blit(b.pixels, dy * w << 2, this.data.pixels, x + y + dy * this.data.width << 2, w << 2);
    }
    // fromNative@2952
    return fromNative(b);
  }

  function lock() {}

  function unlock() {}

  function getPixel(y: Int, _: Int): Int {
    if (0 <= x) {
      if (0 <= y) {
        if (this.data.width > x) {
          if (this.data.height > y) {
            return this.data.pixels[x + y * this.data.width << 2];
          }
        }
      }
    }
    return 0;
  }

  function setPixel(y: Int, c: Int, _: Int) {
    if (0 <= x) {
      if (0 <= y) {
        if (this.data.width > x) {
          if (this.data.height > y) {
            this.data.pixels[x + y * this.data.width << 2] = c;
          }
        }
      }
    }
  }

  function get_width(): Int {
    return this.data.width;
  }

  function get_height(): Int {
    return this.data.height;
  }

  function getPixels(): hxd.Pixels {
    // alloc@350
    var out = alloc(this.data.width * this.data.height * 4);
    while (this.data.width * this.data.height > 0) {
      var i = 0;
      i++;
      // setInt32@363
      out.setInt32(i << 2, this.data.pixels[i << 2]);
    }
    return new hxd.Pixels@378(this.data.width, this.data.height, out, [unknown enum variant], null);
  }

  function setPixels(_: hxd.Pixels) {
    if (pixels.width == this.data.width) {
    }
    if (pixels.height != this.data.height) {
      // thrown@23
      throw thrown("Invalid pixels size")
    }
    // convert@2911
    pixels.convert([unknown enum variant]);
    var src = pixels.bytes;
    while (this.data.width * this.data.height > 0) {
      var i = 0;
      i++;
      // getInt32@361
      this.data.pixels[i << 2] = src.getInt32(i << 2);
    }
  }

  function toNative(): hxd.BitmapInnerDataImpl {
    return this.data;
  }

  function toPNG(): haxe.io.Bytes {
    // getPixels@2946
    var pixels = this.getPixels();
    // toPNG@2918
    var png = pixels.toPNG(null);
    // dispose@2916
    pixels.dispose();
    return png;
  }
}

