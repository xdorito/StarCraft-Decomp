// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class h2d.HtmlText>

class h2d.$HtmlText extends hl.Class {
  var defaultHtmlTags: haxe.ds.StringMap;
  var REG_SPACES: EReg;

  dynamic function __constructor__(parent: h2d.Font, _: h2d.Object) {
    if (this.loadImage == null) {
      // closure : loadImage@8406
      this.loadImage = this.loadImage;
    }
    if (this.loadFont == null) {
      // closure : loadFont@8407
      this.loadFont = this.loadFont;
    }
    if (this.onHyperlink == null) {
      // closure : onHyperlink@8408
      this.onHyperlink = this.onHyperlink;
    }
    if (this.onOverHyperlink == null) {
      // closure : onOverHyperlink@8409
      this.onOverHyperlink = this.onOverHyperlink;
    }
    if (this.onOutHyperlink == null) {
      // closure : onOutHyperlink@8410
      this.onOutHyperlink = this.onOutHyperlink;
    }
    if (this.formatText == null) {
      // closure : formatText@8411
      this.formatText = this.formatText;
    }
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    this.imageVerticalAlign = [unknown enum variant];
    this.lineHeightMode = [unknown enum variant];
    this.imageSpacing = 1;
    this.propagateInteractiveNode = false;
    this.condenseWhite = true;
    // __constructor__@8403
    __constructor__(this, font, parent);
  }

  dynamic function defineDefaultHtmlTag(fontColor: other, fontName: <none>) {
    if (h2d.$HtmlText.defaultHtmlTags == null) {
      h2d.$HtmlText.defaultHtmlTags = new haxe.ds.StringMap@137();
    }
    // set@533
    h2d.$HtmlText.defaultHtmlTags.set(name, {color: fontColor, font: fontName});
  }

  dynamic function defaultLoadImage(): h2d.Tile {
    return null;
  }

  dynamic function defaultLoadFont(): h2d.Font {
    return null;
  }

  dynamic function defaultFormatText(): <none> {
    return text;
  }
}

static function <none>(_: other): Float {
  var fnt = reg0.1.font;
  if (reg0.1.node.nodeType != $Xml.Document) {
  }
  if (reg0.1.node.nodeType == $Xml.Element) {
    // toString@17804
    // __add__@21
    // thrown@23
    throw thrown("Bad node type, unexpected " + toString(reg0.1.node.nodeType))
  }
  var str = reg0.1.node.nodeValue;
  var info = if (reg0.0.length <= reg0.0.length - 1) {
    null;
  } else {
    reg0.0.array[reg0.0.length - 1];
  };
  var w = info.width;
  info.width = reg0.1.width;
  info.height = reg0.1.height;
  info.baseLine = reg0.1.baseLine;
  info.baseLineOffset = reg0.1.baseLineOffset;
  // get@2580
  var char = fnt.glyphs.get(reg0.1.pos << 1);
  if (char == null) {
    // resolveChar@8493
    char = fnt.charset.resolveChar(reg0.1.pos << 1, fnt.glyphs);
    if (char == null) {
      if (reg0.1.pos << 1 != 13) {
      }
      if (reg0.1.pos << 1 == 10) {
      }
      char = fnt.defaultChar;
    }
  }
  if (reg0.2.lineBreak) {
    // isSpace@8495
  }
  if (fnt.charset.isSpace(reg0.1.pos << 1)) {
    // getKerningOffset@8453
    w = w - reg0.1.width + reg0.2.letterSpacing + char.width + char.getKerningOffset(reg0.1.prevChar);
    // substr@8
    // __add__@21
    // substr@8
    // __add__@21
    if (reg0.1.node.nodeType != $Xml.Document) {
    }
    if (reg0.1.node.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(reg0.1.node.nodeType))
    }
    reg0.1.node.nodeValue = str.substr(0, reg0.1.pos) + "
" + str.substr(reg0.1.pos + 1, null);
  } else {
    // getKerningOffset@8453
    w = w - reg0.1.width + reg0.2.letterSpacing + char.getKerningOffset(reg0.1.prevChar);
    // substr@8
    // __add__@21
    // substr@8
    // __add__@21
    if (reg0.1.node.nodeType != $Xml.Document) {
    }
    if (reg0.1.node.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(reg0.1.node.nodeType))
    }
    reg0.1.node.nodeValue = str.substr(0, reg0.1.pos + 1) + "
