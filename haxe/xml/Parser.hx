// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml.$XmlParserException extends hl.Class {

  dynamic function __constructor__(xml: <none>, position: <none>, _: Int) {
    this.xml = xml;
    this.message = message;
    this.position = position;
    this.lineNumber = 1;
    this.positionAtLine = 0;
    while (position > 0) {
      var i = 0;
      i++;
      if (i << 1 == 10) {
        this.lineNumber++;
        this.lineNumber = this.lineNumber;
        this.positionAtLine = 0;
      }
      if (i << 1 != 13) {
        this.positionAtLine++;
        this.positionAtLine = this.positionAtLine;
      }
    }
  }
}

class haxe.xml.$Parser extends hl.Class {
  var escapes: haxe.ds.StringMap;

  dynamic function parse(strict: other): Xml {
    strict = if (strict == null) {
      false;
    } else {
      strict;
    };
    var doc = createDocument();
    // doParse@31029
    return doc;
  }

  dynamic function doParse(strict: Bool, p: other, parent: Xml): Int {
    p = if (p == null) {
      0;
    } else {
      p;
    };
    var xml = null;
    var state = 1;
    var next = 1;
    var aname = null;
    var start = 0;
    var nsubs = 0;
    var nbrackets = 0;
    var buf = new StringBuf@3665();
    var escapeNext = 1;
    var attrValQuote = -1;
    while (str.length > p) {
      switch (state) {
        case 0:
          switch (p << 1) {
            default:
              state = next;
              continue;
          }
        case 1:
          if (p << 1 == 60) {
            state = 0;
            next = 2;
            break;
          }
          start = p;
          state = 13;
          continue;
        case 2:
          switch (p << 1) {
            default:
              state = 3;
              start = start;
              continue;
              if (start + 1 << 1 == 91) {
                p = start + 2;
                // substr@8
                // toUpperCase@0
                if (str.substr(p, 6).toUpperCase() != "CDATA[") {
                  // thrown@23
                  throw thrown(new haxe.xml.XmlParserException@24813("Expected <![CDATA[", str, p))
                }
                p = p + 5;
                state = 17;
                start = p + 1;
              }
              if (p + 1 << 1 != 68) {
                if (p + 1 << 1 == 100) {
                }
              }
              if (true) {
                // substr@8
                // toUpperCase@0
                if (str.substr(p + 2, 6).toUpperCase() != "OCTYPE") {
                  // thrown@23
                  throw thrown(new haxe.xml.XmlParserException@24813("Expected <!DOCTYPE", str, p))
                }
                p = p + 8;
                state = 16;
                start = p + 1;
              }
              if (p + 1 << 1 == 45) {
                if (p + 2 << 1 != 45) {
                }
              }
              if (true) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Expected <!--", str, p))
              }
              p = p + 2;
              state = 15;
              start = p + 1;
            case 47:
              if (parent == null) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Expected node name", str, p))
              }
              start = p + 1;
              state = 0;
              next = 10;
            case 63:
              state = 14;
              start = p;
          }
        case 3:
          if (97 <= p << 1) {
          }
          if (p << 1 > 122) {
            if (65 <= p << 1) {
            }
            if (p << 1 > 90) {
              if (48 <= p << 1) {
              }
              if (p << 1 > 57) {
                if (p << 1 != 58) {
                  if (p << 1 != 46) {
                    if (p << 1 != 95) {
                      if (p << 1 != 45) {
                        if (start == start) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected node name", str, start))
                        }
                        // substr@8
                        // createElement@2466
                        xml = createElement(str.substr(start, start - start));
                        // addChild@2460
                        parent.addChild(xml);
                        nsubs++;
                        state = 0;
                        next = 4;
                        continue;
                      }
                    }
                  }
                }
              }
            }
          }
        case 4:
          switch (p << 1) {
            default:
              state = 5;
              start = start;
              continue;
              state = 11;
            case 62:
              state = 9;
          }
        case 5:
          if (97 <= p << 1) {
          }
          if (p << 1 > 122) {
            if (65 <= p << 1) {
            }
            if (p << 1 > 90) {
              if (48 <= p << 1) {
              }
              if (p << 1 > 57) {
                if (p << 1 != 58) {
                  if (p << 1 != 46) {
                    if (p << 1 != 95) {
                      if (p << 1 != 45) {
                        if (start == start) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected attribute name", str, start))
                        }
                        // substr@8
                        var tmp = str.substr(start, start - start);
                        aname = tmp;
                        // exists@2454
                        if (xml.exists(aname)) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Duplicate attribute [", str, start))
                        }
                        state = 0;
                        next = 6;
                        continue;
                      }
                    }
                  }
                }
              }
            }
          }
        case 6:
          if (p << 1 == 61) {
            state = 0;
            next = 7;
          }
          // thrown@23
          throw thrown(new haxe.xml.XmlParserException@24813("Expected =", str, start))
        case 7:
          switch (p << 1) {
            default:
              // thrown@23
              throw thrown(new haxe.xml.XmlParserException@24813("Expected "", str, start))
              buf = new StringBuf@3665();
              state = 8;
              start = start + 1;
              attrValQuote = p << 1;
          }
        case 8:
          switch (attrValQuote) {
            default:
              if (attrValQuote == attrValQuote) {
                // addSub@378
                buf.addSub(str, start, start - start);
                // toString@380
                var val = buf.toString();
                buf = new StringBuf@3665();
                // set@2453
                xml.set(aname, val);
                state = 0;
                next = 4;
              }
            case 38:
              // addSub@378
              buf.addSub(str, start, start - start);
              state = 18;
              escapeNext = 8;
              start = start + 1;
            case 60:
              if (strict) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Invalid unescaped ", str, start))
              }
              if (attrValQuote == attrValQuote) {
                // addSub@378
                buf.addSub(str, start, start - start);
                // toString@380
                val = buf.toString();
                buf = new StringBuf@3665();
                // set@2453
                xml.set(aname, val);
                state = 0;
                next = 4;
              }
          }
        case 9:
          // doParse@31029
          p = doParse(str, strict, start, xml);
          start = p;
          state = 1;
        case 10:
          if (97 <= attrValQuote) {
          }
          if (attrValQuote > 122) {
            if (65 <= attrValQuote) {
            }
            if (attrValQuote > 90) {
              if (48 <= attrValQuote) {
              }
              if (attrValQuote > 57) {
                if (attrValQuote != 58) {
                  if (attrValQuote != 46) {
                    if (attrValQuote != 95) {
                      if (attrValQuote != 45) {
                        if (start == p) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected node name", str, p))
                        }
                        // substr@8
                        var v = str.substr(start, p - start);
                        if (parent != null) {
                        }
                        if (parent.nodeType != 0) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Unexpected </", str, p))
                        }
                        if (parent.nodeType != $Xml.Element) {
                          // toString@17804
                          // __add__@21
                          // thrown@23
                          throw thrown("Bad node type, expected Element but found " + toString(parent.nodeType))
                        }
                        if (v != parent.nodeName) {
                          if (parent.nodeType != $Xml.Element) {
                            // toString@17804
                            // __add__@21
                            // thrown@23
                            throw thrown("Bad node type, expected Element but found " + toString(parent.nodeType))
                          }
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected </", str, p))
                        }
                        state = 0;
                        next = 12;
                        continue;
                      }
                    }
                  }
                }
              }
            }
          }
        case 11:
          if (attrValQuote == 62) {
            state = 1;
          }
          // thrown@23
          throw thrown(new haxe.xml.XmlParserException@24813("Expected >", str, p))
        case 12:
          if (attrValQuote == 62) {
            if (nsubs == 0) {
              // createPCData@2467
              // addChild@2460
              parent.addChild(createPCData(""));
            }
            return p;
          }
          // thrown@23
          throw thrown(new haxe.xml.XmlParserException@24813("Expected >", str, p))
          if (attrValQuote == 60) {
            // addSub@378
            buf.addSub(str, start, p - start);
            // toString@380
            // createPCData@2467
            var child = createPCData(buf.toString());
            buf = new StringBuf@3665();
            // addChild@2460
            parent.addChild(child);
            nsubs++;
            state = 0;
            next = 2;
          }
          if (attrValQuote == 38) {
            // addSub@378
            buf.addSub(str, start, p - start);
            state = 18;
            escapeNext = 13;
            start = p + 1;
          }
        case 14:
          if (attrValQuote == 63) {
            if (p + 1 << 1 == 62) {
            }
          }
          if (false) {
            p++;
            // substr@8
            str = str.substr(start + 1, p - start - 2);
            // createProcessingInstruction@2471
            // addChild@2460
            parent.addChild(createProcessingInstruction(str));
            nsubs++;
            state = 1;
          }
        case 15:
          if (attrValQuote == 45) {
            if (p + 1 << 1 == 45) {
            }
          }
          if (false) {
            if (p + 2 << 1 == 62) {
            }
          }
          if (false) {
            // substr@8
            // createComment@2469
            // addChild@2460
            parent.addChild(createComment(str.substr(start, p - start)));
            nsubs++;
            p = p + 2;
            state = 1;
          }
        case 16:
          if (attrValQuote == 91) {
            nbrackets++;
          }
          if (attrValQuote == 93) {
            nbrackets--;
          }
          if (attrValQuote == 62) {
            if (nbrackets == 0) {
              // substr@8
              // createDocType@2470
              // addChild@2460
              parent.addChild(createDocType(str.substr(start, p - start)));
              nsubs++;
              state = 1;
            }
          }
        case 17:
          if (attrValQuote == 93) {
            if (p + 1 << 1 == 93) {
            }
          }
          if (false) {
            if (p + 2 << 1 == 62) {
            }
          }
          if (false) {
            // substr@8
            // createCData@2468
            child = createCData(str.substr(start, p - start));
            // addChild@2460
            parent.addChild(child);
            nsubs++;
            p = p + 2;
            state = 1;
          }
        case 18:
          if (attrValQuote == 59) {
            // substr@8
            // toLowerCase@1
            var s = str.substr(start, p - start).toLowerCase();
            if (0 == 35) {
              if (2 == 120) {
                // substr@8
                // __add__@21
                // parseInt@389
                var c = parseInt("0" + s.substr(1, s.length - 1));
              }
              // substr@8
              // parseInt@389
              c = parseInt(s.substr(1, s.length - 1));
              // addChar@379
              buf.addChar(c);
            }
            // exists@534
            if (!haxe.xml.$Parser.escapes.exists(s)) {
              if (strict) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Undefined entity: ", str, p))
              }
              // __add__@21
              // __add__@21
              // add@377
              buf.add("&" + s + ";");
            }
            // get@532
            // add@377
            buf.add(haxe.xml.$Parser.escapes.get(s));
            start = p + 1;
            state = escapeNext;
          }
          if (97 <= attrValQuote) {
          }
          if (attrValQuote > 122) {
            if (65 <= attrValQuote) {
            }
            if (attrValQuote > 90) {
              if (48 <= attrValQuote) {
              }
              if (attrValQuote > 57) {
                if (attrValQuote != 58) {
                  if (attrValQuote != 46) {
                    if (attrValQuote != 95) {
                      if (attrValQuote != 45) {
                        if (attrValQuote != 35) {
                          if (strict) {
                            // thrown@23
                            throw thrown(new haxe.xml.XmlParserException@24813("Invalid character in entity: ", str, p))
                          }
                          // addChar@379
                          buf.addChar(38);
                          // addSub@378
                          buf.addSub(str, start, p - start);
                          p--;
                          start = p + 1;
                          state = state;
                        }
                      }
                    }
                  }
                }
              }
            }
          }
      }
      p++;
    }
    if (state == 1) {
      start = p;
      state = 13;
    }
    if (state == 13) {
      if (parent.nodeType == 0) {
        if (parent.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element but found " + toString(parent.nodeType))
        }
        // thrown@23
        throw thrown(new haxe.xml.XmlParserException@24813("Unclosed node <", str, start))
      }
      if (start != start) {
        // addSub@378
        buf.addSub(str, start, start - start);
      }
      // toString@380
      str = buf.toString();
      if (str.length <= 0) {
      }
      if (nsubs == 0) {
        // toString@380
        // createPCData@2467
        // addChild@2460
        parent.addChild(createPCData(buf.toString()));
        nsubs++;
      }
      return start;
    }
    if (!strict) {
      if (state == 18) {
        if (state == 13) {
          // addChar@379
          buf.addChar(38);
          // addSub@378
          buf.addSub(str, start, start - start);
          // toString@380
          // createPCData@2467
          // addChild@2460
          parent.addChild(createPCData(buf.toString()));
          nsubs++;
          return start;
        }
      }
    }
    // thrown@23
    throw thrown(new haxe.xml.XmlParserException@24813("Unexpected end", str, start))
  }
}

