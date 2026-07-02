// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.format.$JsonParser extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.str = str;
    this.pos = 0;
  }
}

class haxe.format.JsonParser {
  var str: <none>;
  var pos: Int;

  static function __constructor__(str: haxe.format.JsonParser, _: <none>) {
    this.str = str;
    this.pos = 0;
  }

  function doParse(): Dynamic {
    // parseRec@16690
    var result = this.parseRec();
    while (true) {
      reg5++;
      this.pos = reg5;
      if (this.pos << 1 == 0) {
        break;
      }
      switch (this.pos << 1) {
        default:
          // invalidChar@16692
          this.invalidChar();
        case 9:
      }
    }
    return result;
  }

  function parseRec(): Dynamic {
    while (true) {
      reg3++;
      this.pos = reg3;
      switch (this.pos << 1) {
        default:
          // invalidChar@16692
          this.invalidChar();
        case 9:
        case 34:
          // parseString@16691
          return this.parseString();
          if (this.pos << 1 == 45) {
          }
          if (this.pos << 1 == 48) {
          }
          while (!true) {
            reg12++;
            this.pos = reg12;
            switch (this.pos << 1) {
              default:
                if (false) {
                  // invalidNumber@16693
                  this.invalidNumber(this.pos - 1);
                }
                this.pos--;
                this.pos = this.pos;
              case 43:
                if (false) {
                }
                if (false) {
                  // invalidNumber@16693
                  this.invalidNumber(this.pos - 1);
                }
              case 46:
                if (!false) {
                  if (!false) {
                  }
                }
                if (false) {
                  // invalidNumber@16693
                  this.invalidNumber(this.pos - 1);
                }
              case 48:
                if (false) {
                  if (!true) {
                    // invalidNumber@16693
                    this.invalidNumber(this.pos - 1);
                  }
                }
                if (false) {
                }
              case 49:
                if (true) {
                  if (!true) {
                    // invalidNumber@16693
                    this.invalidNumber(this.pos - 1);
                  }
                }
                if (false) {
                }
              case 69:
                if (!false) {
                  if (!false) {
                  }
                }
                if (false) {
                  // invalidNumber@16693
                  this.invalidNumber(this.pos - 1);
                }
            }
          }
          // substr@8
          // parseFloat@390
          if (true) {
            return parseFloat(this.str.substr(this.pos - 1, this.pos - this.pos - 1));
          }
          if (parseFloat(this.str.substr(this.pos - 1, this.pos - this.pos - 1)) == parseFloat(this.str.substr(this.pos - 1, this.pos - this.pos - 1))) {
            return parseFloat(this.str.substr(this.pos - 1, this.pos - this.pos - 1));
          }
          return parseFloat(this.str.substr(this.pos - 1, this.pos - this.pos - 1));
          // alloc_array@333
          // <none>@334
          // alloc@626
          var arr = alloc(<none>(alloc_array([missing expr], 0)), true);
          var comma = null;
          while (true) {
            reg10++;
            this.pos = reg10;
            switch (this.pos << 1) {
              default:
                if (comma) {
                  // invalidChar@16692
                  this.invalidChar();
                }
                this.pos--;
                this.pos = this.pos;
                // parseRec@16690
                // push@559
                comma = true;
              case 9:
              case 44:
                if (comma) {
                  comma = false;
                }
                // invalidChar@16692
                this.invalidChar();
              case 93:
                if (comma != null) {
                  if (comma == false) {
                    // invalidChar@16692
                    this.invalidChar();
                  }
                }
                return arr;
            }
          }
        case 102:
          var save = this.pos;
          reg11++;
          this.pos = reg11;
          if (this.pos << 1 == 97) {
            reg12++;
            this.pos = reg12;
            if (this.pos << 1 != 108) {
            }
          }
          if (!true) {
            reg12++;
            this.pos = reg12;
            if (this.pos << 1 != 115) {
            }
          }
          if (!true) {
            reg12++;
            this.pos = reg12;
            if (this.pos << 1 != 101) {
            }
          }
          if (true) {
            this.pos = save;
            // invalidChar@16692
            this.invalidChar();
          }
          return false;
          save = this.pos;
          reg11++;
          this.pos = reg11;
          if (this.pos << 1 == 117) {
            reg12++;
            this.pos = reg12;
            if (this.pos << 1 != 108) {
            }
          }
          if (!true) {
            reg12++;
            this.pos = reg12;
            if (this.pos << 1 != 108) {
            }
          }
          if (true) {
            this.pos = save;
            // invalidChar@16692
            this.invalidChar();
          }
          return null;
          save = this.pos;
          reg11++;
          this.pos = reg11;
          if (this.pos << 1 == 114) {
            reg12++;
            this.pos = reg12;
            if (this.pos << 1 != 117) {
            }
          }
          if (!true) {
            reg12++;
            this.pos = reg12;
            if (this.pos << 1 != 101) {
            }
          }
          if (true) {
            this.pos = save;
            // invalidChar@16692
            this.invalidChar();
          }
          return true;
          var obj = new dynobj@10325();
          var field = null;
          comma = null;
          while (true) {
            reg10++;
            this.pos = reg10;
            switch (this.pos << 1) {
              default:
                // invalidChar@16692
                this.invalidChar();
              case 9:
              case 34:
                if (field == null) {
                }
                if (comma) {
                  // invalidChar@16692
                  this.invalidChar();
                }
                // parseString@16691
                field = this.parseString();
              case 44:
                if (comma) {
                  comma = false;
                }
                // invalidChar@16692
                this.invalidChar();
              case 58:
                if (field == null) {
                  // invalidChar@16692
                  this.invalidChar();
                }
                // parseRec@16690
                // setField@15989
                setField(obj, field, this.parseRec());
                field = null;
                comma = true;
              case 125:
                if (field == null) {
                }
                if (comma != null) {
                  if (comma == false) {
                    // invalidChar@16692
                    this.invalidChar();
                  }
                }
                return obj;
            }
          }
      }
    }
    return null;
  }