" + str.substr(reg0.1.pos + 1, null);
  }
  reg0.1.node = null;
  return w;
}

static function <none>(e: hl.types.ArrayObj, _: Xml) {
  if (reg1.nodeType == $Xml.Element) {
    if (reg1.nodeType != $Xml.Document) {
      if (reg1.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(reg1.nodeType))
      }
    }
    var x = new haxe.iterators.ArrayIterator@8845(reg1.children);
    while (x.hasNext()) {
      x = x.next();
      if (e.length <= 0) {
      }
      e.array[0](x);
    }
  } else {
    if (reg1.nodeType != $Xml.Document) {
    }
    if (reg1.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(reg1.nodeType))
    }
    var text = reg1.nodeValue;
    var startI = 0;
    // indexOf@15958
    var index = indexOf(reg1.parent, reg1);
    while (text.length > 0) {
      var i = 0;
      i++;
      if (i << 1 == 10) {
        // substring@9
        var pre = text.substring(startI, i);
        if (pre != "") {
          // createPCData@2467
          reg22++;
          // insertChild@2462
          reg1.parent.insertChild(createPCData(pre), index);
        }
        // createElement@2466
        reg22++;
        // insertChild@2462
        reg1.parent.insertChild(createElement("br"), reg22);
        startI = i + 1;
      }
    }
    if (text.length > startI) {
      // substr@8
      if (reg1.nodeType != $Xml.Document) {
      }
      if (reg1.nodeType == $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, unexpected " + toString(reg1.nodeType))
      }
      reg1.nodeValue = text.substr(startI, null);
    } else {
      // removeChild@2461
    }
  }
}

static function <none>(e: other, _: Xml) {
  if (e.0.length <= 0) {
  }
  // removeChild@2461
  if (reg1.nodeType == $Xml.Element) {
    // alloc_array@333
    // <none>@334
    if (reg1.nodeType != $Xml.Document) {
      if (reg1.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(reg1.nodeType))
      }
    }
    var x = new haxe.iterators.ArrayIterator@8845(reg1.children);
    while (x.hasNext()) {
      x = x.next();
      // push@64
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        x = null;
      }
      x = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      if (e.1.length <= 0) {
      }
      e.1.array[0](x);
    }
  } else {
    if (reg1.nodeType != $Xml.Document) {
    }
    if (reg1.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(reg1.nodeType))
    }
    // htmlToText@8422
    var text = e.2.htmlToText(reg1.nodeValue);
    var len = text.length;
    if (e.0.length <= 0) {
    }
    if (e.0.length <= 0) {
    }
    // substr@8
    text = text.substr(0, e.0.bytes[0 << 3]);
    if (reg1.nodeType != $Xml.Document) {
    }
    if (reg1.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(reg1.nodeType))
    }
    reg1.nodeValue = "Bad node type, unexpected " + toString(reg1.nodeType);
    if (e.0.length <= 0) {
      // __expand@196
      e.0.__expand(0);
    }
    e.0.bytes[0 << 3] = e.0.bytes[0 << 3] - len;
  }
}

static function <none>(event: other, _: hxd.Event) {
  event.0.onHyperlink(event.1);
}

static function <none>(event: other, _: hxd.Event) {
  event.0.onOverHyperlink(event.1);
}

static function <none>(event: other, _: hxd.Event) {
  event.0.onOutHyperlink(event.1);
}

static function <none>(_: other) {
  if (reg0.1.aHrefs != null) {
  }
  if (reg0.1.aHrefs.length == 0) {
    return;
  }
  if (reg0.0.length <= reg0.1.sizePos) {
  }
  var href = if (reg0.1.aHrefs.length <= reg0.1.aHrefs.length - 1) {
    null;
  } else {
    reg0.1.aHrefs.array[reg0.1.aHrefs.length - 1];
  };
  // closure capture
  <construct0>().0 = reg0.1;
  // closure capture
  <construct0>().1 = href;
  // closure : <none>@20278
  // closure capture
  <construct0>().0 = reg0.1;
  // closure capture
  <construct0>().1 = href;
  // closure : <none>@20279
  // closure capture
  <construct0>().0 = reg0.1;
  // closure capture
  <construct0>().1 = href;
  // closure : <none>@20280
}

