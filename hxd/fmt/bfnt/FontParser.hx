// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hxd.fmt.bfnt.$FontParser>

// <failed to decompile class hxd.fmt.bfnt.FontParser>

static function <none>(tp: other, _: <none>): h2d.Tile {
  try {
    tp.3.tilePath = reg1;
    // alloc_array@333
    // directory@445
    alloc_array([missing expr], 2)[0] = directory(tp.0);
    alloc_array([missing expr], 2)[1] = reg1;
    // <none>@334
    // join@440
    if (tp.2.length <= 0) {
      // __expand@84
      tp.2.__expand(0);
    }
    tp.2.array[0] = tp.1(join(<none>(alloc_array([missing expr], 2))));
  }
  // __add__@21
  // __add__@21
  new dynobj@10325()["fileName"] = "hxd/fmt/bfnt/FontParser.hx";
  new dynobj@10325()["lineNumber"] = 26;
  new dynobj@10325()["className"] = "hxd.fmt.bfnt.FontParser";
  new dynobj@10325()["methodName"] = "parse";
  trace("Warning: Could not find referenced font texture at "" + reg1 + "", trying to resolve same name as fnt!");
  // __add__@21
  tp.3.tilePath = new haxe.io.Path@10522(tp.0).file + ".png";
  // withExtension@16009
  if (tp.2.length <= 0) {
    // __expand@84
    tp.2.__expand(0);
  }
  tp.2.array[0] = tp.1(withExtension(tp.0, "png"));
  if (tp.2.length <= 0) {
  }
  return tp.2.array[0];
}