class haxe.xml.XmlParserException {
  var message: <none>;
  var lineNumber: Int;
  var positionAtLine: Int;
  var position: Int;
  var xml: <none>;

  static function __constructor__(message: haxe.xml.XmlParserException, xml: <none>, position: <none>, _: Int) {
    this.xml = xml;
    this.message = message;
    this.position = position;
    this.lineNumber = 1;
    this.positionAtLine = 0;
    while (position > 0) {
      var i = 0;
      i++;
      if (i << 1 == 10) {
        this.lineNumber++;
        this.lineNumber = this.lineNumber;
        this.positionAtLine = 0;
      }
      if (i << 1 != 13) {
        this.positionAtLine++;
        this.positionAtLine = this.positionAtLine;
      }
    }
  }

  function toString(): <none> {
    // getClass@15771
    // getClassName@15770
    // __add__@21
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    return getClassName(getClass(this)) + ": " + this.message + " at line " + this.lineNumber + " char " + this.positionAtLine;
  }

  function __string(): hl.Bytes {
    // toString@31027
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class haxe.xml.Parser {
  static var escapes: haxe.ds.StringMap;

  static function parse(str: <none>, strict: other): Xml {
    strict = if (strict == null) {
      false;
    } else {
      strict;
    };
    var doc = createDocument();
    // doParse@31029
    return doc;
  }

  static function doParse(str: <none>, strict: Bool, p: other, parent: Xml): Int {
    p = if (p == null) {
      0;
    } else {
      p;
    };
    var xml = null;
    var state = 1;
    var next = 1;
    var aname = null;
    var start = 0;
    var nsubs = 0;
    var nbrackets = 0;
    var buf = new StringBuf@3665();
    var escapeNext = 1;
    var attrValQuote = -1;
    while (str.length > p) {
      switch (state) {
        case 0:
          switch (p << 1) {
            default:
              state = next;
              continue;
          }
        case 1:
          if (p << 1 == 60) {
            state = 0;
            next = 2;
            break;
          }
          start = p;
          state = 13;
          continue;
        case 2:
          switch (p << 1) {
            default:
              state = 3;
              start = start;
              continue;
              if (start + 1 << 1 == 91) {
                p = start + 2;
                // substr@8
                // toUpperCase@0
                if (str.substr(p, 6).toUpperCase() != "CDATA[") {
                  // thrown@23
                  throw thrown(new haxe.xml.XmlParserException@24813("Expected <![CDATA[", str, p))
                }
                p = p + 5;
                state = 17;
                start = p + 1;
              }
              if (p + 1 << 1 != 68) {
                if (p + 1 << 1 == 100) {
                }
              }
              if (true) {
                // substr@8
                // toUpperCase@0
                if (str.substr(p + 2, 6).toUpperCase() != "OCTYPE") {
                  // thrown@23
                  throw thrown(new haxe.xml.XmlParserException@24813("Expected <!DOCTYPE", str, p))
                }
                p = p + 8;
                state = 16;
                start = p + 1;
              }
              if (p + 1 << 1 == 45) {
                if (p + 2 << 1 != 45) {
                }
              }
              if (true) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Expected <!--", str, p))
              }
              p = p + 2;
              state = 15;
              start = p + 1;
            case 47:
              if (parent == null) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Expected node name", str, p))
              }
              start = p + 1;
              state = 0;
              next = 10;
            case 63:
              state = 14;
              start = p;
          }
        case 3:
          if (97 <= p << 1) {
          }
          if (p << 1 > 122) {
            if (65 <= p << 1) {
            }
            if (p << 1 > 90) {
              if (48 <= p << 1) {
              }
              if (p << 1 > 57) {
                if (p << 1 != 58) {
                  if (p << 1 != 46) {
                    if (p << 1 != 95) {
                      if (p << 1 != 45) {
                        if (start == start) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected node name", str, start))
                        }
                        // substr@8
                        // createElement@2466
                        xml = createElement(str.substr(start, start - start));
                        // addChild@2460
                        parent.addChild(xml);
                        nsubs++;
                        state = 0;
                        next = 4;
                        continue;
                      }
                    }
                  }
                }
              }
            }
          }
        case 4:
          switch (p << 1) {
            default:
              state = 5;
              start = start;
              continue;
              state = 11;
            case 62:
              state = 9;
          }
        case 5:
          if (97 <= p << 1) {
          }
          if (p << 1 > 122) {
            if (65 <= p << 1) {
            }
            if (p << 1 > 90) {
              if (48 <= p << 1) {
              }
              if (p << 1 > 57) {
                if (p << 1 != 58) {
                  if (p << 1 != 46) {
                    if (p << 1 != 95) {
                      if (p << 1 != 45) {
                        if (start == start) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected attribute name", str, start))
                        }
                        // substr@8
                        var tmp = str.substr(start, start - start);
                        aname = tmp;
                        // exists@2454
                        if (xml.exists(aname)) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Duplicate attribute [", str, start))
                        }
                        state = 0;
                        next = 6;
                        continue;
                      }
                    }
                  }
                }
              }
            }
          }
        case 6:
          if (p << 1 == 61) {
            state = 0;
            next = 7;
          }
          // thrown@23
          throw thrown(new haxe.xml.XmlParserException@24813("Expected =", str, start))
        case 7:
          switch (p << 1) {
            default:
              // thrown@23
              throw thrown(new haxe.xml.XmlParserException@24813("Expected "", str, start))
              buf = new StringBuf@3665();
              state = 8;
              start = start + 1;
              attrValQuote = p << 1;
          }
        case 8:
          switch (attrValQuote) {
            default:
              if (attrValQuote == attrValQuote) {
                // addSub@378
                buf.addSub(str, start, start - start);
                // toString@380
                var val = buf.toString();
                buf = new StringBuf@3665();
                // set@2453
                xml.set(aname, val);
                state = 0;
                next = 4;
              }
            case 38:
              // addSub@378
              buf.addSub(str, start, start - start);
              state = 18;
              escapeNext = 8;
              start = start + 1;
            case 60:
              if (strict) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Invalid unescaped ", str, start))
              }
              if (attrValQuote == attrValQuote) {
                // addSub@378
                buf.addSub(str, start, start - start);
                // toString@380
                val = buf.toString();
                buf = new StringBuf@3665();
                // set@2453
                xml.set(aname, val);
                state = 0;
                next = 4;
              }
          }
        case 9:
          // doParse@31029
          p = doParse(str, strict, start, xml);
          start = p;
          state = 1;
        case 10:
          if (97 <= attrValQuote) {
          }
          if (attrValQuote > 122) {
            if (65 <= attrValQuote) {
            }
            if (attrValQuote > 90) {
              if (48 <= attrValQuote) {
              }
              if (attrValQuote > 57) {
                if (attrValQuote != 58) {
                  if (attrValQuote != 46) {
                    if (attrValQuote != 95) {
                      if (attrValQuote != 45) {
                        if (start == p) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected node name", str, p))
                        }
                        // substr@8
                        var v = str.substr(start, p - start);
                        if (parent != null) {
                        }
                        if (parent.nodeType != 0) {
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Unexpected </", str, p))
                        }
                        if (parent.nodeType != $Xml.Element) {
                          // toString@17804
                          // __add__@21
                          // thrown@23
                          throw thrown("Bad node type, expected Element but found " + toString(parent.nodeType))
                        }
                        if (v != parent.nodeName) {
                          if (parent.nodeType != $Xml.Element) {
                            // toString@17804
                            // __add__@21
                            // thrown@23
                            throw thrown("Bad node type, expected Element but found " + toString(parent.nodeType))
                          }
                          // thrown@23
                          throw thrown(new haxe.xml.XmlParserException@24813("Expected </", str, p))
                        }
                        state = 0;
                        next = 12;
                        continue;
                      }
                    }
                  }
                }
              }
            }
          }
        case 11:
          if (attrValQuote == 62) {
            state = 1;
          }
          // thrown@23
          throw thrown(new haxe.xml.XmlParserException@24813("Expected >", str, p))
        case 12:
          if (attrValQuote == 62) {
            if (nsubs == 0) {
              // createPCData@2467
              // addChild@2460
              parent.addChild(createPCData(""));
            }
            return p;
          }
          // thrown@23
          throw thrown(new haxe.xml.XmlParserException@24813("Expected >", str, p))
          if (attrValQuote == 60) {
            // addSub@378
            buf.addSub(str, start, p - start);
            // toString@380
            // createPCData@2467
            var child = createPCData(buf.toString());
            buf = new StringBuf@3665();
            // addChild@2460
            parent.addChild(child);
            nsubs++;
            state = 0;
            next = 2;
          }
          if (attrValQuote == 38) {
            // addSub@378
            buf.addSub(str, start, p - start);
            state = 18;
            escapeNext = 13;
            start = p + 1;
          }
        case 14:
          if (attrValQuote == 63) {
            if (p + 1 << 1 == 62) {
            }
          }
          if (false) {
            p++;
            // substr@8
            str = str.substr(start + 1, p - start - 2);
            // createProcessingInstruction@2471
            // addChild@2460
            parent.addChild(createProcessingInstruction(str));
            nsubs++;
            state = 1;
          }
        case 15:
          if (attrValQuote == 45) {
            if (p + 1 << 1 == 45) {
            }
          }
          if (false) {
            if (p + 2 << 1 == 62) {
            }
          }
          if (false) {
            // substr@8
            // createComment@2469
            // addChild@2460
            parent.addChild(createComment(str.substr(start, p - start)));
            nsubs++;
            p = p + 2;
            state = 1;
          }
        case 16:
          if (attrValQuote == 91) {
            nbrackets++;
          }
          if (attrValQuote == 93) {
            nbrackets--;
          }
          if (attrValQuote == 62) {
            if (nbrackets == 0) {
              // substr@8
              // createDocType@2470
              // addChild@2460
              parent.addChild(createDocType(str.substr(start, p - start)));
              nsubs++;
              state = 1;
            }
          }
        case 17:
          if (attrValQuote == 93) {
            if (p + 1 << 1 == 93) {
            }
          }
          if (false) {
            if (p + 2 << 1 == 62) {
            }
          }
          if (false) {
            // substr@8
            // createCData@2468
            child = createCData(str.substr(start, p - start));
            // addChild@2460
            parent.addChild(child);
            nsubs++;
            p = p + 2;
            state = 1;
          }
        case 18:
          if (attrValQuote == 59) {
            // substr@8
            // toLowerCase@1
            var s = str.substr(start, p - start).toLowerCase();
            if (0 == 35) {
              if (2 == 120) {
                // substr@8
                // __add__@21
                // parseInt@389
                var c = parseInt("0" + s.substr(1, s.length - 1));
              }
              // substr@8
              // parseInt@389
              c = parseInt(s.substr(1, s.length - 1));
              // addChar@379
              buf.addChar(c);
            }
            // exists@534
            if (!haxe.xml.$Parser.escapes.exists(s)) {
              if (strict) {
                // thrown@23
                throw thrown(new haxe.xml.XmlParserException@24813("Undefined entity: ", str, p))
              }
              // __add__@21
              // __add__@21
              // add@377
              buf.add("&" + s + ";");
            }
            // get@532
            // add@377
            buf.add(haxe.xml.$Parser.escapes.get(s));
            start = p + 1;
            state = escapeNext;
          }
          if (97 <= attrValQuote) {
          }
          if (attrValQuote > 122) {
            if (65 <= attrValQuote) {
            }
            if (attrValQuote > 90) {
              if (48 <= attrValQuote) {
              }
              if (attrValQuote > 57) {
                if (attrValQuote != 58) {
                  if (attrValQuote != 46) {
                    if (attrValQuote != 95) {
                      if (attrValQuote != 45) {
                        if (attrValQuote != 35) {
                          if (strict) {
                            // thrown@23
                            throw thrown(new haxe.xml.XmlParserException@24813("Invalid character in entity: ", str, p))
                          }
                          // addChar@379
                          buf.addChar(38);
                          // addSub@378
                          buf.addSub(str, start, p - start);
                          p--;
                          start = p + 1;
                          state = state;
                        }
                      }
                    }
                  }
                }
              }
            }
          }
      }
      p++;
    }
    if (state == 1) {
      start = p;
      state = 13;
    }
    if (state == 13) {
      if (parent.nodeType == 0) {
        if (parent.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element but found " + toString(parent.nodeType))
        }
        // thrown@23
        throw thrown(new haxe.xml.XmlParserException@24813("Unclosed node <", str, start))
      }
      if (start != start) {
        // addSub@378
        buf.addSub(str, start, start - start);
      }
      // toString@380
      str = buf.toString();
      if (str.length <= 0) {
      }
      if (nsubs == 0) {
        // toString@380
        // createPCData@2467
        // addChild@2460
        parent.addChild(createPCData(buf.toString()));
        nsubs++;
      }
      return start;
    }
    if (!strict) {
      if (state == 18) {
        if (state == 13) {
          // addChar@379
          buf.addChar(38);
          // addSub@378
          buf.addSub(str, start, start - start);
          // toString@380
          // createPCData@2467
          // addChild@2460
          parent.addChild(createPCData(buf.toString()));
          nsubs++;
          return start;
        }
      }
    }
    // thrown@23
    throw thrown(new haxe.xml.XmlParserException@24813("Unexpected end", str, start))
  }
}

static function <none>(): haxe.ds.StringMap {
  var h = new haxe.ds.StringMap@137();
  // set@533
  h.set("lt", "<");
  // set@533
  h.set("gt", ">");
  // set@533
  h.set("amp", "&");
  // set@533
  h.set("quot", """);
  // set@533
  h.set("apos", "'");
  return h;
}

