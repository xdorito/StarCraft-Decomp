// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.impl.BatchDrawState {
  var totalCount: Int;
  var head: h2d.impl._BatchDrawState.StateEntry;
  var tail: h2d.impl._BatchDrawState.StateEntry;

  static function __constructor__(_: h2d.impl.BatchDrawState) {
    this.tail = new h2d.impl._BatchDrawState.StateEntry@1090(null);
    this.head = new h2d.impl._BatchDrawState.StateEntry@1090(null);
    this.totalCount = 0;
  }

  function setTile(_: h2d.Tile) {
    if (tile != null) {
      // setTexture@8562
      this.setTexture(tile.innerTex);
    }
  }

  function setTexture(_: h3d.mat.Texture) {
    if (texture != null) {
      if (this.tail.texture == null) {
        this.tail.texture = texture;
      } else {
        if (this.tail.texture != texture) {
          var cur = this.tail;
          if (cur.count == 0) {
            // set@8568
          } else {
            if (cur.next == null) {
              this.tail = new h2d.impl._BatchDrawState.StateEntry@1090(texture);
              cur.next = new h2d.impl._BatchDrawState.StateEntry@1090(texture);
            } else {
              // set@8568
              this.tail = cur.next.set(texture);
            }
          }
        }
      }
    }
  }

  function add(_: Int) {
    this.tail.count = this.tail.count + count;
    this.totalCount = this.totalCount + count;
  }

  function clear() {
    var state = this.head;
    while (state != null) {
      state.texture = null;
      state = state.next;
    }
    this.tail = this.head;
    this.tail.count = 0;
    this.totalCount = 0;
  }

  function drawQuads(buffer: h2d.RenderContext, offset: h3d.Buffer, length: other, _: other) {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    length = if (length == null) {
      -1;
    } else {
      length;
    };
    var state = this.head;
    var last = this.tail.next;
    var engine = ctx.engine;
    if (offset == 0) {
    }
    if (length == -1) {
      while (state != last) {
        ctx.texture = state.texture;
        // beforeDraw@3274
        ctx.beforeDraw();
        var stateLen = state.count >> 1;
        // getQuadIndexes@2674
        // renderBuffer@2536
        renderBuffer(engine, buffer, engine.mem.getQuadIndexes(buffer.vertices), 2, offset, stateLen);
        offset = reg15 + reg18;
        state = state.next;
      }
    } else {
      if (length == -1) {
        length = this.totalCount >> 1 - offset;
      }
      var caret = 0;
      while (state != last) {
        stateLen = state.count >> 1;
        if (offset <= caret + stateLen) {
          if (caret <= offset) {
            var stateMin = offset;
          }
          stateMin = caret;
          if (length > stateLen) {
            stateLen = stateLen;
          }
          stateLen = length;
          ctx.texture = state.texture;
          // beforeDraw@3274
          ctx.beforeDraw();
          // getQuadIndexes@2674
          // renderBuffer@2536
          renderBuffer(engine, buffer, engine.mem.getQuadIndexes(buffer.vertices), 2, stateMin, stateLen);
          length = stateLen - reg23;
          if (length == 0) {
            break;
          }
        }
        caret = stateMin + stateLen;
        state = state.next;
      }
    }
  }

  function drawIndexed(buffer: h2d.RenderContext, indices: h3d.Buffer, offset: h3d.Buffer, length: other, _: other) {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    length = if (length == null) {
      -1;
    } else {
      length;
    };
    var state = this.head;
    var last = this.tail.next;
    var engine = ctx.engine;
    if (offset == 0) {
    }
    if (length == -1) {
      while (state != last) {
        ctx.texture = state.texture;
        // beforeDraw@3274
        ctx.beforeDraw();
        var stateLen = state.count / 3;
        // renderIndexed@2537
        renderIndexed(engine, buffer, indices, offset, stateLen);
        offset = reg16 + reg17;
        state = state.next;
      }
    } else {
      if (length == -1) {
        length = this.totalCount / 3;
      }
      var caret = 0;
      while (state != last) {
        stateLen = state.count / 3;
        if (offset <= caret + stateLen) {
          if (caret <= offset) {
            var stateMin = offset;
          }
          stateMin = caret;
          if (length > stateLen) {
            stateLen = stateLen;
          }
          stateLen = length;
          ctx.texture = state.texture;
          // beforeDraw@3274
          ctx.beforeDraw();
          // renderIndexed@2537
          renderIndexed(engine, buffer, indices, stateMin, stateLen);
          length = stateLen - reg22;
          if (length == 0) {
            break;
          }
        }
        caret = stateMin + stateLen;
        state = state.next;
      }
    }
  }

  function get_currentTexture(): h3d.mat.Texture {
    return this.tail.texture;
  }
}

class h2d.impl._BatchDrawState.StateEntry {
  var texture: h3d.mat.Texture;
  var count: Int;
  var next: h2d.impl._BatchDrawState.StateEntry;

  static function __constructor__(texture: h2d.impl._BatchDrawState.StateEntry, _: h3d.mat.Texture) {
    this.texture = texture;
    this.count = 0;
  }

  function set(_: h3d.mat.Texture): h2d.impl._BatchDrawState.StateEntry {
    this.texture = texture;
    this.count = 0;
    return this;
  }
}

class h2d.impl._BatchDrawState.$StateEntry extends hl.Class {

  dynamic function __constructor__(_: h3d.mat.Texture) {
    this.texture = texture;
    this.count = 0;
  }
}

class h2d.impl.$BatchDrawState extends hl.Class {

  dynamic function __constructor__() {
    this.tail = new h2d.impl._BatchDrawState.StateEntry@1090(null);
    this.head = new h2d.impl._BatchDrawState.StateEntry@1090(null);
    this.totalCount = 0;
  }
}

