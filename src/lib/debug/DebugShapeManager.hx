// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.debug.$DebugShapeManager extends hl.Class {

  dynamic function __constructor__(_: Game) {
    // alloc_array@333
    // <none>@334
    this.shapesToRemove = <none>(alloc_array([missing expr], 0));
    this.cameraRelative = true;
    this.groups = new haxe.ds.IntMap@344();
    this.shapes = new haxe.ds.StringMap@137();
    this.game = game;
    this.g = new lib.DebugGraphics@2350(game.s3d, null);
  }
}

class lib.debug.DebugShapeManager {
  var shapes: haxe.ds.StringMap;
  var groups: haxe.ds.IntMap;
  var g: lib.DebugGraphics;
  var game: Game;
  var cameraRelative: Bool;
  var shapesToRemove: hl.types.ArrayObj;

  static function __constructor__(game: lib.debug.DebugShapeManager, _: Game) {
    // alloc_array@333
    // <none>@334
    this.shapesToRemove = <none>(alloc_array([missing expr], 0));
    this.cameraRelative = true;
    this.groups = new haxe.ds.IntMap@344();
    this.shapes = new haxe.ds.StringMap@137();
    this.game = game;
    this.g = new lib.DebugGraphics@2350(game.s3d, null);
  }

  function savePrefs() {
    // resize@321
    $Main.PREFS.shapeGroups.resize(0);
    if (this.groups == null) {
    } else {
      if (this.groups. == null) {
        this.groups. = this.groups;
      }
    }
    while (reg8.keys().hasNext()) {
      var k = {key: reg8.keys().next(), value: this.groups.get(reg8.keys().next())}.key;
      var v = {key: reg8.keys().next(), value: this.groups.get(reg8.keys().next())}.value;
      if (v) {
        // push@302
      }
    }
    savePrefs();
  }

  function update(_: Float) {
    // clear@4446
    this.g.clear();
    // resize@83
    this.shapesToRemove.resize(0);
    if (this.cameraRelative) {
      // getScene@3918
      var s3d = this.g.getScene();
      var camPos.x = s3d.camera.pos.x - s3d.x;
      var camPos.y = s3d.camera.pos.y - s3d.y;
      var camPos.z = s3d.camera.pos.z - s3d.z;
      if (this.g.x != camPos.x) {
        if (true) {
          this.g.flags = this.g.flags || 1;
        } else {
          this.g.flags = this.g.flags && 1 ^ -1;
        }
        if (true) {
          if (this.g.flags && 131072 != 0) {
            this.g.flags = this.g.flags || 262144;
          }
        }
      }
      this.g.x = camPos.x;
      if (this.g.y != camPos.y) {
        if (true) {
          this.g.flags = this.g.flags || 1;
        } else {
          this.g.flags = this.g.flags && 1 ^ -1;
        }
        if (true) {
          if (this.g.flags && 131072 != 0) {
            this.g.flags = this.g.flags || 262144;
          }
        }
      }
      this.g.y = camPos.y;
      if (this.g.z != camPos.z) {
        if (true) {
          this.g.flags = this.g.flags || 1;
        } else {
          this.g.flags = this.g.flags && 1 ^ -1;
        }
        if (true) {
          if (this.g.flags && 131072 != 0) {
            this.g.flags = this.g.flags || 262144;
          }
        }
      }
      this.g.z = camPos.z;
    }
    if (this.shapes == null) {
    } else {
      if (this.shapes. == null) {
        this.shapes. = this.shapes;
      }
    }
    while (reg20.keys().hasNext()) {
      var k = {key: reg20.keys().next(), value: this.shapes.get(reg20.keys().next())}.key;
      var v = {key: reg20.keys().next(), value: this.shapes.get(reg20.keys().next())}.value;
      if (!v.markedForRemove) {
        // isEnabled@12648
      }
      if (!this.isEnabled(v.options.group)) {
        // push@64
        continue;
      }
      // drawToGraphics@12650
      this.drawToGraphics(v);
      if (v.lifetime != 0) {
        if (v.lifetime > this.game.state.time) {
        }
      }
      v.markedForRemove = true;
    }
    while (this.shapesToRemove.length > 0) {
      if (this.shapesToRemove.length <= 0) {
        k = null;
      }
      k = this.shapesToRemove.array[0];
      0++;
      // remove@535
    }
  }