  function parseString(): <none> {
    var start = this.pos;
    var buf = null;
    var prev = -1;
    while (true) {
      reg7++;
      this.pos = reg7;
      if (this.pos << 1 == 34) {
        break;
      }
      if (this.pos << 1 == 92) {
        if (buf == null) {
          buf = new StringBuf@3665();
        }
        // addSub@378
        buf.addSub(this.str, start, this.pos - start - 1);
        reg12++;
        this.pos = reg12;
        var c = this.pos << 1;
        if (c != 117) {
          if (prev != -1) {
            // addChar@379
            buf.addChar(65533);
            prev = -1;
          }
        }
        switch (c) {
          default:
            // fromCharCode@15
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Invalid escape sequence \" + fromCharCode(c) + " at position " + this.pos - 1)
            // addChar@379
            buf.addChar(c);
          case 98:
            // addChar@379
            buf.addChar(8);
          case 102:
            // addChar@379
            buf.addChar(12);
          case 110:
            // addChar@379
            buf.addChar(10);
          case 114:
            // addChar@379
            buf.addChar(13);
          case 116:
            // addChar@379
            buf.addChar(9);
          case 117:
            // substr@8
            // __add__@21
            // parseInt@389
            var uc = parseInt("0x" + this.str.substr(this.pos, 4));
            this.pos = this.pos + 4;
            if (prev != -1) {
              if (56320 <= uc) {
              }
              if (uc > 57343) {
                // addChar@379
                buf.addChar(65533);
                prev = -1;
              }
              // addChar@379
              buf.addChar(prev - 55296 << 10 + uc - 56320 + 65536);
              prev = -1;
            }
            if (55296 <= uc) {
              if (uc <= 56319) {
                prev = uc;
              }
            }
            // addChar@379
            buf.addChar(prev);
        }
        start = this.pos;
      }
      if (c == 0) {
        // thrown@23
        throw thrown("Unclosed string")
      }
    }
    if (prev != -1) {
      // addChar@379
      buf.addChar(65533);
      prev = -1;
    }
    if (buf == null) {
      // substr@8
      return this.str.substr(start, this.pos - start - 1);
    }
    // addSub@378
    buf.addSub(this.str, start, this.pos - start - 1);
    // toString@380
    return buf.toString();
  }

  function invalidChar() {
    this.pos--;
    this.pos = this.pos;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Invalid char " + this.pos << 1 + " at position " + this.pos)
  }

  function invalidNumber(_: Int) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // substr@8
    // __add__@21
    // thrown@23
    throw thrown("Invalid number at position " + start + ": " + this.str.substr(reg4, this.pos - reg4))
  }
}

