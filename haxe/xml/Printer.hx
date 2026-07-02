// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml.$Printer extends hl.Class {

  dynamic function __constructor__(_: Bool) {
    this.output = new StringBuf@3665();
    this.pretty = pretty;
  }

  dynamic function print(pretty: other): <none> {
    pretty = if (pretty == null) {
      false;
    } else {
      pretty;
    };
    var printer = new haxe.xml.Printer@24816(pretty);
    // writeNode@31030
    printer.writeNode(xml, "");
    // toString@380
    return printer.output.toString();
  }
}

// <failed to decompile class haxe.xml.Printer>

