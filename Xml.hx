// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Xml extends hl.Class {
  var Element: Int;
  var PCData: Int;
  var CData: Int;
  var Comment: Int;
  var DocType: Int;
  var ProcessingInstruction: Int;
  var Document: Int;

  dynamic function createDocument(): Xml {
    return new Xml@253($Xml.Document);
  }

  dynamic function __constructor__(_: Int) {
    this.nodeType = nodeType;
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    this.attributeMap = new haxe.ds.StringMap@137();
  }

  dynamic function createPCData(): Xml {
    var xml = new Xml@253($Xml.PCData);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  dynamic function parse(): Xml {
    // parse@17805
    return parse(str, null);
  }

  dynamic function createElement(): Xml {
    var xml = new Xml@253($Xml.Element);
    if (xml.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(xml.nodeType))
    }
    xml.nodeName = name;
    return xml;
  }

  dynamic function createProcessingInstruction(): Xml {
    var xml = new Xml@253($Xml.ProcessingInstruction);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  dynamic function createComment(): Xml {
    var xml = new Xml@253($Xml.Comment);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  dynamic function createCData(): Xml {
    var xml = new Xml@253($Xml.CData);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  dynamic function createDocType(): Xml {
    var xml = new Xml@253($Xml.DocType);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }
}

class Xml {
  var nodeType: Int;
  var nodeName: <none>;
  var nodeValue: <none>;
  var parent: Xml;
  var children: hl.types.ArrayObj;
  var attributeMap: haxe.ds.StringMap;
  static var Element: Int;
  static var PCData: Int;
  static var CData: Int;
  static var Comment: Int;
  static var DocType: Int;
  static var ProcessingInstruction: Int;
  static var Document: Int;

  static function createDocument(): Xml {
    return new Xml@253($Xml.Document);
  }

  static function __constructor__(nodeType: Xml, _: Int) {
    this.nodeType = nodeType;
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    this.attributeMap = new haxe.ds.StringMap@137();
  }

  static function createPCData(data: <none>): Xml {
    var xml = new Xml@253($Xml.PCData);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  static function parse(str: <none>): Xml {
    // parse@17805
    return parse(str, null);
  }

  static function createElement(name: <none>): Xml {
    var xml = new Xml@253($Xml.Element);
    if (xml.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(xml.nodeType))
    }
    xml.nodeName = name;
    return xml;
  }

  static function createProcessingInstruction(data: <none>): Xml {
    var xml = new Xml@253($Xml.ProcessingInstruction);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  static function createComment(data: <none>): Xml {
    var xml = new Xml@253($Xml.Comment);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  static function createCData(data: <none>): Xml {
    var xml = new Xml@253($Xml.CData);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  static function createDocType(data: <none>): Xml {
    var xml = new Xml@253($Xml.DocType);
    if (xml.nodeType != $Xml.Document) {
    }
    if (xml.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(xml.nodeType))
    }
    xml.nodeValue = data;
    return xml;
  }

  function get(_: <none>): <none> {
    if (this.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
    }
    // get@532
    return this.attributeMap.get(att);
  }

  function set(value: <none>, _: <none>) {
    if (this.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
    }
    // set@533
    this.attributeMap.set(att, value);
  }

  function exists(_: <none>): Bool {
    if (this.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
    }
    // exists@534
    return this.attributeMap.exists(att);
  }

  function attributes(): other {
    if (this.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
    }
    // keys@536
    return this.attributeMap.keys();
  }

  function iterator(): other {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    return new haxe.iterators.ArrayIterator@8845(this.children);
  }

  function elements(): other {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      if (child.nodeType == $Xml.Element) {
        // push@64
      }
    }
    return new haxe.iterators.ArrayIterator@8845(ret);
  }

  function elementsNamed(_: <none>): other {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      if (child.nodeType == $Xml.Element) {
        if (child.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element but found " + toString(child.nodeType))
        }
        if (child.nodeName == name) {
        }
      }
      if (false) {
        // push@64
      }
    }
    return new haxe.iterators.ArrayIterator@8845(ret);
  }

  function firstElement(): Xml {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      if (child.nodeType == $Xml.Element) {
        return child;
      }
    }
    return null;
  }

  function addChild(_: Xml) {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    if (x.parent != null) {
      // removeChild@2461
    }
    // push@64
    x.parent = this;
  }

  function removeChild(_: Xml): Bool {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    // remove@74
    if (this.children.remove(x)) {
      x.parent = null;
      return true;
    }
    return false;
  }

  function insertChild(pos: Xml, _: Int) {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    if (x.parent != null) {
      // remove@74
    }
    // insert@72
    this.children.insert(pos, x);
    x.parent = this;
  }

  function toString(): <none> {
    // print@17806
    return print(this, null);
  }

  function __string(): hl.Bytes {
    // toString@2463
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class _Xml.$XmlType_Impl_ extends hl.Class {

  dynamic function toString(): <none> {
    switch (this) {
      case 0:
        return "Element";
        return "PCData";
        return "CData";
        return "Comment";
        return "DocType";
        return "ProcessingInstruction";
        return "Document";
    }
    return null;
  }
}

