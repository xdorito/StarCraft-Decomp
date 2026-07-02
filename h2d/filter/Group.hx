// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$Group extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    // __constructor__@3853
    __constructor__(this);
    if (filters == null) {
      // alloc_array@333
      // <none>@334
    }
    this.filters = filters;
  }
}

class h2d.filter.Group extends h2d.filter.Filter {
  var filters: hl.types.ArrayObj;

  static function __constructor__(filters: h2d.filter.Group, _: hl.types.ArrayObj) {
    // __constructor__@3853
    __constructor__(this);
    if (filters == null) {
      // alloc_array@333
      // <none>@334
    }
    this.filters = filters;
  }

  function get_enable(): Bool {
    if (!this.enable) {
      return false;
    }
    while (this.filters.length > 0) {
      if (this.filters.length <= 0) {
        var f = null;
      }
      f = this.filters.array[0];
      0++;
      if (this.enable) {
        return true;
      }
    }
    return false;
  }

  function add(_: h2d.filter.Filter) {
    // push@64
  }

  function remove(_: h2d.filter.Filter): Bool {
    // remove@74
    return this.filters.remove(f);
  }

  function bind(_: h2d.Object) {
    while (this.filters.length > 0) {
      if (this.filters.length <= 0) {
        var f = null;
      }
      f = this.filters.array[0];
      0++;
      if (f.autoBounds()) {
        f.resolutionScale(s);
      }
    }
  }

  function unbind(_: h2d.Object) {
    while (this.filters.length > 0) {
      if (this.filters.length <= 0) {
        var f = null;
      }
      f = this.filters.array[0];
      0++;
      if (f.autoBounds()) {
        f.useScreenResolution(s);
      }
    }
  }

  function sync(s: h2d.RenderContext, _: h2d.Object) {
    this.autoBounds = true;
    this.boundsExtend = 0;
    while (this.filters.length > 0) {
      if (this.filters.length <= 0) {
        var f = null;
      }
      f = this.filters.array[0];
      0++;
      if (!f.autoBounds()) {
        continue;
      }
      f.enable(ctx, s);
      this.boundsExtend = this.boundsExtend + f.boundsExtend;
      if (!f.autoBounds) {
        this.autoBounds = false;
      }
    }
  }

  function getBounds(bounds: h2d.Object, scale: h2d.col.Bounds, _: h2d.col.PointImpl) {
    while (this.filters.length > 0) {
      if (this.filters.length <= 0) {
        var f = null;
      }
      f = this.filters.array[0];
      0++;
      if (f.autoBounds()) {
        if (!f.autoBounds) {
          f.<field6>(s, bounds, scale);
        }
      }
    }
  }

  function draw(input: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    var xMin = input.dx;
    var yMin = input.dy;
    var start = input;
    while (this.filters.length > 0) {
      if (this.filters.length <= 0) {
        var f = null;
      }
      f = this.filters.array[0];
      0++;
      if (!f.autoBounds()) {
        continue;
      }
      var prev = start;
      input = f.<field7>(ctx, prev);
      if (input == null) {
        return null;
      }
      if (null != prev) {
        null.dx = null.dx + xMin;
        null.dy = null.dy + yMin;
      }
    }
    if (start != input) {
      input.dx = input.dx - xMin;
      input.dy = input.dy - yMin;
    }
    return input;
  }
}