  function removeShapeId(options: <none>, _: lib.debug.DOptions) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    var prefixedId = "_g" + options.group + "_" + id;
    // remove@535
  }

  function draw(shape: <none>, options: other, _: lib.debug.DOptions) {
    // isEnabled@12648
    if (!this.isEnabled(options.group)) {
      return;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    var prefixedId = "_g" + options.group + "_" + id;
    // get@532
    var shapeData = this.shapes.get(prefixedId);
    var duration = if (options.duration != null) {
      options.duration;
    } else {
      0;
    };
    if (shapeData == null) {
      shapeData = {id: prefixedId, lifetime: duration, markedForRemove: false, options: options, shape: shape};
      // set@533
      this.shapes.set(prefixedId, shapeData);
    }
    shapeData.shape = shape;
    shapeData.options = options;
    shapeData.lifetime = this.game.state.time + duration;
    shapeData.markedForRemove = false;
  }

  function isEnabled(_: Int): Bool {
    if (group != 0) {
      // get@2580
      if (this.groups.get(group) != null) {
      }
      if (this.groups.get(group)) {
      }
      return false;
    }
    return true;
  }

  function setEnabled(enabled: Int, _: Bool) {
    // set@2579
    this.groups.set(group, enabled);
  }

  function drawToGraphics(_: other) {
    var options.color = shapeData.options.color;
    var options.size = shapeData.options.lineSize;
    var offset = new h3d.VectorImpl@664(this.g.x * -1, this.g.y * -1, this.g.z * -1);
    // lineStyle@4447
    this.g.lineStyle(shapeData.options.lineSize, shapeData.options.color, null);
    switch (shapeData.shape.constructorIndex) {
      case 0:
        var center = shapeData.shape.0;
        var radius = shapeData.shape.1;
        // drawCircle@12661
        drawCircle(this.g, new h3d.VectorImpl@664(center.x + offset.x, center.y + offset.y, center.z + offset.z), new h3d.VectorImpl@664(0, 0, 1), radius, 3);
      case 1:
        center = shapeData.shape.0;
        var normal = shapeData.shape.1;
        radius = shapeData.shape.2;
        // drawCircle@12661
        drawCircle(this.g, new h3d.VectorImpl@664(center.x + offset.x, center.y + offset.y, center.z + offset.z), normal, radius, 3);
      case 2:
        var start = shapeData.shape.0;
        var end = shapeData.shape.1;
        // moveTo@4451
        this.g.moveTo(start.x + offset.x, start.y + offset.y, start.z + offset.z);
        // lineTo@4453
        this.g.lineTo(end.x + offset.x, end.y + offset.y, end.z + offset.z);
      case 3:
        start = shapeData.shape.0;
        var dir = shapeData.shape.1;
        var headScale = shapeData.shape.2;
        if (headScale != null) {
        }
        // drawVector@12662
        this.g.drawVector(new h3d.VectorImpl@664(start.x + offset.x, start.y + offset.y, start.z + offset.z), dir, 3);
      case 4:
        center = shapeData.shape.0;
        var size = shapeData.shape.1;
        // drawBox@12653
        this.g.drawBox(new h3d.VectorImpl@664(center.x + offset.x, center.y + offset.y, center.z + offset.z), size);
      case 5:
        var bounds = shapeData.shape.0;
        var b = new h3d.col.Bounds@672();
        b.xMin = bounds.xMin;
        b.xMax = bounds.xMax;
        b.yMin = bounds.yMin;
        b.yMax = bounds.yMax;
        b.zMin = bounds.zMin;
        b.zMax = bounds.zMax;
        b.xMin = b.xMin + offset.x;
        b.xMax = b.xMax + offset.x;
        b.yMin = b.yMin + offset.y;
        b.yMax = b.yMax + offset.y;
        b.zMin = b.zMin + offset.z;
        b.zMax = b.zMax + offset.z;
        // drawBounds@12654
        this.g.drawBounds(b);
      case 6:
        bounds = shapeData.shape.0;
        var m = shapeData.shape.1;
        // clone@4182
        var om = m.clone();
        om._41 = om._41 + offset.x;
        om._42 = om._42 + offset.y;
        om._43 = om._43 + offset.z;
        // drawTransformedBounds@12655
        this.g.drawTransformedBounds(bounds, om);
      case 7:
        center = shapeData.shape.0;
        radius = shapeData.shape.1;
        var precision = shapeData.shape.2;
        if (precision != null) {
        }
        // drawSphere@12659
        this.g.drawSphere(new h3d.VectorImpl@664(center.x + offset.x, center.y + offset.y, center.z + offset.z), radius, 3);
      case 8:
        var path = shapeData.shape.0;
        var details = shapeData.shape.1;
        // drawFlightPath@37117
    }
  }
}

