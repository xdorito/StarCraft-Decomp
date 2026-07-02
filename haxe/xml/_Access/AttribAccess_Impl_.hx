// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml._Access.AttribAccess_Impl_ {

  static function resolve(this: Xml, name: <none>): <none> {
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

