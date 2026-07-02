// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml._Access.NodeAccess_Impl_ {

  static function resolve(this: Xml, name: <none>): Xml {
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

