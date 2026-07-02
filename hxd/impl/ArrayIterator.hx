// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl.$ArrayIterator_hxd_fs_FileEntry extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_h2d_Object extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_hxd_res_Any extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_h3d_scene_Object extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_h2d_col_IPoint extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_h2d_col_IPolygon extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_h2d_col_Point extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_h2d_col_Polygon extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator_h2d_col_Segment extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.$ArrayIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayDyn) {
    this.i = 0;
    this.a = a;
    // get_length@552
    this.l = this.a.get_length();
  }
}

class hxd.impl.$ArrayIterator_hxd_snd_Channel extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }
}

class hxd.impl.ArrayIterator_h2d_col_IPoint {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_h2d_col_IPoint, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): h2d.col.IPoint {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

class hxd.impl.ArrayIterator_h2d_col_IPolygon {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_h2d_col_IPolygon, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): hl.types.ArrayObj {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return null.array[this.i];
  }
}

class hxd.impl.ArrayIterator_h2d_col_Point {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_h2d_col_Point, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): h2d.col.PointImpl {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

class hxd.impl.ArrayIterator_h2d_col_Polygon {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_h2d_col_Polygon, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): hl.types.ArrayObj {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return null.array[this.i];
  }
}

class hxd.impl.ArrayIterator_h2d_col_Segment {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_h2d_col_Segment, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): h2d.col.Segment {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

class hxd.impl.ArrayIterator_hxd_fs_FileEntry {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_hxd_fs_FileEntry, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): hxd.fs.FileEntry {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

class hxd.impl.ArrayIterator_h2d_Object {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_h2d_Object, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): h2d.Object {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

class hxd.impl.ArrayIterator_hxd_res_Any {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_hxd_res_Any, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): hxd.res.Any {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

class hxd.impl.ArrayIterator_h3d_scene_Object {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_h3d_scene_Object, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): h3d.scene.Object {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

class hxd.impl.ArrayIterator {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayDyn;

  static function __constructor__(a: hxd.impl.ArrayIterator, _: hl.types.ArrayDyn) {
    this.i = 0;
    this.a = a;
    // get_length@552
    this.l = this.a.get_length();
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): Dynamic {
    reg3++;
    this.i = reg3;
    return this.a.array(this.i);
  }
}

class hxd.impl.ArrayIterator_hxd_snd_Channel {
  var i: Int;
  var l: Int;
  var a: hl.types.ArrayObj;

  static function __constructor__(a: hxd.impl.ArrayIterator_hxd_snd_Channel, _: hl.types.ArrayObj) {
    this.i = 0;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): hxd.snd.Channel {
    reg3++;
    this.i = reg3;
    if (this.a.length <= this.i) {
    }
    return this.a.array[this.i];
  }
}

