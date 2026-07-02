// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.DebugTools {
  static var defg: lib.DebugGraphics;

  static function drawLine(p1: h3d.VectorImpl, p2: h3d.VectorImpl, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    if (reg5 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg7 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // moveTo@4451
    lib.$DebugTools.defg.moveTo(p1.x, p1.y, p1.z);
    // lineTo@4453
    lib.$DebugTools.defg.lineTo(p2.x, p2.y, p2.z);
    return lib.$DebugTools.defg;
  }

  static function clear(g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    g = g;
    if (g == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
      g = lib.$DebugTools.defg;
    }
    if (null == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    g.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    if (g != null) {
      if (g.parent != null) {
        // removeChild@3915
        g.parent.removeChild(g);
      }
    }
    if (g == lib.$DebugTools.defg) {
      lib.$DebugTools.defg = null;
    }
    g = null;
    if (g == null) {
      if (lib.$DebugTools.defg == null) {
        if (reg8 != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (null == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    return lib.$DebugTools.defg;
  }

  static function __initGraphics(g: lib.DebugGraphics, parent: h3d.scene.Object, opt: other): lib.DebugGraphics {
    if (g == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
      g = lib.$DebugTools.defg;
    }
    if (opt == null) {
      opt = new dynobj@10325();
    }
    if (opt.size == null) {
      opt.size = 2;
    }
    if (opt.color == null) {
      opt.color = 16776960;
    }
    if (opt.size == null) {
    }
    if (opt.color == null) {
    }
    // lineStyle@4447
    g.lineStyle(opt.size, opt.color, null);
    return g;
  }

  static function drawBox(p: h3d.VectorImpl, size: Float, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    if (reg5 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg7 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // drawBox@12653
    lib.$DebugTools.defg.drawBox(p, size);
    return lib.$DebugTools.defg;
  }

  static function drawFlightPath(path: lib.FlightPath, details: other, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object, offset: h3d.VectorImpl): lib.DebugGraphics {
    if (offset == null) {
      offset = new h3d.VectorImpl@664(0, 0, 0);
    }
    if (reg14 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg15 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    g = lib.$DebugTools.defg;
    if (path.changed) {
      // computeData@9429
      path.computeData();
    }
    if (path.samples.length <= 0) {
    }
    if (path.samples.length <= 0) {
    }
    if (path.samples.length <= 0) {
    }
    var p.x = path.samples.array[0].x + offset.x;
    var p.y = path.samples.array[0].y + offset.y;
    var p.z = path.samples.array[0].z + offset.z;
    // moveTo@4451
    g.moveTo(p.x, p.y, p.z);
    if (path.changed) {
      // computeData@9429
      path.computeData();
    }
    while (path.samples.length > 1) {
      var i = 1;
      i++;
      if (path.changed) {
        // computeData@9429
        path.computeData();
      }
      if (path.samples.length <= i) {
      }
      if (path.samples.length <= i) {
      }
      if (path.samples.length <= i) {
      }
      p.x = path.samples.array[i].x + offset.x;
      p.y = path.samples.array[i].y + offset.y;
      p.z = path.samples.array[i].z + offset.z;
      // lineTo@4453
      g.lineTo(p.x, p.y, p.z);
    }
    // lineStyle@4447
    g.lineStyle(2, 64250, null);
    while (path.pts.length > 0) {
      i = 0;
      i++;
      // getPositionAt@9433
      var pos = path.getPositionAt(i);
      // drawSphere@12659
      g.drawSphere(new h3d.VectorImpl@664(pos.x + offset.x, pos.y + offset.y, pos.z + offset.z), 5, null);
    }
    if (details != null) {
      if (details.control) {
        if (reg15 != null) {
        }
        if (null != null) {
        }
        // lineStyle@4447
        g.lineStyle(2, 16711935, null);
        while (path.pts.length > 0) {
          i = 0;
          i++;
          // getPositionAt@9433
          pos = new h3d.VectorImpl@664(path.getPositionAt(i).x + offset.x, path.getPositionAt(i).y + offset.y, path.getPositionAt(i).z + offset.z);
          // getControlAt@9434
          var endPos = new h3d.VectorImpl@664(pos.x + path.getControlAt(i).x, pos.y + path.getControlAt(i).y, pos.z + path.getControlAt(i).z);
          // drawBox@12653
          g.drawBox(pos, 10);
          // drawSphere@12659
          g.drawSphere(endPos, 5, null);
          // moveTo@4451
          g.moveTo(pos.x, pos.y, pos.z);
          // lineTo@4453
          g.lineTo(endPos.x, endPos.y, endPos.z);
        }
      }
      if (details.samples) {
        if (reg15 != null) {
        }
        if (null != null) {
        }
        // lineStyle@4447
        g.lineStyle(2, 255, null);
        if (path.changed) {
          // computeData@9429
          path.computeData();
        }
        while (path.samples.length > 0) {
          i = 0;
          i++;
          if (path.changed) {
            // computeData@9429
            path.computeData();
          }
          if (path.samples.length <= i) {
          }
          if (path.samples.length <= i) {
          }
          if (path.samples.length <= i) {
          }
          // drawBox@12653
          g.drawBox(new h3d.VectorImpl@664(path.samples.array[i].x + offset.x, path.samples.array[i].y + offset.y, path.samples.array[i].z + offset.z), 3);
        }
      }
      if (details.dirScale != null) {
        if (reg15 != null) {
        }
        if (null != null) {
        }
        // lineStyle@4447
        g.lineStyle(2, 44800, null);
        if (path.changed) {
          // computeData@9429
          path.computeData();
        }
        while (path.samples.length > 0) {
          i = 0;
          i++;
          if (path.changed) {
            // computeData@9429
            path.computeData();
          }
          if (path.samples.length <= i) {
          }
          if (path.samples.length <= i) {
          }
          if (path.samples.length <= i) {
          }
          pos = new h3d.VectorImpl@664(path.samples.array[i].x + offset.x, path.samples.array[i].y + offset.y, path.samples.array[i].z + offset.z);
          if (path.changed) {
            // computeData@9429
            path.computeData();
          }
          if (path.samples.length <= i) {
          }
          var dir.x = path.samples.array[i].dirX;
          if (path.samples.length <= i) {
          }
          var dir.y = path.samples.array[i].dirY;
          if (path.samples.length <= i) {
          }
          var dir.z = path.samples.array[i].dirZ;
          // drawVector@12662
          g.drawVector(pos, new h3d.VectorImpl@664(dir.x * details.dirScale, dir.y * details.dirScale, dir.z * details.dirScale), 3);
        }
      }
    }
    return g;
  }

  static function drawVector(pos: h3d.VectorImpl, vec: h3d.VectorImpl, headScale: other, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    headScale = if (headScale == null) {
      3;
    } else {
      headScale;
    };
    if (reg7 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg9 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // drawVector@12662
    lib.$DebugTools.defg.drawVector(pos, vec, headScale);
    return lib.$DebugTools.defg;
  }

  static function drawAxis(size: Float, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    if (reg3 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (null == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(lib.$DebugTools.defg.lineSize, 16711680, null);
    // drawXAxis@12656
    lib.$DebugTools.defg.drawXAxis(size);
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(lib.$DebugTools.defg.lineSize, 65280, null);
    // drawYAxis@12657
    lib.$DebugTools.defg.drawYAxis(size);
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(lib.$DebugTools.defg.lineSize, 255, null);
    // drawZAxis@12658
    lib.$DebugTools.defg.drawZAxis(size);
    return lib.$DebugTools.defg;
  }

  static function drawGrid(pos: h3d.VectorImpl, normal: h3d.VectorImpl, size: Float, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    if (reg6 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg8 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // drawGrid@12660
    lib.$DebugTools.defg.drawGrid(pos, normal, size);
    return lib.$DebugTools.defg;
  }

  static function drawLineVec(p1: h3d.VectorImpl, p2: h3d.VectorImpl, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    // drawLine@37107
    return drawLine(p1, p2, opt, g, parent);
  }

  static function drawSphere(p: h3d.VectorImpl, radius: Float, precision: other, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    precision = if (precision == null) {
      3;
    } else {
      precision;
    };
    if (reg7 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg9 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // drawSphere@12659
    lib.$DebugTools.defg.drawSphere(p, radius, precision);
    return lib.$DebugTools.defg;
  }

  static function drawRay(r: h3d.col.Ray, dist: other, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    dist = if (dist == null) {
      1;
    } else {
      dist;
    };
    if (reg6 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg8 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // moveTo@4451
    lib.$DebugTools.defg.moveTo(r.px, r.py, r.pz);
    // lineTo@4453
    lib.$DebugTools.defg.lineTo(r.px + dist * r.lx, r.py + dist * r.ly, r.pz + dist * r.lz);
    return lib.$DebugTools.defg;
  }

  static function drawBounds(b: h3d.col.Bounds, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    if (reg4 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg6 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // drawBounds@12654
    lib.$DebugTools.defg.drawBounds(b);
    return lib.$DebugTools.defg;
  }

  static function drawCircle(pos: h3d.VectorImpl, normal: h3d.VectorImpl, radius: Float, precision: other, opt: other, g: lib.DebugGraphics, parent: h3d.scene.Object): lib.DebugGraphics {
    precision = if (precision == null) {
      3;
    } else {
      precision;
    };
    if (reg8 == null) {
      if (lib.$DebugTools.defg == null) {
        if (parent != null) {
        }
        lib.$DebugTools.defg = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      }
    }
    if (reg10 == null) {
    }
    if (new dynobj@10325().size == null) {
      new dynobj@10325().size = 2;
    }
    if (new dynobj@10325().color == null) {
      new dynobj@10325().color = 16776960;
    }
    if (new dynobj@10325().size == null) {
    }
    if (new dynobj@10325().color == null) {
    }
    // lineStyle@4447
    lib.$DebugTools.defg.lineStyle(new dynobj@10325().size, new dynobj@10325().color, null);
    // drawCircle@12661
    drawCircle(lib.$DebugTools.defg, pos, normal, radius, precision);
    return lib.$DebugTools.defg;
  }
}

