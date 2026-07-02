// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $EReg extends hl.Class {

  dynamic function __constructor__(opt: <none>, _: <none>) {
    // split@7
    var a = opt.split("g");
    if (a.length > 1) {
    }
    this.global = false;
    if (this.global) {
      // join@61
      opt = a.join("");
    }
    // regexp_new_options@2505
    this.r = regexp_new_options(r.bytes, opt.bytes);
  }
}

class EReg {
  var r: other;
  var last: <none>;
  var global: Bool;

  static function __constructor__(r: EReg, opt: <none>, _: <none>) {
    // split@7
    var a = opt.split("g");
    if (a.length > 1) {
    }
    this.global = false;
    if (this.global) {
      // join@61
      opt = a.join("");
    }
    // regexp_new_options@2505
    this.r = regexp_new_options(r.bytes, opt.bytes);
  }

  function match(_: <none>): Bool {
    // regexp_match@2506
    var p = regexp_match(this.r, s.bytes, 0, s.length);
    if (p) {
      this.last = s;
    } else {
      this.last = null;
    }
    return p;
  }

  function matched(_: Int): <none> {
    var len = 0;
    // regexp_matched_pos@2507
    var m = regexp_matched_pos(this.r, n, len);
    if (0 > m) {
      return null;
    }
    // substr@8
    return this.last.substr(m, len);
  }

  function matchedLeft(): <none> {
    // regexp_matched_pos@2507
    var p = regexp_matched_pos(this.r, 0, null);
    // substr@8
    return this.last.substr(0, p);
  }

  function matchedRight(): <none> {
    var len = 0;
    // regexp_matched_pos@2507
    var p = regexp_matched_pos(this.r, 0, len);
    // substr@8
    return this.last.substr(p + len, null);
  }

  function matchedPos(): other {
    var len = 0;
    // regexp_matched_pos@2507
    var p = regexp_matched_pos(this.r, 0, len);
    if (0 > p) {
      return null;
    }
    return {len: len, pos: p};
  }

  function matchSub(pos: <none>, len: Int, _: other): Bool {
    len = if (len == null) {
      -1;
    } else {
      len;
    };
    if (0 > len) {
    }
    // regexp_match@2506
    var p = regexp_match(this.r, s.bytes, pos, len);
    if (p) {
      this.last = s;
    } else {
      this.last = null;
    }
    return p;
  }

  function split(_: <none>): hl.types.ArrayObj {
    var pos = 0;
    var len = s.length;
    var a = new hl.types.ArrayObj@45();
    var first = true;
    while (regexp_match(this.r, s.bytes, pos, len)) {
      // regexp_match@2506
      var plen = 0;
      // regexp_matched_pos@2507
      var p = regexp_matched_pos(this.r, 0, plen);
      if (plen == 0) {
        if (!first) {
          if (p == s.length) {
            break;
          }
          p++;
        }
      }
      // substr@8
      // push@64
      var tot = p + plen - pos;
      pos = pos + tot;
      len = len - tot;
      first = false;
      if (!this.global) {
        break;
      }
    }
    // substr@8
    // push@64
    return a;
  }

  function replace(by: <none>, _: <none>): <none> {
    var b = new StringBuf@3665();
    var pos = 0;
    var len = s.length;
    // split@7
    var a = by.split("$");
    var first = true;
    while (regexp_match(this.r, s.bytes, pos, len)) {
      // regexp_match@2506
      var plen = 0;
      // regexp_matched_pos@2507
      var p = regexp_matched_pos(this.r, 0, plen);
      if (plen == 0) {
        if (!first) {
          if (p == s.length) {
            break;
          }
          p++;
        }
      }
      // addSub@378
      b.addSub(s, pos, p - pos);
      if (a.length > 0) {
        if (a.length <= 0) {
        }
        // add@377
        b.add(a.array[0]);
      }
      var i = 1;
      while (a.length > i) {
        if (a.length <= i) {
          var k = null;
        }
        k = a.array[i];
        if (49 <= 0) {
          if (0 <= 57) {
            plen = 0;
            try {
              // regexp_matched_pos@2507
              p = regexp_matched_pos(this.r, 0 - 48, plen);
            }
            // caught@2493
            // isOfType@387
            if (isOfType(caught(a.array[i]).__exceptionMessage(), $String)) {
              p = -1;
            }
            throw a.array[i]
            if (0 > p) {
              // add@377
              b.add("$");
              // add@377
              b.add(k);
            }
            if (0 <= p) {
              // addSub@378
              b.addSub(s, p, plen);
            }
            // addSub@378
            b.addSub(k, 1, k.length - 1);
          }
        }
        if (0 == 0) {
          // add@377
          b.add("$");
          i++;
          if (a.length <= i) {
            var k2 = null;
          }
          k2 = a.array[i];
          if (k2 != null) {
            if (k2.length > 0) {
              // add@377
              b.add(k2);
            }
          }
        }
        // __add__@21
        // add@377
        b.add("$" + k);
        i++;
      }
      var tot = p + plen - pos;
      pos = pos + tot;
      len = len - tot;
      first = false;
      if (!this.global) {
        break;
      }
    }
    // addSub@378
    b.addSub(s, pos, len);
    // toString@380
    return b.toString();
  }

  function map(f: <none>, _: Function): <none> {
    var offset = 0;
    var buf = new StringBuf@3665();
    while (this.global) {
      if (s.length <= offset) {
        break;
      }
      // matchSub@612
      if (!this.matchSub(s, offset, null)) {
        // substr@8
        // add@377
        buf.add(s.substr(offset, null));
        break;
      }
      var plen = 0;
      // regexp_matched_pos@2507
      var p = regexp_matched_pos(this.r, 0, plen);
      // substr@8
      // add@377
      buf.add(s.substr(offset, p - offset));
      // add@377
      buf.add(f(this));
      if (plen == 0) {
        // substr@8
        // add@377
        buf.add(s.substr(p, 1));
        offset = p + 1;
      }
      offset = p + plen;
    }
    if (!this.global) {
      if (offset > 0) {
        if (s.length > offset) {
          // substr@8
          // add@377
          buf.add(s.substr(offset, null));
        }
      }
    }
    // toString@380
    return buf.toString();
  }
}

