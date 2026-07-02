// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml._Access.$NodeAccess_Impl_ extends hl.Class {

  dynamic function resolve(name: <none>): Xml {
    // elementsNamed@2458
    var x = this.elementsNamed(name).next();
    if (x == null) {
      var xname = if (this.nodeType == $Xml.Document) {
        "Document";
      } else {
        if (this.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
        }
        this.nodeName;
      };
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(xname + " is missing element " + name)
    }
    if (x.nodeType != $Xml.Document) {
      if (x.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Invalid nodeType " + toString(x.nodeType))
      }
    }
    return x;
  }
}

class haxe.xml._Access.$AttribAccess_Impl_ extends hl.Class {

  dynamic function resolve(name: <none>): <none> {
    if (this.nodeType == $Xml.Document) {
      // __add__@21
      // thrown@23
      throw thrown("Cannot access document attribute " + name)
    }
    // get@2452
    var v = this.get(name);
    if (v == null) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
      }
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(this.nodeName + " is missing attribute " + name)
    }
    return v;
  }
}

class haxe.xml._Access.$HasAttribAccess_Impl_ extends hl.Class {

  dynamic function resolve(name: <none>): Bool {
    if (this.nodeType == $Xml.Document) {
      // __add__@21
      // thrown@23
      throw thrown("Cannot access document attribute " + name)
    }
    // exists@2454
    return this.exists(name);
  }
}

class haxe.xml._Access.$HasNodeAccess_Impl_ extends hl.Class {

  dynamic function resolve(name: <none>): Bool {
    // elementsNamed@2458
    return this.elementsNamed(name).hasNext();
  }
}

class haxe.xml._Access.$NodeListAccess_Impl_ extends hl.Class {

  dynamic function resolve(name: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    // elementsNamed@2458
    var x = this.elementsNamed(name);
    while (x.hasNext()) {
      x = x.next();
      if (x.nodeType != $Xml.Document) {
        if (x.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Invalid nodeType " + toString(x.nodeType))
        }
      }
      // push@64
    }
    return l;
  }
}

class haxe.xml._Access.$Access_Impl_ extends hl.Class {

  dynamic function get_innerData(): <none> {
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    var it = new haxe.iterators.ArrayIterator@8845(this.children);
    if (!it.hasNext()) {
      if (this.nodeType == $Xml.Document) {
      } else {
        if (this.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
        }
      }
      // __add__@21
      // thrown@23
      throw thrown(this.nodeName + " does not have data")
    }
    var v = it.next();
    if (it.hasNext()) {
      var n = it.next();
      if (v.nodeType == $Xml.PCData) {
      }
      if (n.nodeType == $Xml.CData) {
        if (v.nodeType != $Xml.Document) {
        }
        if (v.nodeType == $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, unexpected " + toString(v.nodeType))
        }
        // trim@15799
        if (trim(v.nodeValue) == "") {
        }
      }
      if (false) {
        if (!it.hasNext()) {
          if (n.nodeType != $Xml.Document) {
          }
          if (n.nodeType == $Xml.Element) {
            // toString@17804
            // __add__@21
            // thrown@23
            throw thrown("Bad node type, unexpected " + toString(n.nodeType))
          }
          return n.nodeValue;
        }
        var n2 = it.next();
        if (n2.nodeType == $Xml.PCData) {
          if (n2.nodeType != $Xml.Document) {
          }
          if (n2.nodeType == $Xml.Element) {
            // toString@17804
            // __add__@21
            // thrown@23
            throw thrown("Bad node type, unexpected " + toString(n2.nodeType))
          }
          // trim@15799
          if (trim(n2.nodeValue) == "") {
          }
        }
        if (false) {
          if (!it.hasNext()) {
            if (n.nodeType != $Xml.Document) {
            }
            if (n.nodeType == $Xml.Element) {
              // toString@17804
              // __add__@21
              // thrown@23
              throw thrown("Bad node type, unexpected " + toString(n.nodeType))
            }
            return n.nodeValue;
          }
        }
      }
      if (this.nodeType == $Xml.Document) {
      } else {
        if (this.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
        }
      }
      // __add__@21
      // thrown@23
      throw thrown(this.nodeName + " does not only have data")
    }
    if (v.nodeType != $Xml.PCData) {
      if (v.nodeType != $Xml.CData) {
        if (this.nodeType == $Xml.Document) {
        } else {
          if (this.nodeType != $Xml.Element) {
            // toString@17804
            // __add__@21
            // thrown@23
            throw thrown("Bad node type, expected Element but found " + toString(this.nodeType))
          }
        }
        // __add__@21
        // thrown@23
        throw thrown(this.nodeName + " does not have data")
      }
    }
    if (v.nodeType != $Xml.Document) {
    }
    if (v.nodeType == $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, unexpected " + toString(v.nodeType))
    }
    return v.nodeValue;
  }

  dynamic function get_innerHTML(): <none> {
    var s = new StringBuf@3665();
    if (this.nodeType != $Xml.Document) {
      if (this.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(this.nodeType))
      }
    }
    var x = new haxe.iterators.ArrayIterator@8845(this.children);
    while (x.hasNext()) {
      x = x.next();
      // print@17806
      // add@377
      s.add(print(x, null));
    }
    // toString@380
    return s.toString();
  }
}

