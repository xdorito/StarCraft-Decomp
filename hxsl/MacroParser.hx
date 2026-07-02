// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$MacroParser extends hl.Class {

  dynamic function __constructor__() {}
}

class hxsl.MacroParser {

  static function __constructor__(_: hxsl.MacroParser) {}

  function error(pos: <none>, _: other): Dynamic {
    // t@24944
    return t(msg, pos);
  }

  function applyMeta(v: other, _: other) {
    if (m.params == null) {
      // __add__@21
      // error@37000
    } else {
      switch (m.params.length) {
        default:
          // __add__@21
          // error@37000
        case 0:
        case 1:
          var e = if (m.params.length <= 0) {
            null;
          } else {
            m.params.array[0];
          };
          var pos = e.pos;
          if (e.expr.constructorIndex == 0) {
            switch (e.expr.0.constructorIndex) {
              default:
                if (m.name == "borrow") {
                  // alloc_array@333
                  // <none>@334
                  var path = <none>(alloc_array([missing expr], 0));
                  // alloc_array@333
                  alloc_array([missing expr], 1)[0] = null;
                  // <none>@334
                  var loop = <none>(alloc_array([missing expr], 1));
                  // closure capture
                  <construct0>().0 = this;
                  // closure capture
                  <construct0>().1 = path;
                  // closure capture
                  <construct0>().2 = loop;
                  // closure : <none>@37005
                  if (loop.length <= 0) {
                    // __expand@84
                    loop.__expand(0);
                  }
                  loop.array[0] = (e: other, _: other) -> {
                    switch (reg1.expr.constructorIndex) {
                      default:
                        // error@37000
                      case 0:
                        switch (reg1.expr.0.constructorIndex) {
                          default:
                            // error@37000
                          case 2:
                            var s = reg1.expr.0.0;
                            // push@64
                          case 3:
                            s = reg1.expr.0.0;
                            // push@64
                        }
                      case 3:
                        e = reg1.expr.0;
                        var f = reg1.expr.1;
                        if (e.2.length <= 0) {
                        }
                        e.2.array[0](e);
                        // push@64
                    }
                  };
                  if (loop.length <= 0) {
                  }
                  loop.array[0](e);
                  // join@61
                  // push@64
                  return;
                }
                // __add__@21
                // error@37000
              case 0:
                var n = e.expr.0.0;
                if (m.name == "const") {
                  // parseInt@389
                  // push@64
                  return;
                }
                if (m.name == "perInstance") {
                  // parseInt@389
                  // push@64
                  return;
                }
                if (m.name == "borrow") {
                  // alloc_array@333
                  // <none>@334
                  path = <none>(alloc_array([missing expr], 0));
                  // alloc_array@333
                  alloc_array([missing expr], 1)[0] = null;
                  // <none>@334
                  loop = <none>(alloc_array([missing expr], 1));
                  // closure capture
                  <construct0>().0 = this;
                  // closure capture
                  <construct0>().1 = path;
                  // closure capture
                  <construct0>().2 = loop;
                  // closure : <none>@37006
                  if (loop.length <= 0) {
                    // __expand@84
                    loop.__expand(0);
                  }
                  loop.array[0] = (e: other, _: other) -> {
                    switch (reg1.expr.constructorIndex) {
                      default:
                        // error@37000
                      case 0:
                        switch (reg1.expr.0.constructorIndex) {
                          default:
                            // error@37000
                          case 2:
                            var s = reg1.expr.0.0;
                            // push@64
                          case 3:
                            s = reg1.expr.0.0;
                            // push@64
                        }
                      case 3:
                        e = reg1.expr.0;
                        var f = reg1.expr.1;
                        if (e.2.length <= 0) {
                        }
                        e.2.array[0](e);
                        // push@64
                    }
                  };
                  if (loop.length <= 0) {
                  }
                  loop.array[0](e);
                  // join@61
                  // push@64
                  return;
                }
                // __add__@21
                // error@37000
              case 2:
                n = e.expr.0.0;
                if (m.name != "var") {
                  if (m.name != "global") {
                  }
                }
                if (m.name == "input") {
                  // push@64
                } else {
                  if (m.name == "doc") {
                    // push@64
                    return;
                  }
                  if (m.name == "sampler") {
                    // push@64
                    return;
                  }
                  if (m.name == "borrow") {
                    // alloc_array@333
                    // <none>@334
                    path = <none>(alloc_array([missing expr], 0));
                    // alloc_array@333
                    alloc_array([missing expr], 1)[0] = null;
                    // <none>@334
                    loop = <none>(alloc_array([missing expr], 1));
                    // closure capture
                    <construct0>().0 = this;
                    // closure capture
                    <construct0>().1 = path;
                    // closure capture
                    <construct0>().2 = loop;
                    // closure : <none>@37007
                    if (loop.length <= 0) {
                      // __expand@84
                      loop.__expand(0);
                    }
                    loop.array[0] = (e: other, _: other) -> {
                      switch (reg1.expr.constructorIndex) {
                        default:
                          // error@37000
                        case 0:
                          switch (reg1.expr.0.constructorIndex) {
                            default:
                              // error@37000
                            case 2:
                              var s = reg1.expr.0.0;
                              // push@64
                            case 3:
                              s = reg1.expr.0.0;
                              // push@64
                          }
                        case 3:
                          e = reg1.expr.0;
                          var f = reg1.expr.1;
                          if (e.2.length <= 0) {
                          }
                          e.2.array[0](e);
                          // push@64
                      }
                    };
                    if (loop.length <= 0) {
                    }
                    loop.array[0](e);
                    // join@61
                    // push@64
                    return;
                  }
                  // __add__@21
                  // error@37000
                }
            }
          } else {
            if (m.name == "borrow") {
              // alloc_array@333
              // <none>@334
              path = <none>(alloc_array([missing expr], 0));
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = null;
              // <none>@334
              loop = <none>(alloc_array([missing expr], 1));
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = path;
              // closure capture
              <construct0>().2 = loop;
              // closure : <none>@37008
              if (loop.length <= 0) {
                // __expand@84
                loop.__expand(0);
              }
              loop.array[0] = (e: other, _: other) -> {
                switch (reg1.expr.constructorIndex) {
                  default:
                    // error@37000
                  case 0:
                    switch (reg1.expr.0.constructorIndex) {
                      default:
                        // error@37000
                      case 2:
                        var s = reg1.expr.0.0;
                        // push@64
                      case 3:
                        s = reg1.expr.0.0;
                        // push@64
                    }
                  case 3:
                    e = reg1.expr.0;
                    var f = reg1.expr.1;
                    if (e.2.length <= 0) {
                    }
                    e.2.array[0](e);
                    // push@64
                }
              };
              if (loop.length <= 0) {
              }
              loop.array[0](e);
              // join@61
              // push@64
              return;
            }
            // __add__@21
            // error@37000
          }
        case 2:
          if (m.params.length <= 1) {
          }
          if (m.params.length <= 0) {
          }
          if (m.params.array[0].expr.constructorIndex == 0) {
            switch (m.params.array[0].expr.0.constructorIndex) {
              default:
                // __add__@21
                // error@37000
              case 0:
                var a = m.params.array[0].expr.0.0;
                if (m.params.array[1].expr.constructorIndex == 0) {
                  switch (m.params.array[1].expr.0.constructorIndex) {
                    default:
                      // __add__@21
                      // error@37000
                    case 0:
                      var b = m.params.array[1].expr.0.0;
                      if (m.name == "range") {
                        // parseFloat@390
                        // parseFloat@390
                        // push@64
                        return;
                      }
                      // __add__@21
                      // error@37000
                    case 1:
                      b = m.params.array[1].expr.0.0;
                      if (m.name == "range") {
                        // parseFloat@390
                        // parseFloat@390
                        // push@64
                        return;
                      }
                      // __add__@21
                      // error@37000
                  }
                } else {
                  // __add__@21
                  // error@37000
                }
              case 1:
                a = m.params.array[0].expr.0.0;
                if (m.params.array[1].expr.constructorIndex == 0) {
                  switch (m.params.array[1].expr.0.constructorIndex) {
                    default:
                      // __add__@21
                      // error@37000
                    case 0:
                      b = m.params.array[1].expr.0.0;
                      if (m.name == "range") {
                        // parseFloat@390
                        // parseFloat@390
                        // push@64
                        return;
                      }
                      // __add__@21
                      // error@37000
                    case 1:
                      b = m.params.array[1].expr.0.0;
                      if (m.name == "range") {
                        // parseFloat@390
                        // parseFloat@390
                        // push@64
                        return;
                      }
                      // __add__@21
                      // error@37000
                  }
                } else {
                  // __add__@21
                  // error@37000
                }
            }
          } else {
            // __add__@21
            // error@37000
          }
      }
    }
    if (m.name != null) {
      if (m.name.length == 5) {
        // string_compare@2484
      }
    }
    if (string_compare(m.name.bytes, "const", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "flat", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "global", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "highp", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "ignore", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "input", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "lowp", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "mediump", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "nullable", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "param", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 11) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "perInstance", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "perObject", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "private", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "shared", m.name.length) != 0) {
      if (m.name != null) {
        if (m.name.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(m.name.bytes, "var", m.name.length) != 0) {
      // __add__@21
      // error@37000
    } else {
      // push@64
      // push@64
      if (v.kind == null) {
        v.kind = [unknown enum variant];
      } else {
        // error@37000
      }
      // push@64
      // push@64
      if (v.kind == null) {
        v.kind = [unknown enum variant];
      } else {
        // error@37000
      }
      // push@64
      // push@64
      // push@64
      if (v.kind == null) {
        v.kind = [unknown enum variant];
      } else {
        // error@37000
      }
      // push@64
      // push@64
      // push@64
      // push@64
      if (v.kind == null) {
        v.kind = [unknown enum variant];
      } else {
        // error@37000
      }
    }
  }

  function getTexDim(f: <none>, _: Function): other {
    var arr = false;
    // endsWith@16270
    if (endsWith(n, "Array")) {
      arr = true;
      // substr@8
      n = n.substr(0, -5);
    }
    if (n != null) {
      if (n.length == 2) {
        // string_compare@2484
      }
    }
    if (string_compare(n.bytes, "1D", n.length) != 0) {
      if (n != null) {
        if (n.length == 2) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(n.bytes, "2D", n.length) != 0) {
      if (n != null) {
        if (n.length == 2) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(n.bytes, "3D", n.length) != 0) {
      if (n != null) {
        if (n.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(n.bytes, "Cube", n.length) != 0) {
      return null;
      return f([unknown enum variant], arr);
      return f([unknown enum variant], arr);
      return f([unknown enum variant], arr);
    }
    return f([unknown enum variant], arr);
  }

  function parseType(pos: other, _: other): other {
    switch (t.constructorIndex) {
      case 0:
        var name = t.0.name;
        var pl = t.0.params;
        if (t.0.pack.length == 0) {
          if (pl == null) {
            if (t.0.sub == null) {
              // startsWith@15800
              if (startsWith(name, "RWTexture")) {
                if (pl.length <= 0) {
                }
                var chans = if (pl.array[0] == null) {
                  0;
                } else {
                  if (pl.array[0].constructorIndex == 0) {
                    if (pl.array[0].0.constructorIndex == 0) {
                      if (pl.array[0].0.0.pack.length == 0) {
                        if (pl.array[0].0.0.params == null) {
                          0;
                        } else {
                          if (pl.array[0].0.0.params.length == 0) {
                            if (pl.array[0].0.0.sub == null) {
                              var n = pl.array[0].0.0.name;
                              if (n != null) {
                                if (n.length == 5) {
                                  // string_compare@2484
                                }
                              }
                              if (string_compare(n.bytes, "Float", n.length) != 0) {
                                if (n != null) {
                                  if (n.length == 4) {
                                    // string_compare@2484
                                  }
                                }
                              }
                              if (string_compare(n.bytes, "Vec2", n.length) != 0) {
                                if (n != null) {
                                  if (n.length == 4) {
                                    // string_compare@2484
                                  }
                                }
                              }
                              if (string_compare(n.bytes, "Vec3", n.length) != 0) {
                                if (n != null) {
                                  if (n.length == 4) {
                                    // string_compare@2484
                                  }
                                }
                              }
                              if (string_compare(n.bytes, "Vec4", n.length) != 0) {
                                0;
                              } else {
                                chans = 1;
                                chans = 2;
                                chans = 3;
                                4;
                              };
                            } else {
                              0;
                            };
                          } else {
                            0;
                          };
                        };
                      } else {
                        0;
                      };
                    } else {
                      0;
                    };
                  } else {
                    0;
                  };
                };
                if (chans == 0) {
                  // error@37000
                }
                // substr@8
                // closure capture
                <construct0>().0 = chans;
                // closure : <none>@37009
                // getTexDim@37002
                t = this.getTexDim(name.substr(9, null), (dim: other, arr: other, _: Bool) -> {
                  return TRWTexture(arr, reg2, dim.0);
                });
                if (t != null) {
                  return t;
                }
              }
            }
          } else {
            switch (pl.length) {
              default:
                if (t.0.sub == null) {
                  // startsWith@15800
                  if (startsWith(name, "RWTexture")) {
                    if (pl.length <= 0) {
                    }
                    chans = if (pl.array[0] == null) {
                      0;
                    } else {
                      if (pl.array[0].constructorIndex == 0) {
                        if (pl.array[0].0.constructorIndex == 0) {
                          if (pl.array[0].0.0.pack.length == 0) {
                            if (pl.array[0].0.0.params == null) {
                              0;
                            } else {
                              if (pl.array[0].0.0.params.length == 0) {
                                if (pl.array[0].0.0.sub == null) {
                                  n = pl.array[0].0.0.name;
                                  if (n != null) {
                                    if (n.length == 5) {
                                      // string_compare@2484
                                    }
                                  }
                                  if (string_compare(n.bytes, "Float", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec2", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec3", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec4", n.length) != 0) {
                                    0;
                                  } else {
                                    chans = 1;
                                    chans = 2;
                                    chans = 3;
                                    4;
                                  };
                                } else {
                                  0;
                                };
                              } else {
                                0;
                              };
                            };
                          } else {
                            0;
                          };
                        } else {
                          0;
                        };
                      } else {
                        0;
                      };
                    };
                    if (chans == 0) {
                      // error@37000
                    }
                    // substr@8
                    // closure capture
                    <construct0>().0 = chans;
                    // closure : <none>@37010
                    // getTexDim@37002
                    t = this.getTexDim(name.substr(9, null), (dim: other, arr: other, _: Bool) -> {
                      return TRWTexture(arr, reg2, dim.0);
                    });
                    if (t != null) {
                      return t;
                    }
                  }
                }
              case 0:
                if (t.0.sub == null) {
                  if (name != null) {
                    if (name.length == 5) {
                      // string_compare@2484
                    }
                  }
                  if (string_compare(name.bytes, "BVec2", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 5) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "BVec3", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 5) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "BVec4", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 4) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Bool", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 12) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "BufferHandle", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 6) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Bytes2", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 6) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Bytes3", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 6) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Bytes4", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 7) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Channel", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 8) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Channel2", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 8) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Channel3", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 8) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Channel4", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 5) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Float", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 5) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "IVec2", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 5) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "IVec3", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 5) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "IVec4", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 3) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Int", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 4) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Mat2", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 4) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Mat3", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 6) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Mat3x4", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 4) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Mat4", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 6) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "String", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 13) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "TextureHandle", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 4) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Vec2", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 4) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Vec3", name.length) != 0) {
                    if (name != null) {
                      if (name.length == 4) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(name.bytes, "Vec4", name.length) != 0) {
                    // startsWith@15800
                    if (startsWith(name, "Sampler")) {
                      // substr@8
                      // closure : <none>@37011
                      // getTexDim@37002
                      t = this.getTexDim(name.substr(7, null), (d: other, arr: Bool) -> {
                        return TSampler(d, arr);
                      });
                      if (t != null) {
                        return t;
                      }
                    }
                  } else {
                    return TVec(2, [unknown enum variant]);
                    return TVec(3, [unknown enum variant]);
                    return TVec(4, [unknown enum variant]);
                    return [unknown enum variant];
                    return [unknown enum variant];
                    return TBytes(2);
                    return TBytes(3);
                    return TBytes(4);
                    return TChannel(1);
                    return TChannel(2);
                    return TChannel(3);
                    return TChannel(4);
                    return [unknown enum variant];
                    return TVec(2, [unknown enum variant]);
                    return TVec(3, [unknown enum variant]);
                    return TVec(4, [unknown enum variant]);
                    return [unknown enum variant];
                    return [unknown enum variant];
                    return [unknown enum variant];
                    return [unknown enum variant];
                    return [unknown enum variant];
                    return [unknown enum variant];
                    return [unknown enum variant];
                    return TVec(2, [unknown enum variant]);
                    return TVec(3, [unknown enum variant]);
                    return TVec(4, [unknown enum variant]);
                  }
                }
              case 1:
                t = if (pl.length <= 0) {
                  null;
                } else {
                  pl.array[0];
                };
                if (t.0.sub == null) {
                  // startsWith@15800
                  if (startsWith(name, "RWTexture")) {
                    if (pl.length <= 0) {
                    }
                    chans = if (pl.array[0] == null) {
                      0;
                    } else {
                      if (pl.array[0].constructorIndex == 0) {
                        if (pl.array[0].0.constructorIndex == 0) {
                          if (pl.array[0].0.0.pack.length == 0) {
                            if (pl.array[0].0.0.params == null) {
                              0;
                            } else {
                              if (pl.array[0].0.0.params.length == 0) {
                                if (pl.array[0].0.0.sub == null) {
                                  n = pl.array[0].0.0.name;
                                  if (n != null) {
                                    if (n.length == 5) {
                                      // string_compare@2484
                                    }
                                  }
                                  if (string_compare(n.bytes, "Float", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec2", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec3", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec4", n.length) != 0) {
                                    0;
                                  } else {
                                    chans = 1;
                                    chans = 2;
                                    chans = 3;
                                    4;
                                  };
                                } else {
                                  0;
                                };
                              } else {
                                0;
                              };
                            };
                          } else {
                            0;
                          };
                        } else {
                          0;
                        };
                      } else {
                        0;
                      };
                    };
                    if (chans == 0) {
                      // error@37000
                    }
                    // substr@8
                    // closure capture
                    <construct0>().0 = chans;
                    // closure : <none>@37012
                    // getTexDim@37002
                    t = this.getTexDim(name.substr(9, null), (dim: other, arr: other, _: Bool) -> {
                      return TRWTexture(arr, reg2, dim.0);
                    });
                    if (t != null) {
                      return t;
                    }
                  } else {
                    if (name != null) {
                      if (name.length == 8) {
                        // string_compare@2484
                      }
                    }
                    if (string_compare(name.bytes, "RWBuffer", name.length) != 0) {
                      if (name != null) {
                        if (name.length == 15) {
                          // string_compare@2484
                        }
                      }
                      if (string_compare(name.bytes, "RWPartialBuffer", name.length) != 0) {
                        if (name != null) {
                          if (name.length == 13) {
                            // string_compare@2484
                          }
                        }
                        if (string_compare(name.bytes, "StorageBuffer", name.length) != 0) {
                          if (name != null) {
                            if (name.length == 20) {
                              // string_compare@2484
                            }
                          }
                        }
                      }
                    }
                    if (string_compare(name.bytes, "StoragePartialBuffer", name.length) != 0) {
                    } else {
                      t = if (t.constructorIndex == 0) {
                        t = t.0;
                        // parseType@37003
                        this.parseType(t, pos);
                      } else {
                        null;
                      };
                      if (t != null) {
                        if (name != null) {
                          if (name.length == 8) {
                            // string_compare@2484
                          }
                        }
                        if (string_compare(name.bytes, "RWBuffer", name.length) != 0) {
                          if (name != null) {
                            if (name.length == 15) {
                              // string_compare@2484
                            }
                          }
                        }
                        if (string_compare(name.bytes, "RWPartialBuffer", name.length) != 0) {
                          if (name != null) {
                            if (name.length == 13) {
                              // string_compare@2484
                            }
                          }
                        }
                        if (string_compare(name.bytes, "StorageBuffer", name.length) != 0) {
                          if (name != null) {
                            if (name.length == 20) {
                              // string_compare@2484
                            }
                          }
                        }
                        if (string_compare(name.bytes, "StoragePartialBuffer", name.length) != 0) {
                          // thrown@23
                          throw thrown("assert")
                          return TBuffer(t, SConst(0), [unknown enum variant]);
                          return TBuffer(TBuffer(t, SConst(0), [unknown enum variant]), SConst(0), [unknown enum variant]);
                          return TBuffer(TBuffer(TBuffer(t, SConst(0), [unknown enum variant]), SConst(0), [unknown enum variant]), SConst(0), [unknown enum variant]);
                        }
                        return TBuffer(TBuffer(TBuffer(TBuffer(t, SConst(0), [unknown enum variant]), SConst(0), [unknown enum variant]), SConst(0), [unknown enum variant]), SConst(0), [unknown enum variant]);
                      }
                    }
                  }
                }
              case 2:
                t = if (pl.length <= 0) {
                  null;
                } else {
                  pl.array[0];
                };
                var size = if (pl.length <= 1) {
                  null;
                } else {
                  pl.array[1];
                };
                if (t.0.sub == null) {
                  // startsWith@15800
                  if (startsWith(name, "RWTexture")) {
                    if (pl.length <= 0) {
                    }
                    chans = if (pl.array[0] == null) {
                      0;
                    } else {
                      if (pl.array[0].constructorIndex == 0) {
                        if (pl.array[0].0.constructorIndex == 0) {
                          if (pl.array[0].0.0.pack.length == 0) {
                            if (pl.array[0].0.0.params == null) {
                              0;
                            } else {
                              if (pl.array[0].0.0.params.length == 0) {
                                if (pl.array[0].0.0.sub == null) {
                                  n = pl.array[0].0.0.name;
                                  if (n != null) {
                                    if (n.length == 5) {
                                      // string_compare@2484
                                    }
                                  }
                                  if (string_compare(n.bytes, "Float", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec2", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec3", n.length) != 0) {
                                    if (n != null) {
                                      if (n.length == 4) {
                                        // string_compare@2484
                                      }
                                    }
                                  }
                                  if (string_compare(n.bytes, "Vec4", n.length) != 0) {
                                    0;
                                  } else {
                                    chans = 1;
                                    chans = 2;
                                    chans = 3;
                                    4;
                                  };
                                } else {
                                  0;
                                };
                              } else {
                                0;
                              };
                            };
                          } else {
                            0;
                          };
                        } else {
                          0;
                        };
                      } else {
                        0;
                      };
                    };
                    if (chans == 0) {
                      // error@37000
                    }
                    // substr@8
                    // closure capture
                    <construct0>().0 = chans;
                    // closure : <none>@37013
                    // getTexDim@37002
                    t = this.getTexDim(name.substr(9, null), (dim: other, arr: other, _: Bool) -> {
                      return TRWTexture(arr, reg2, dim.0);
                    });
                    if (t != null) {
                      return t;
                    }
                  } else {
                    if (name != null) {
                      if (name.length == 5) {
                        // string_compare@2484
                      }
                    }
                    if (string_compare(name.bytes, "Array", name.length) != 0) {
                      if (name != null) {
                        if (name.length == 6) {
                          // string_compare@2484
                        }
                      }
                      if (string_compare(name.bytes, "Buffer", name.length) != 0) {
                        if (name != null) {
                          if (name.length == 13) {
                            // string_compare@2484
                          }
                        }
                        if (string_compare(name.bytes, "PartialBuffer", name.length) != 0) {
                          if (name != null) {
                            if (name.length == 8) {
                              // string_compare@2484
                            }
                          }
                          if (string_compare(name.bytes, "RWBuffer", name.length) != 0) {
                            if (name != null) {
                              if (name.length == 15) {
                                // string_compare@2484
                              }
                            }
                            if (string_compare(name.bytes, "RWPartialBuffer", name.length) != 0) {
                              if (name != null) {
                                if (name.length == 13) {
                                  // string_compare@2484
                                }
                              }
                              if (string_compare(name.bytes, "StorageBuffer", name.length) != 0) {
                                if (name != null) {
                                  if (name.length == 20) {
                                    // string_compare@2484
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                    if (string_compare(name.bytes, "StoragePartialBuffer", name.length) != 0) {
                    } else {
                      t = if (t.constructorIndex == 0) {
                        t = t.0;
                        // parseType@37003
                        this.parseType(t, pos);
                      } else {
                        null;
                      };
                      switch (size.constructorIndex) {
                        case 0:
                          size = if (size.0.constructorIndex == 0) {
                            if (size.0.0.params == null) {
                              null;
                            } else {
                              if (size.0.0.params.length == 0) {
                                if (size.0.0.sub == null) {
                                  name = size.0.0.name;
                                  var pack = size.0.0.pack;
                                  // copy@78
                                  pack = pack.copy();
                                  // push@64
                                  SVar(new hxsl.TVar@438(0, ".", null, null, null, null));
                                } else {
                                  null;
                                };
                              } else {
                                null;
                              };
                            };
                          } else {
                            null;
                          };
                        case 1:
                          size = if (size.0.expr.constructorIndex == 0) {
                            if (size.0.expr.0.constructorIndex == 0) {
                              var v = size.0.expr.0.0;
                              SConst(null);
                            } else {
                              null;
                            };
                          } else {
                            null;
                          };
                      }
                      if (t != null) {
                        if (size != null) {
                          if (name != null) {
                            if (name.length == 5) {
                            }
                          }
                          if (name.length != 0) {
                            if (name != null) {
                              if (name.length == 6) {
                              }
                            }
                          }
                          if (name.length != 0) {
                            if (name != null) {
                              if (name.length == 13) {
                              }
                            }
                          }
                          if (name.length != 0) {
                            if (name != null) {
                              if (name.length == 8) {
                              }
                            }
                          }
                          if (name.length != 0) {
                            if (name != null) {
                              if (name.length == 15) {
                              }
                            }
                          }
                          if (name.length != 0) {
                            if (name != null) {
                              if (name.length == 13) {
                              }
                            }
                          }
                          if (name.length != 0) {
                            if (name != null) {
                              if (name.length == 20) {
                              }
                            }
                          }
                          if (name.length != 0) {
                            throw this.error("Unsupported RWTexture parameter, should be Float|Vec2|Vec3|Vec4", pos)
                            return TArray(t, size);
                            return TBuffer(t, size, [unknown enum variant]);
                            return TBuffer(t, size, [unknown enum variant]);
                            return TBuffer(t, size, [unknown enum variant]);
                            return TBuffer(t, size, [unknown enum variant]);
                            return TBuffer(t, size, [unknown enum variant]);
                          }
                          return TBuffer(t, size, [unknown enum variant]);
                        }
                      }
                    }
                  }
                }
            }
          }
        }
      case 2:
        var fl = t.0;
        while (fl.length > 0) {
          if (fl.length <= 0) {
            var f = null;
          }
          f = fl.array[0];
          0++;
          if (f.kind.constructorIndex == 0) {
            t = f.kind.0;
            var e = f.kind.1;
            if (e != null) {
            }
            if (t == null) {
            }
            // parseType@37003
            // alloc_array@333
            // <none>@334
            while (f.meta.length > 0) {
              if (f.meta.length <= 0) {
                var m = null;
              }
              m = f.meta.array[0];
              0++;
            }
          }
        }
        return TStruct(t.0.pack);
    }
    return null;
  }

  function parseExpr(_: other): other {
    switch (e.expr.constructorIndex) {
      default:
        var ed = null;
      case 0:
        var c = e.expr.0;
        switch (c.constructorIndex) {
          case 0:
            var v = c.0;
            // parseInt@389
            ed = EConst(CInt(parseInt(v)));
          case 1:
            var f = c.0;
            // parseFloat@390
            ed = EConst(CFloat(parseFloat(f)));
          case 2:
            var s = c.0;
            ed = EConst(CString(s));
          case 3:
            s = c.0;
            if (s != null) {
              if (s.length == 7) {
                // string_compare@2484
              }
            }
            if (string_compare(s.bytes, "discard", s.length) != 0) {
              if (s != null) {
                if (s.length == 5) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(s.bytes, "false", s.length) != 0) {
              if (s != null) {
                if (s.length == 4) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(s.bytes, "null", s.length) != 0) {
              if (s != null) {
                if (s.length == 4) {
                  // string_compare@2484
                }
              }
            }
            ed = if (string_compare(s.bytes, "true", s.length) != 0) {
              EIdent(s);
            } else {
              ed = [unknown enum variant];
              ed = EConst(CBool(false));
              ed = EConst([unknown enum variant]);
              EConst(CBool(true));
            };
          case 4:
            ed = null;
        }
      case 1:
        var e1 = e.expr.0;
        var e2 = e.expr.1;
        // parseExpr@37004
        // parseExpr@37004
        ed = EArray(this.parseExpr(e1), this.parseExpr(e2));
      case 2:
        var op = e.expr.0;
        e1 = e.expr.1;
        e2 = e.expr.2;
        // parseExpr@37004
        // parseExpr@37004
        ed = EBinop(op, this.parseExpr(e1), this.parseExpr(e2));
      case 3:
        e = e.expr.0;
        f = e.expr.1;
        // parseExpr@37004
        ed = EField(this.parseExpr(e), f);
      case 4:
        e = e.expr.0;
        // parseExpr@37004
        ed = EParenthesis(this.parseExpr(e));
      case 5:
        if (e.expr.0.length == 0) {
          // alloc_array@333
          // <none>@334
        }
        ed = null;
      case 6:
        var el = e.expr.0;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // parseExpr@37004
          // push@64
        }
        ed = EArrayDecl(<none>(alloc_array([missing expr], 0)));
      case 7:
        e = e.expr.0;
        var args = e.expr.1;
        // parseExpr@37004
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          // parseExpr@37004
          // push@64
        }
        ed = ECall(this.parseExpr(e), <none>(alloc_array([missing expr], 0)));
      case 9:
        op = e.expr.0;
        e1 = e.expr.2;
        ed = if (e.expr.1) {
          // parseExpr@37004
          EUnop(op, this.parseExpr(e1));
        } else {
          // parseExpr@37004
          EUnop(op, this.parseExpr(e1));
        };
      case 10:
        var vl = e.expr.0;
        // alloc_array@333
        // <none>@334
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          if (v.expr == null) {
          }
          // parseExpr@37004
          if (v.type == null) {
          }
          // parseType@37003
          if (v.isFinal) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = [unknown enum variant];
            // <none>@334
          }
          // alloc_array@333
          // <none>@334
          // push@64
        }
        ed = EVars(<none>(alloc_array([missing expr], 0)));
      case 11:
        ed = if (e.expr.0 == null) {
          null;
        } else {
          if (e.expr.0.constructorIndex == 1) {
            var name = e.expr.0.0;
            f = e.expr.1;
            if (f.expr != null) {
              if (f.ret == null) {
              } else {
                if (f.ret == null) {
                  // parseType@37003
                } else {
                  if (f.ret.constructorIndex == 0) {
                    if (f.ret.0.name == "Void") {
                      if (f.ret.0.pack.length == 0) {
                        if (f.ret.0.sub == null) {
                        } else {
                          // parseType@37003
                        }
                      } else {
                        // parseType@37003
                      }
                    } else {
                      // parseType@37003
                    }
                  } else {
                    // parseType@37003
                  }
                }
              }
              // alloc_array@333
              // <none>@334
              while (f.args.length > 0) {
                if (f.args.length <= 0) {
                  a = null;
                }
                a = f.args.array[0];
                0++;
                if (a.type == null) {
                }
                // parseType@37003
                // alloc_array@333
                // <none>@334
                if (a.value == null) {
                  if (a.opt) {
                  }
                }
                // parseExpr@37004
                // push@64
              }
              // parseExpr@37004
              EFunction({args: <none>(alloc_array([missing expr], 0)), expr: this.parseExpr(f.expr), name: name, ret: this.parseType(f.ret, e.pos)});
            } else {
              null;
            };
          } else {
            null;
          };
        };
      case 12:
        el = e.expr.0;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // parseExpr@37004
          // push@64
        }
        ed = EBlock(<none>(alloc_array([missing expr], 0)));
      case 13:
        ed = if (e.expr.0.expr.constructorIndex == 2) {
          if (e.expr.0.expr.0.constructorIndex == 23) {
            if (e.expr.0.expr.1.expr.constructorIndex == 0) {
              if (e.expr.0.expr.1.expr.0.constructorIndex == 3) {
                var n = e.expr.0.expr.1.expr.0.0;
                var eloop = e.expr.0.expr.2;
                var eblock = e.expr.1;
                // parseExpr@37004
                // parseExpr@37004
                EFor(n, this.parseExpr(eloop), this.parseExpr(eblock));
              } else {
                null;
              };
            } else {
              null;
            };
          } else {
            null;
          };
        } else {
          null;
        };
      case 14:
        var cond = e.expr.0;
        var eif = e.expr.1;
        var eelse = e.expr.2;
        // parseExpr@37004
        // parseExpr@37004
        if (eelse == null) {
        } else {
          // parseExpr@37004
        }
        ed = EIf(this.parseExpr(cond), this.parseExpr(eif), this.parseExpr(eelse));
      case 15:
        cond = e.expr.0;
        e = e.expr.1;
        var normalWhile = e.expr.2;
        // parseExpr@37004
        // parseExpr@37004
        ed = EWhile(this.parseExpr(cond), this.parseExpr(e), normalWhile);
      case 16:
        e = e.expr.0;
        var cases = e.expr.1;
        var def = e.expr.2;
        // parseExpr@37004
        // alloc_array@333
        // <none>@334
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          if (c.expr == null) {
            // alloc_array@333
            // <none>@334
            if (c.values.length <= 0) {
            }
          }
          // parseExpr@37004
          // alloc_array@333
          // <none>@334
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              v = null;
            }
            v = c.values.array[0];
            0++;
            // parseExpr@37004
            // push@64
          }
          // push@64
        }
        if (def == null) {
        } else {
          // parseExpr@37004
        }
        ed = ESwitch(this.parseExpr(e), <none>(alloc_array([missing expr], 0)), this.parseExpr(def));
      case 18:
        e = e.expr.0;
        if (e == null) {
        } else {
          // parseExpr@37004
        }
        ed = EReturn(this.parseExpr(e));
      case 19:
        ed = [unknown enum variant];
      case 20:
        ed = [unknown enum variant];
      case 25:
        cond = e.expr.0;
        eif = e.expr.1;
        eelse = e.expr.2;
        // parseExpr@37004
        // parseExpr@37004
        if (eelse == null) {
        } else {
          // parseExpr@37004
        }
        ed = EIf(this.parseExpr(cond), this.parseExpr(eif), this.parseExpr(eelse));
      case 27:
        var m = e.expr.0;
        e = e.expr.1;
        // parseExpr@37004
        e2 = this.parseExpr(e);
        ed = if (e2.expr.constructorIndex == 8) {
          vl = e2.expr.0;
          while (vl.length > 0) {
            if (vl.length <= 0) {
              v = null;
            }
            v = vl.array[0];
            0++;
            // applyMeta@37001
            this.applyMeta(m, v);
          }
          e2.expr;
        } else {
          if (m.name != null) {
            if (m.name.length == 8) {
              // string_compare@2484
            }
          }
          if (string_compare(m.name.bytes, ":extends", m.name.length) != 0) {
            if (m.name != null) {
              if (m.name.length == 7) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(m.name.bytes, ":import", m.name.length) != 0) {
            // alloc_array@333
            // <none>@334
            while (m.params.length > 0) {
              if (m.params.length <= 0) {
                e = null;
              }
              e = m.params.array[0];
              0++;
              // parseExpr@37004
              // push@64
            }
            EMeta(m.name, <none>(alloc_array([missing expr], 0)), e2);
          } else {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = e2;
            // <none>@334
            ed = ECall({expr: EIdent("extends"), pos: m.pos}, <none>(alloc_array([missing expr], 1)));
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = e2;
            // <none>@334
            ECall({expr: EIdent("import"), pos: m.pos}, <none>(alloc_array([missing expr], 1)));
          };
        };
    }
    if (ed == null) {
      // error@37000
    }
    return {expr: ed, pos: e.pos};
  }
}

