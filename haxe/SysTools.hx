// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$SysTools extends hl.Class {
  var winMetaCharacters: hl.types.ArrayBytes_Int;

  dynamic function quoteUnixArg(): <none> {
    if (argument == "") {
      return "''";
    }
    // match@607
    if (!new EReg@256("[^a-zA-Z0-9_@%+=:,./-]", "").match(argument)) {
      return argument;
    }
    // replace@490
    // __add__@21
    // __add__@21
    return "'" + replace(argument, "'", "'"'"'") + "'";
  }

  dynamic function quoteWinArg(escapeMetaCharacters: Bool): <none> {
    // match@607
    if (!new EReg@256("^(/)?[^ 	/\\"]+$", "").match(argument)) {
      var result = new StringBuf@3665();
      // indexOf@5
      if (argument.indexOf(" ", null) == -1) {
        // indexOf@5
        if (argument.indexOf("	", null) == -1) {
          if (argument != "") {
            // indexOf@5
          }
        }
      }
      var needquote = if (argument.indexOf("/", null) <= 0) {
        false;
      } else {
        true;
      };
      if (needquote) {
        // add@377
        result.add(""");
      }
      var bs_buf = new StringBuf@3665();
      while (argument.length > 0) {
        var i = 0;
        i++;
        // charCodeAt@3
        var c = argument.charCodeAt(i);
        if (c == null) {
          if (bs_buf.pos >> 1 > 0) {
            // toString@380
            // add@377
            result.add(bs_buf.toString());
            bs_buf = new StringBuf@3665();
          }
          // addChar@379
          result.addChar(c);
        }
        switch (c) {
          default:
            if (bs_buf.pos >> 1 > 0) {
              // toString@380
              // add@377
              result.add(bs_buf.toString());
              bs_buf = new StringBuf@3665();
            }
            // addChar@379
            result.addChar(c);
          case 34:
            // toString@380
            var bs = bs_buf.toString();
            // add@377
            result.add(bs);
            // add@377
            result.add(bs);
            bs_buf = new StringBuf@3665();
            // add@377
            result.add("\"");
          case 92:
            // add@377
            bs_buf.add("\");
        }
      }
      // toString@380
      // add@377
      result.add(bs_buf.toString());
      if (needquote) {
        // toString@380
        // add@377
        result.add(bs_buf.toString());
        // add@377
        result.add(""");
      }
      // toString@380
      argument = result.toString();
    }
    if (escapeMetaCharacters) {
      result = new StringBuf@3665();
      while (argument.length > 0) {
        i = 0;
        i++;
        // charCodeAt@3
        c = argument.charCodeAt(i);
        // indexOf@314
        if (0 <= haxe.$SysTools.winMetaCharacters.indexOf(c, null)) {
          // addChar@379
          result.addChar(94);
        }
        // addChar@379
        result.addChar(c);
      }
      // toString@380
      return result.toString();
    }
    return argument;
  }
}

class haxe.SysTools {
  static var winMetaCharacters: hl.types.ArrayBytes_Int;

  static function quoteUnixArg(argument: <none>): <none> {
    if (argument == "") {
      return "''";
    }
    // match@607
    if (!new EReg@256("[^a-zA-Z0-9_@%+=:,./-]", "").match(argument)) {
      return argument;
    }
    // replace@490
    // __add__@21
    // __add__@21
    return "'" + replace(argument, "'", "'"'"'") + "'";
  }

  static function quoteWinArg(argument: <none>, escapeMetaCharacters: Bool): <none> {
    // match@607
    if (!new EReg@256("^(/)?[^ 	/\\"]+$", "").match(argument)) {
      var result = new StringBuf@3665();
      // indexOf@5
      if (argument.indexOf(" ", null) == -1) {
        // indexOf@5
        if (argument.indexOf("	", null) == -1) {
          if (argument != "") {
            // indexOf@5
          }
        }
      }
      var needquote = if (argument.indexOf("/", null) <= 0) {
        false;
      } else {
        true;
      };
      if (needquote) {
        // add@377
        result.add(""");
      }
      var bs_buf = new StringBuf@3665();
      while (argument.length > 0) {
        var i = 0;
        i++;
        // charCodeAt@3
        var c = argument.charCodeAt(i);
        if (c == null) {
          if (bs_buf.pos >> 1 > 0) {
            // toString@380
            // add@377
            result.add(bs_buf.toString());
            bs_buf = new StringBuf@3665();
          }
          // addChar@379
          result.addChar(c);
        }
        switch (c) {
          default:
            if (bs_buf.pos >> 1 > 0) {
              // toString@380
              // add@377
              result.add(bs_buf.toString());
              bs_buf = new StringBuf@3665();
            }
            // addChar@379
            result.addChar(c);
          case 34:
            // toString@380
            var bs = bs_buf.toString();
            // add@377
            result.add(bs);
            // add@377
            result.add(bs);
            bs_buf = new StringBuf@3665();
            // add@377
            result.add("\"");
          case 92:
            // add@377
            bs_buf.add("\");
        }
      }
      // toString@380
      // add@377
      result.add(bs_buf.toString());
      if (needquote) {
        // toString@380
        // add@377
        result.add(bs_buf.toString());
        // add@377
        result.add(""");
      }
      // toString@380
      argument = result.toString();
    }
    if (escapeMetaCharacters) {
      result = new StringBuf@3665();
      while (argument.length > 0) {
        i = 0;
        i++;
        // charCodeAt@3
        c = argument.charCodeAt(i);
        // indexOf@314
        if (0 <= haxe.$SysTools.winMetaCharacters.indexOf(c, null)) {
          // addChar@379
          result.addChar(94);
        }
        // addChar@379
        result.addChar(c);
      }
      // toString@380
      return result.toString();
    }
    return argument;
  }
}