static function <none>(e: other, _: other) {
  switch (reg1.expr.constructorIndex) {
    default:
      // error@37000
    case 0:
      switch (reg1.expr.0.constructorIndex) {
        default:
          // error@37000
        case 2:
          var s = reg1.expr.0.0;
          // push@64
        case 3:
          s = reg1.expr.0.0;
          // push@64
      }
    case 3:
      e = reg1.expr.0;
      var f = reg1.expr.1;
      if (e.2.length <= 0) {
      }
      e.2.array[0](e);
      // push@64
  }
}

static function <none>(e: other, _: other) {
  switch (reg1.expr.constructorIndex) {
    default:
      // error@37000
    case 0:
      switch (reg1.expr.0.constructorIndex) {
        default:
          // error@37000
        case 2:
          var s = reg1.expr.0.0;
          // push@64
        case 3:
          s = reg1.expr.0.0;
          // push@64
      }
    case 3:
      e = reg1.expr.0;
      var f = reg1.expr.1;
      if (e.2.length <= 0) {
      }
      e.2.array[0](e);
      // push@64
  }
}

static function <none>(e: other, _: other) {
  switch (reg1.expr.constructorIndex) {
    default:
      // error@37000
    case 0:
      switch (reg1.expr.0.constructorIndex) {
        default:
          // error@37000
        case 2:
          var s = reg1.expr.0.0;
          // push@64
        case 3:
          s = reg1.expr.0.0;
          // push@64
      }
    case 3:
      e = reg1.expr.0;
      var f = reg1.expr.1;
      if (e.2.length <= 0) {
      }
      e.2.array[0](e);
      // push@64
  }
}

static function <none>(e: other, _: other) {
  switch (reg1.expr.constructorIndex) {
    default:
      // error@37000
    case 0:
      switch (reg1.expr.0.constructorIndex) {
        default:
          // error@37000
        case 2:
          var s = reg1.expr.0.0;
          // push@64
        case 3:
          s = reg1.expr.0.0;
          // push@64
      }
    case 3:
      e = reg1.expr.0;
      var f = reg1.expr.1;
      if (e.2.length <= 0) {
      }
      e.2.array[0](e);
      // push@64
  }
}

static function <none>(dim: other, arr: other, _: Bool): other {
  return TRWTexture(arr, reg2, dim.0);
}

static function <none>(dim: other, arr: other, _: Bool): other {
  return TRWTexture(arr, reg2, dim.0);
}

static function <none>(d: other, arr: Bool): other {
  return TSampler(d, arr);
}

static function <none>(dim: other, arr: other, _: Bool): other {
  return TRWTexture(arr, reg2, dim.0);
}

static function <none>(dim: other, arr: other, _: Bool): other {
  return TRWTexture(arr, reg2, dim.0);
}

