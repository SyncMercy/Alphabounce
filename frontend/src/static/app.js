var $hxClasses = $hxClasses || {},
  $estr = function () {
    return js.Boot.__string_rec(this, "");
  };
var DateTools = ($hxClasses["DateTools"] = function () {});
DateTools.__name__ = ["DateTools"];
DateTools.__format_get = function (d, e) {
  return (function ($this) {
    var $r;
    switch (e) {
      case "%":
        $r = "%";
        break;
      case "C":
        $r = StringTools.lpad(Std.string((d.getFullYear() / 100) | 0), "0", 2);
        break;
      case "d":
        $r = StringTools.lpad(Std.string(d.getDate()), "0", 2);
        break;
      case "D":
        $r = DateTools.__format(d, "%m/%d/%y");
        break;
      case "e":
        $r = Std.string(d.getDate());
        break;
      case "H":
      case "k":
        $r = StringTools.lpad(
          Std.string(d.getHours()),
          e == "H" ? "0" : " ",
          2
        );
        break;
      case "I":
      case "l":
        $r = (function ($this) {
          var $r;
          var hour = d.getHours() % 12;
          $r = StringTools.lpad(
            Std.string(hour == 0 ? 12 : hour),
            e == "I" ? "0" : " ",
            2
          );
          return $r;
        })($this);
        break;
      case "m":
        $r = StringTools.lpad(Std.string(d.getMonth() + 1), "0", 2);
        break;
      case "M":
        $r = StringTools.lpad(Std.string(d.getMinutes()), "0", 2);
        break;
      case "n":
        $r = "\n";
        break;
      case "p":
        $r = d.getHours() > 11 ? "PM" : "AM";
        break;
      case "r":
        $r = DateTools.__format(d, "%I:%M:%S %p");
        break;
      case "R":
        $r = DateTools.__format(d, "%H:%M");
        break;
      case "s":
        $r = Std.string((d.getTime() / 1000) | 0);
        break;
      case "S":
        $r = StringTools.lpad(Std.string(d.getSeconds()), "0", 2);
        break;
      case "t":
        $r = "\t";
        break;
      case "T":
        $r = DateTools.__format(d, "%H:%M:%S");
        break;
      case "u":
        $r = (function ($this) {
          var $r;
          var t = d.getDay();
          $r = t == 0 ? "7" : Std.string(t);
          return $r;
        })($this);
        break;
      case "w":
        $r = Std.string(d.getDay());
        break;
      case "y":
        $r = StringTools.lpad(Std.string(d.getFullYear() % 100), "0", 2);
        break;
      case "Y":
        $r = Std.string(d.getFullYear());
        break;
      default:
        $r = (function ($this) {
          var $r;
          throw "Date.format %" + e + "- not implemented yet.";
          return $r;
        })($this);
    }
    return $r;
  })(this);
};
DateTools.__format = function (d, f) {
  var r = new StringBuf();
  var p = 0;
  while (true) {
    var np = f.indexOf("%", p);
    if (np < 0) break;
    r.b += HxOverrides.substr(f, p, np - p);
    r.b += Std.string(
      DateTools.__format_get(d, HxOverrides.substr(f, np + 1, 1))
    );
    p = np + 2;
  }
  r.b += HxOverrides.substr(f, p, f.length - p);
  return r.b;
};
DateTools.format = function (d, f) {
  return DateTools.__format(d, f);
};
DateTools.delta = function (d, t) {
  return (function ($this) {
    var $r;
    var d1 = new Date();
    d1.setTime(d.getTime() + t);
    $r = d1;
    return $r;
  })(this);
};
DateTools.getMonthDays = function (d) {
  var month = d.getMonth();
  var year = d.getFullYear();
  if (month != 1) return DateTools.DAYS_OF_MONTH[month];
  var isB = (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;
  return isB ? 29 : 28;
};
DateTools.seconds = function (n) {
  return n * 1000.0;
};
DateTools.minutes = function (n) {
  return n * 60.0 * 1000.0;
};
DateTools.hours = function (n) {
  return n * 60.0 * 60.0 * 1000.0;
};
DateTools.days = function (n) {
  return n * 24.0 * 60.0 * 60.0 * 1000.0;
};
DateTools.parse = function (t) {
  var s = t / 1000;
  var m = s / 60;
  var h = m / 60;
  return {
    ms: t % 1000,
    seconds: s % 60 | 0,
    minutes: m % 60 | 0,
    hours: h % 24 | 0,
    days: (h / 24) | 0,
  };
};
DateTools.make = function (o) {
  return (
    o.ms +
    1000.0 * (o.seconds + 60.0 * (o.minutes + 60.0 * (o.hours + 24.0 * o.days)))
  );
};
var EReg = ($hxClasses["EReg"] = function (r, opt) {
  opt = opt.split("u").join("");
  this.r = new RegExp(r, opt);
});
EReg.__name__ = ["EReg"];
EReg.prototype = {
  customReplace: function (s, f) {
    var buf = new StringBuf();
    while (true) {
      if (!this.match(s)) break;
      buf.b += Std.string(this.matchedLeft());
      buf.b += Std.string(f(this));
      s = this.matchedRight();
    }
    buf.b += Std.string(s);
    return buf.b;
  },
  replace: function (s, by) {
    return s.replace(this.r, by);
  },
  split: function (s) {
    var d = "#__delim__#";
    return s.replace(this.r, d).split(d);
  },
  matchedPos: function () {
    if (this.r.m == null) throw "No string matched";
    return { pos: this.r.m.index, len: this.r.m[0].length };
  },
  matchedRight: function () {
    if (this.r.m == null) throw "No string matched";
    var sz = this.r.m.index + this.r.m[0].length;
    return this.r.s.substr(sz, this.r.s.length - sz);
  },
  matchedLeft: function () {
    if (this.r.m == null) throw "No string matched";
    return this.r.s.substr(0, this.r.m.index);
  },
  matched: function (n) {
    return this.r.m != null && n >= 0 && n < this.r.m.length
      ? this.r.m[n]
      : (function ($this) {
          var $r;
          throw "EReg::matched";
          return $r;
        })(this);
  },
  match: function (s) {
    if (this.r.global) this.r.lastIndex = 0;
    this.r.m = this.r.exec(s);
    this.r.s = s;
    return this.r.m != null;
  },
  r: null,
  __class__: EReg,
};
var Hash = ($hxClasses["Hash"] = function () {
  this.h = {};
});
Hash.__name__ = ["Hash"];
Hash.prototype = {
  toString: function () {
    var s = new StringBuf();
    s.b += "{";
    var it = this.keys();
    while (it.hasNext()) {
      var i = it.next();
      s.b += Std.string(i);
      s.b += " => ";
      s.b += Std.string(Std.string(this.get(i)));
      if (it.hasNext()) s.b += ", ";
    }
    s.b += "}";
    return s.b;
  },
  iterator: function () {
    return {
      ref: this.h,
      it: this.keys(),
      hasNext: function () {
        return this.it.hasNext();
      },
      next: function () {
        var i = this.it.next();
        return this.ref["$" + i];
      },
    };
  },
  keys: function () {
    var a = [];
    for (var key in this.h) {
      if (this.h.hasOwnProperty(key)) a.push(key.substr(1));
    }
    return HxOverrides.iter(a);
  },
  remove: function (key) {
    key = "$" + key;
    if (!this.h.hasOwnProperty(key)) return false;
    delete this.h[key];
    return true;
  },
  exists: function (key) {
    return this.h.hasOwnProperty("$" + key);
  },
  get: function (key) {
    return this.h["$" + key];
  },
  set: function (key, value) {
    this.h["$" + key] = value;
  },
  h: null,
  __class__: Hash,
};
var HxOverrides = ($hxClasses["HxOverrides"] = function () {});
HxOverrides.__name__ = ["HxOverrides"];
HxOverrides.dateStr = function (date) {
  var m = date.getMonth() + 1;
  var d = date.getDate();
  var h = date.getHours();
  var mi = date.getMinutes();
  var s = date.getSeconds();
  return (
    date.getFullYear() +
    "-" +
    (m < 10 ? "0" + m : "" + m) +
    "-" +
    (d < 10 ? "0" + d : "" + d) +
    " " +
    (h < 10 ? "0" + h : "" + h) +
    ":" +
    (mi < 10 ? "0" + mi : "" + mi) +
    ":" +
    (s < 10 ? "0" + s : "" + s)
  );
};
HxOverrides.strDate = function (s) {
  switch (s.length) {
    case 8:
      var k = s.split(":");
      var d = new Date();
      d.setTime(0);
      d.setUTCHours(k[0]);
      d.setUTCMinutes(k[1]);
      d.setUTCSeconds(k[2]);
      return d;
    case 10:
      var k = s.split("-");
      return new Date(k[0], k[1] - 1, k[2], 0, 0, 0);
    case 19:
      var k = s.split(" ");
      var y = k[0].split("-");
      var t = k[1].split(":");
      return new Date(y[0], y[1] - 1, y[2], t[0], t[1], t[2]);
    default:
      throw "Invalid date format : " + s;
  }
};
HxOverrides.cca = function (s, index) {
  var x = s.cca(index);
  if (x != x) return undefined;
  return x;
};
HxOverrides.substr = function (s, pos, len) {
  if (pos != null && pos != 0 && len != null && len < 0) return "";
  if (len == null) len = s.length;
  if (pos < 0) {
    pos = s.length + pos;
    if (pos < 0) pos = 0;
  } else if (len < 0) len = s.length + len - pos;
  return s.substr(pos, len);
};
HxOverrides.remove = function (a, obj) {
  var i = 0;
  var l = a.length;
  while (i < l) {
    if (a[i] == obj) {
      a.splice(i, 1);
      return true;
    }
    i++;
  }
  return false;
};
HxOverrides.iter = function (a) {
  return {
    cur: 0,
    arr: a,
    hasNext: function () {
      return this.cur < this.arr.length;
    },
    next: function () {
      return this.arr[this.cur++];
    },
  };
};
var IntHash = ($hxClasses["IntHash"] = function () {
  this.h = {};
});
IntHash.__name__ = ["IntHash"];
IntHash.prototype = {
  toString: function () {
    var s = new StringBuf();
    s.b += "{";
    var it = this.keys();
    while (it.hasNext()) {
      var i = it.next();
      s.b += Std.string(i);
      s.b += " => ";
      s.b += Std.string(Std.string(this.get(i)));
      if (it.hasNext()) s.b += ", ";
    }
    s.b += "}";
    return s.b;
  },
  iterator: function () {
    return {
      ref: this.h,
      it: this.keys(),
      hasNext: function () {
        return this.it.hasNext();
      },
      next: function () {
        var i = this.it.next();
        return this.ref[i];
      },
    };
  },
  keys: function () {
    var a = [];
    for (var key in this.h) {
      if (this.h.hasOwnProperty(key)) a.push(key | 0);
    }
    return HxOverrides.iter(a);
  },
  remove: function (key) {
    if (!this.h.hasOwnProperty(key)) return false;
    delete this.h[key];
    return true;
  },
  exists: function (key) {
    return this.h.hasOwnProperty(key);
  },
  get: function (key) {
    return this.h[key];
  },
  set: function (key, value) {
    this.h[key] = value;
  },
  h: null,
  __class__: IntHash,
};
var IntIter = ($hxClasses["IntIter"] = function (min, max) {
  this.min = min;
  this.max = max;
});
IntIter.__name__ = ["IntIter"];
IntIter.prototype = {
  next: function () {
    return this.min++;
  },
  hasNext: function () {
    return this.min < this.max;
  },
  max: null,
  min: null,
  __class__: IntIter,
};
var List = ($hxClasses["List"] = function () {
  this.length = 0;
});
List.__name__ = ["List"];
List.prototype = {
  map: function (f) {
    var b = new List();
    var l = this.h;
    while (l != null) {
      var v = l[0];
      l = l[1];
      b.add(f(v));
    }
    return b;
  },
  filter: function (f) {
    var l2 = new List();
    var l = this.h;
    while (l != null) {
      var v = l[0];
      l = l[1];
      if (f(v)) l2.add(v);
    }
    return l2;
  },
  join: function (sep) {
    var s = new StringBuf();
    var first = true;
    var l = this.h;
    while (l != null) {
      if (first) first = false;
      else s.b += Std.string(sep);
      s.b += Std.string(l[0]);
      l = l[1];
    }
    return s.b;
  },
  toString: function () {
    var s = new StringBuf();
    var first = true;
    var l = this.h;
    s.b += "{";
    while (l != null) {
      if (first) first = false;
      else s.b += ", ";
      s.b += Std.string(Std.string(l[0]));
      l = l[1];
    }
    s.b += "}";
    return s.b;
  },
  iterator: function () {
    return {
      h: this.h,
      hasNext: function () {
        return this.h != null;
      },
      next: function () {
        if (this.h == null) return null;
        var x = this.h[0];
        this.h = this.h[1];
        return x;
      },
    };
  },
  remove: function (v) {
    var prev = null;
    var l = this.h;
    while (l != null) {
      if (l[0] == v) {
        if (prev == null) this.h = l[1];
        else prev[1] = l[1];
        if (this.q == l) this.q = prev;
        this.length--;
        return true;
      }
      prev = l;
      l = l[1];
    }
    return false;
  },
  clear: function () {
    this.h = null;
    this.q = null;
    this.length = 0;
  },
  isEmpty: function () {
    return this.h == null;
  },
  pop: function () {
    if (this.h == null) return null;
    var x = this.h[0];
    this.h = this.h[1];
    if (this.h == null) this.q = null;
    this.length--;
    return x;
  },
  last: function () {
    return this.q == null ? null : this.q[0];
  },
  first: function () {
    return this.h == null ? null : this.h[0];
  },
  push: function (item) {
    var x = [item, this.h];
    this.h = x;
    if (this.q == null) this.q = x;
    this.length++;
  },
  add: function (item) {
    var x = [item];
    if (this.h == null) this.h = x;
    else this.q[1] = x;
    this.q = x;
    this.length++;
  },
  length: null,
  q: null,
  h: null,
  __class__: List,
};
var Reflect = ($hxClasses["Reflect"] = function () {});
Reflect.__name__ = ["Reflect"];
Reflect.hasField = function (o, field) {
  return Object.prototype.hasOwnProperty.call(o, field);
};
Reflect.field = function (o, field) {
  var v = null;
  try {
    v = o[field];
  } catch (e) {}
  return v;
};
Reflect.setField = function (o, field, value) {
  o[field] = value;
};
Reflect.getProperty = function (o, field) {
  var tmp;
  return o == null
    ? null
    : o.__properties__ && (tmp = o.__properties__["get_" + field])
    ? o[tmp]()
    : o[field];
};
Reflect.setProperty = function (o, field, value) {
  var tmp;
  if (o.__properties__ && (tmp = o.__properties__["set_" + field]))
    o[tmp](value);
  else o[field] = value;
};
Reflect.callMethod = function (o, func, args) {
  return func.apply(o, args);
};
Reflect.fields = function (o) {
  var a = [];
  if (o != null) {
    var hasOwnProperty = Object.prototype.hasOwnProperty;
    for (var f in o) {
      if (hasOwnProperty.call(o, f)) a.push(f);
    }
  }
  return a;
};
Reflect.isFunction = function (f) {
  return typeof f == "function" && !(f.__name__ || f.__ename__);
};
Reflect.compare = function (a, b) {
  return a == b ? 0 : a > b ? 1 : -1;
};
Reflect.compareMethods = function (f1, f2) {
  if (f1 == f2) return true;
  if (!Reflect.isFunction(f1) || !Reflect.isFunction(f2)) return false;
  return f1.scope == f2.scope && f1.method == f2.method && f1.method != null;
};
Reflect.isObject = function (v) {
  if (v == null) return false;
  var t = typeof v;
  return (
    t == "string" ||
    (t == "object" && !v.__enum__) ||
    (t == "function" && (v.__name__ || v.__ename__))
  );
};
Reflect.deleteField = function (o, f) {
  if (!Reflect.hasField(o, f)) return false;
  delete o[f];
  return true;
};
Reflect.copy = function (o) {
  var o2 = {};
  var _g = 0,
    _g1 = Reflect.fields(o);
  while (_g < _g1.length) {
    var f = _g1[_g];
    ++_g;
    o2[f] = Reflect.field(o, f);
  }
  return o2;
};
Reflect.makeVarArgs = function (f) {
  return function () {
    var a = Array.prototype.slice.call(arguments);
    return f(a);
  };
};
var Std = ($hxClasses["Std"] = function () {});
Std.__name__ = ["Std"];
Std["is"] = function (v, t) {
  return js.Boot.__instanceof(v, t);
};
Std.string = function (s) {
  return js.Boot.__string_rec(s, "");
};
Std["int"] = function (x) {
  return x | 0;
};
Std.parseInt = function (x) {
  var v = parseInt(x, 10);
  if (v == 0 && (HxOverrides.cca(x, 1) == 120 || HxOverrides.cca(x, 1) == 88))
    v = parseInt(x);
  if (isNaN(v)) return null;
  return v;
};
Std.parseFloat = function (x) {
  return parseFloat(x);
};
Std.random = function (x) {
  return x <= 0 ? 0 : Math.floor(Math.random() * x);
};
var StringBuf = ($hxClasses["StringBuf"] = function () {
  this.b = "";
});
StringBuf.__name__ = ["StringBuf"];
StringBuf.prototype = {
  toString: function () {
    return this.b;
  },
  addSub: function (s, pos, len) {
    this.b += HxOverrides.substr(s, pos, len);
  },
  addChar: function (c) {
    this.b += String.fromCharCode(c);
  },
  add: function (x) {
    this.b += Std.string(x);
  },
  b: null,
  __class__: StringBuf,
};
var StringTools = ($hxClasses["StringTools"] = function () {});
StringTools.__name__ = ["StringTools"];
StringTools.urlEncode = function (s) {
  return encodeURIComponent(s);
};
StringTools.urlDecode = function (s) {
  return decodeURIComponent(s.split("+").join(" "));
};
StringTools.htmlEscape = function (s, quotes) {
  s = s
    .split("&")
    .join("&amp;")
    .split("<")
    .join("&lt;")
    .split(">")
    .join("&gt;");
  return quotes ? s.split('"').join("&quot;").split("'").join("&#039;") : s;
};
StringTools.htmlUnescape = function (s) {
  return s
    .split("&gt;")
    .join(">")
    .split("&lt;")
    .join("<")
    .split("&quot;")
    .join('"')
    .split("&#039;")
    .join("'")
    .split("&amp;")
    .join("&");
};
StringTools.startsWith = function (s, start) {
  return (
    s.length >= start.length && HxOverrides.substr(s, 0, start.length) == start
  );
};
StringTools.endsWith = function (s, end) {
  var elen = end.length;
  var slen = s.length;
  return slen >= elen && HxOverrides.substr(s, slen - elen, elen) == end;
};
StringTools.isSpace = function (s, pos) {
  var c = HxOverrides.cca(s, pos);
  return (c >= 9 && c <= 13) || c == 32;
};
StringTools.ltrim = function (s) {
  var l = s.length;
  var r = 0;
  while (r < l && StringTools.isSpace(s, r)) r++;
  if (r > 0) return HxOverrides.substr(s, r, l - r);
  else return s;
};
StringTools.rtrim = function (s) {
  var l = s.length;
  var r = 0;
  while (r < l && StringTools.isSpace(s, l - r - 1)) r++;
  if (r > 0) return HxOverrides.substr(s, 0, l - r);
  else return s;
};
StringTools.trim = function (s) {
  return StringTools.ltrim(StringTools.rtrim(s));
};
StringTools.rpad = function (s, c, l) {
  var sl = s.length;
  var cl = c.length;
  while (sl < l)
    if (l - sl < cl) {
      s += HxOverrides.substr(c, 0, l - sl);
      sl = l;
    } else {
      s += c;
      sl += cl;
    }
  return s;
};
StringTools.lpad = function (s, c, l) {
  var ns = "";
  var sl = s.length;
  if (sl >= l) return s;
  var cl = c.length;
  while (sl < l)
    if (l - sl < cl) {
      ns += HxOverrides.substr(c, 0, l - sl);
      sl = l;
    } else {
      ns += c;
      sl += cl;
    }
  return ns + s;
};
StringTools.replace = function (s, sub, by) {
  return s.split(sub).join(by);
};
StringTools.hex = function (n, digits) {
  var s = "";
  var hexChars = "0123456789ABCDEF";
  do {
    s = hexChars.charAt(n & 15) + s;
    n >>>= 4;
  } while (n > 0);
  if (digits != null) while (s.length < digits) s = "0" + s;
  return s;
};
StringTools.fastCodeAt = function (s, index) {
  return s.cca(index);
};
StringTools.isEOF = function (c) {
  return c != c;
};
var ValueType = ($hxClasses["ValueType"] = {
  __ename__: ["ValueType"],
  __constructs__: [
    "TNull",
    "TInt",
    "TFloat",
    "TBool",
    "TObject",
    "TFunction",
    "TClass",
    "TEnum",
    "TUnknown",
  ],
});
ValueType.TNull = ["TNull", 0];
ValueType.TNull.toString = $estr;
ValueType.TNull.__enum__ = ValueType;
ValueType.TInt = ["TInt", 1];
ValueType.TInt.toString = $estr;
ValueType.TInt.__enum__ = ValueType;
ValueType.TFloat = ["TFloat", 2];
ValueType.TFloat.toString = $estr;
ValueType.TFloat.__enum__ = ValueType;
ValueType.TBool = ["TBool", 3];
ValueType.TBool.toString = $estr;
ValueType.TBool.__enum__ = ValueType;
ValueType.TObject = ["TObject", 4];
ValueType.TObject.toString = $estr;
ValueType.TObject.__enum__ = ValueType;
ValueType.TFunction = ["TFunction", 5];
ValueType.TFunction.toString = $estr;
ValueType.TFunction.__enum__ = ValueType;
ValueType.TClass = function (c) {
  var $x = ["TClass", 6, c];
  $x.__enum__ = ValueType;
  $x.toString = $estr;
  return $x;
};
ValueType.TEnum = function (e) {
  var $x = ["TEnum", 7, e];
  $x.__enum__ = ValueType;
  $x.toString = $estr;
  return $x;
};
ValueType.TUnknown = ["TUnknown", 8];
ValueType.TUnknown.toString = $estr;
ValueType.TUnknown.__enum__ = ValueType;
var Type = ($hxClasses["Type"] = function () {});
Type.__name__ = ["Type"];
Type.getClass = function (o) {
  if (o == null) return null;
  return o.__class__;
};
Type.getEnum = function (o) {
  if (o == null) return null;
  return o.__enum__;
};
Type.getSuperClass = function (c) {
  return c.__super__;
};
Type.getClassName = function (c) {
  var a = c.__name__;
  return a.join(".");
};
Type.getEnumName = function (e) {
  var a = e.__ename__;
  return a.join(".");
};
Type.resolveClass = function (name) {
  var cl = $hxClasses[name];
  if (cl == null || !cl.__name__) return null;
  return cl;
};
Type.resolveEnum = function (name) {
  var e = $hxClasses[name];
  if (e == null || !e.__ename__) return null;
  return e;
};
Type.createInstance = function (cl, args) {
  switch (args.length) {
    case 0:
      return new cl();
    case 1:
      return new cl(args[0]);
    case 2:
      return new cl(args[0], args[1]);
    case 3:
      return new cl(args[0], args[1], args[2]);
    case 4:
      return new cl(args[0], args[1], args[2], args[3]);
    case 5:
      return new cl(args[0], args[1], args[2], args[3], args[4]);
    case 6:
      return new cl(args[0], args[1], args[2], args[3], args[4], args[5]);
    case 7:
      return new cl(
        args[0],
        args[1],
        args[2],
        args[3],
        args[4],
        args[5],
        args[6]
      );
    case 8:
      return new cl(
        args[0],
        args[1],
        args[2],
        args[3],
        args[4],
        args[5],
        args[6],
        args[7]
      );
    default:
      throw "Too many arguments";
  }
  return null;
};
Type.createEmptyInstance = function (cl) {
  function empty() {}
  empty.prototype = cl.prototype;
  return new empty();
};
Type.createEnum = function (e, constr, params) {
  var f = Reflect.field(e, constr);
  if (f == null) throw "No such constructor " + constr;
  if (Reflect.isFunction(f)) {
    if (params == null) throw "Constructor " + constr + " need parameters";
    return f.apply(e, params);
  }
  if (params != null && params.length != 0)
    throw "Constructor " + constr + " does not need parameters";
  return f;
};
Type.createEnumIndex = function (e, index, params) {
  var c = e.__constructs__[index];
  if (c == null) throw index + " is not a valid enum constructor index";
  return Type.createEnum(e, c, params);
};
Type.getInstanceFields = function (c) {
  var a = [];
  for (var i in c.prototype) a.push(i);
  HxOverrides.remove(a, "__class__");
  HxOverrides.remove(a, "__properties__");
  return a;
};
Type.getClassFields = function (c) {
  var a = Reflect.fields(c);
  HxOverrides.remove(a, "__name__");
  HxOverrides.remove(a, "__interfaces__");
  HxOverrides.remove(a, "__properties__");
  HxOverrides.remove(a, "__super__");
  HxOverrides.remove(a, "prototype");
  return a;
};
Type.getEnumConstructs = function (e) {
  var a = e.__constructs__;
  return a.slice();
};
Type["typeof"] = function (v) {
  switch (typeof v) {
    case "boolean":
      return ValueType.TBool;
    case "string":
      return ValueType.TClass(String);
    case "number":
      if (Math.ceil(v) == v % 2147483648.0) return ValueType.TInt;
      return ValueType.TFloat;
    case "object":
      if (v == null) return ValueType.TNull;
      var e = v.__enum__;
      if (e != null) return ValueType.TEnum(e);
      var c = v.__class__;
      if (c != null) return ValueType.TClass(c);
      return ValueType.TObject;
    case "function":
      if (v.__name__ || v.__ename__) return ValueType.TObject;
      return ValueType.TFunction;
    case "undefined":
      return ValueType.TNull;
    default:
      return ValueType.TUnknown;
  }
};
Type.enumEq = function (a, b) {
  if (a == b) return true;
  try {
    if (a[0] != b[0]) return false;
    var _g1 = 2,
      _g = a.length;
    while (_g1 < _g) {
      var i = _g1++;
      if (!Type.enumEq(a[i], b[i])) return false;
    }
    var e = a.__enum__;
    if (e != b.__enum__ || e == null) return false;
  } catch (e) {
    return false;
  }
  return true;
};
Type.enumConstructor = function (e) {
  return e[0];
};
Type.enumParameters = function (e) {
  return e.slice(2);
};
Type.enumIndex = function (e) {
  return e[1];
};
Type.allEnums = function (e) {
  var all = [];
  var cst = e.__constructs__;
  var _g = 0;
  while (_g < cst.length) {
    var c = cst[_g];
    ++_g;
    var v = Reflect.field(e, c);
    if (!Reflect.isFunction(v)) all.push(v);
  }
  return all;
};
var Xml = ($hxClasses["Xml"] = function () {});
Xml.__name__ = ["Xml"];
Xml.Element = null;
Xml.PCData = null;
Xml.CData = null;
Xml.Comment = null;
Xml.DocType = null;
Xml.Prolog = null;
Xml.Document = null;
Xml.parse = function (str) {
  return haxe.xml.Parser.parse(str);
};
Xml.createElement = function (name) {
  var r = new Xml();
  r.nodeType = Xml.Element;
  r._children = new Array();
  r._attributes = new Hash();
  r.set_nodeName(name);
  return r;
};
Xml.createPCData = function (data) {
  var r = new Xml();
  r.nodeType = Xml.PCData;
  r.set_nodeValue(data);
  return r;
};
Xml.createCData = function (data) {
  var r = new Xml();
  r.nodeType = Xml.CData;
  r.set_nodeValue(data);
  return r;
};
Xml.createComment = function (data) {
  var r = new Xml();
  r.nodeType = Xml.Comment;
  r.set_nodeValue(data);
  return r;
};
Xml.createDocType = function (data) {
  var r = new Xml();
  r.nodeType = Xml.DocType;
  r.set_nodeValue(data);
  return r;
};
Xml.createProlog = function (data) {
  var r = new Xml();
  r.nodeType = Xml.Prolog;
  r.set_nodeValue(data);
  return r;
};
Xml.createDocument = function () {
  var r = new Xml();
  r.nodeType = Xml.Document;
  r._children = new Array();
  return r;
};
Xml.prototype = {
  toString: function () {
    if (this.nodeType == Xml.PCData) return this._nodeValue;
    if (this.nodeType == Xml.CData)
      return "<![CDATA[" + this._nodeValue + "]]>";
    if (this.nodeType == Xml.Comment) return "<!--" + this._nodeValue + "-->";
    if (this.nodeType == Xml.DocType)
      return "<!DOCTYPE " + this._nodeValue + ">";
    if (this.nodeType == Xml.Prolog) return "<?" + this._nodeValue + "?>";
    var s = new StringBuf();
    if (this.nodeType == Xml.Element) {
      s.b += "<";
      s.b += Std.string(this._nodeName);
      var $it0 = this._attributes.keys();
      while ($it0.hasNext()) {
        var k = $it0.next();
        s.b += " ";
        s.b += Std.string(k);
        s.b += '="';
        s.b += Std.string(this._attributes.get(k));
        s.b += '"';
      }
      if (this._children.length == 0) {
        s.b += "/>";
        return s.b;
      }
      s.b += ">";
    }
    var $it1 = this.iterator();
    while ($it1.hasNext()) {
      var x = $it1.next();
      s.b += Std.string(x.toString());
    }
    if (this.nodeType == Xml.Element) {
      s.b += "</";
      s.b += Std.string(this._nodeName);
      s.b += ">";
    }
    return s.b;
  },
  insertChild: function (x, pos) {
    if (this._children == null) throw "bad nodetype";
    if (x._parent != null) HxOverrides.remove(x._parent._children, x);
    x._parent = this;
    this._children.splice(pos, 0, x);
  },
  removeChild: function (x) {
    if (this._children == null) throw "bad nodetype";
    var b = HxOverrides.remove(this._children, x);
    if (b) x._parent = null;
    return b;
  },
  addChild: function (x) {
    if (this._children == null) throw "bad nodetype";
    if (x._parent != null) HxOverrides.remove(x._parent._children, x);
    x._parent = this;
    this._children.push(x);
  },
  firstElement: function () {
    if (this._children == null) throw "bad nodetype";
    var cur = 0;
    var l = this._children.length;
    while (cur < l) {
      var n = this._children[cur];
      if (n.nodeType == Xml.Element) return n;
      cur++;
    }
    return null;
  },
  firstChild: function () {
    if (this._children == null) throw "bad nodetype";
    return this._children[0];
  },
  elementsNamed: function (name) {
    if (this._children == null) throw "bad nodetype";
    return {
      cur: 0,
      x: this._children,
      hasNext: function () {
        var k = this.cur;
        var l = this.x.length;
        while (k < l) {
          var n = this.x[k];
          if (n.nodeType == Xml.Element && n._nodeName == name) break;
          k++;
        }
        this.cur = k;
        return k < l;
      },
      next: function () {
        var k = this.cur;
        var l = this.x.length;
        while (k < l) {
          var n = this.x[k];
          k++;
          if (n.nodeType == Xml.Element && n._nodeName == name) {
            this.cur = k;
            return n;
          }
        }
        return null;
      },
    };
  },
  elements: function () {
    if (this._children == null) throw "bad nodetype";
    return {
      cur: 0,
      x: this._children,
      hasNext: function () {
        var k = this.cur;
        var l = this.x.length;
        while (k < l) {
          if (this.x[k].nodeType == Xml.Element) break;
          k += 1;
        }
        this.cur = k;
        return k < l;
      },
      next: function () {
        var k = this.cur;
        var l = this.x.length;
        while (k < l) {
          var n = this.x[k];
          k += 1;
          if (n.nodeType == Xml.Element) {
            this.cur = k;
            return n;
          }
        }
        return null;
      },
    };
  },
  iterator: function () {
    if (this._children == null) throw "bad nodetype";
    return {
      cur: 0,
      x: this._children,
      hasNext: function () {
        return this.cur < this.x.length;
      },
      next: function () {
        return this.x[this.cur++];
      },
    };
  },
  attributes: function () {
    if (this.nodeType != Xml.Element) throw "bad nodeType";
    return this._attributes.keys();
  },
  exists: function (att) {
    if (this.nodeType != Xml.Element) throw "bad nodeType";
    return this._attributes.exists(att);
  },
  remove: function (att) {
    if (this.nodeType != Xml.Element) throw "bad nodeType";
    this._attributes.remove(att);
  },
  set: function (att, value) {
    if (this.nodeType != Xml.Element) throw "bad nodeType";
    this._attributes.set(att, value);
  },
  get: function (att) {
    if (this.nodeType != Xml.Element) throw "bad nodeType";
    return this._attributes.get(att);
  },
  get_parent: function () {
    return this._parent;
  },
  set_nodeValue: function (v) {
    if (this.nodeType == Xml.Element || this.nodeType == Xml.Document)
      throw "bad nodeType";
    return (this._nodeValue = v);
  },
  get_nodeValue: function () {
    if (this.nodeType == Xml.Element || this.nodeType == Xml.Document)
      throw "bad nodeType";
    return this._nodeValue;
  },
  set_nodeName: function (n) {
    if (this.nodeType != Xml.Element) throw "bad nodeType";
    return (this._nodeName = n);
  },
  get_nodeName: function () {
    if (this.nodeType != Xml.Element) throw "bad nodeType";
    return this._nodeName;
  },
  _parent: null,
  _children: null,
  _attributes: null,
  _nodeValue: null,
  _nodeName: null,
  parent: null,
  nodeType: null,
  __class__: Xml,
  __properties__: {
    set_nodeName: "set_nodeName",
    get_nodeName: "get_nodeName",
    set_nodeValue: "set_nodeValue",
    get_nodeValue: "get_nodeValue",
    get_parent: "get_parent",
  },
};
var haxe = haxe || {};
haxe.Http = $hxClasses["haxe.Http"] = function (url) {
  this.url = url;
  this.headers = new Hash();
  this.params = new Hash();
  this.async = true;
};
haxe.Http.__name__ = ["haxe", "Http"];
haxe.Http.requestUrl = function (url) {
  var h = new haxe.Http(url);
  h.async = false;
  var r = null;
  h.onData = function (d) {
    r = d;
  };
  h.onError = function (e) {
    throw e;
  };
  h.request(false);
  return r;
};
haxe.Http.prototype = {
  onStatus: function (status) {},
  onError: function (msg) {},
  onData: function (data) {},
  request: function (post) {
    var me = this;
    var r = new js.XMLHttpRequest();
    var onreadystatechange = function () {
      if (r.readyState != 4) return;
      var s = (function ($this) {
        var $r;
        try {
          $r = r.status;
        } catch (e) {
          $r = null;
        }
        return $r;
      })(this);
      if (s == undefined) s = null;
      if (s != null) me.onStatus(s);
      if (s != null && s >= 200 && s < 400) me.onData(r.responseText);
      else
        switch (s) {
          case null:
          case undefined:
            me.onError("Failed to connect or resolve host");
            break;
          case 12029:
            me.onError("Failed to connect to host");
            break;
          case 12007:
            me.onError("Unknown host");
            break;
          default:
            me.onError("Http Error #" + r.status);
        }
    };
    if (this.async) r.onreadystatechange = onreadystatechange;
    var uri = this.postData;
    if (uri != null) post = true;
    else {
      var $it0 = this.params.keys();
      while ($it0.hasNext()) {
        var p = $it0.next();
        if (uri == null) uri = "";
        else uri += "&";
        uri +=
          StringTools.urlEncode(p) +
          "=" +
          StringTools.urlEncode(this.params.get(p));
      }
    }
    try {
      if (post) r.open("POST", this.url, this.async);
      else if (uri != null) {
        var question = this.url.split("?").length <= 1;
        r.open("GET", this.url + (question ? "?" : "&") + uri, this.async);
        uri = null;
      } else r.open("GET", this.url, this.async);
    } catch (e) {
      this.onError(e.toString());
      return;
    }
    if (
      this.headers.get("Content-Type") == null &&
      post &&
      this.postData == null
    )
      r.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    var $it1 = this.headers.keys();
    while ($it1.hasNext()) {
      var h = $it1.next();
      r.setRequestHeader(h, this.headers.get(h));
    }
    r.send(uri);
    if (!this.async) onreadystatechange();
  },
  setPostData: function (data) {
    this.postData = data;
  },
  setParameter: function (param, value) {
    this.params.set(param, value);
  },
  setHeader: function (header, value) {
    this.headers.set(header, value);
  },
  params: null,
  headers: null,
  postData: null,
  async: null,
  url: null,
  __class__: haxe.Http,
};
haxe.Serializer = $hxClasses["haxe.Serializer"] = function () {
  this.buf = new StringBuf();
  this.cache = new Array();
  this.useCache = haxe.Serializer.USE_CACHE;
  this.useEnumIndex = haxe.Serializer.USE_ENUM_INDEX;
  this.shash = new Hash();
  this.scount = 0;
};
haxe.Serializer.__name__ = ["haxe", "Serializer"];
haxe.Serializer.run = function (v) {
  var s = new haxe.Serializer();
  s.serialize(v);
  return s.toString();
};
haxe.Serializer.prototype = {
  serializeException: function (e) {
    this.buf.b += "x";
    this.serialize(e);
  },
  serialize: function (v) {
    var $e = Type["typeof"](v);
    switch ($e[1]) {
      case 0:
        this.buf.b += "n";
        break;
      case 1:
        if (v == 0) {
          this.buf.b += "z";
          return;
        }
        this.buf.b += "i";
        this.buf.b += Std.string(v);
        break;
      case 2:
        if (Math.isNaN(v)) this.buf.b += "k";
        else if (!Math.isFinite(v)) this.buf.b += Std.string(v < 0 ? "m" : "p");
        else {
          this.buf.b += "d";
          this.buf.b += Std.string(v);
        }
        break;
      case 3:
        this.buf.b += Std.string(v ? "t" : "f");
        break;
      case 6:
        var c = $e[2];
        if (c == String) {
          this.serializeString(v);
          return;
        }
        if (this.useCache && this.serializeRef(v)) return;
        switch (c) {
          case Array:
            var ucount = 0;
            this.buf.b += "a";
            var l = v.length;
            var _g = 0;
            while (_g < l) {
              var i = _g++;
              if (v[i] == null) ucount++;
              else {
                if (ucount > 0) {
                  if (ucount == 1) this.buf.b += "n";
                  else {
                    this.buf.b += "u";
                    this.buf.b += Std.string(ucount);
                  }
                  ucount = 0;
                }
                this.serialize(v[i]);
              }
            }
            if (ucount > 0) {
              if (ucount == 1) this.buf.b += "n";
              else {
                this.buf.b += "u";
                this.buf.b += Std.string(ucount);
              }
            }
            this.buf.b += "h";
            break;
          case List:
            this.buf.b += "l";
            var v1 = v;
            var $it0 = v1.iterator();
            while ($it0.hasNext()) {
              var i = $it0.next();
              this.serialize(i);
            }
            this.buf.b += "h";
            break;
          case Date:
            var d = v;
            this.buf.b += "v";
            this.buf.b += Std.string(HxOverrides.dateStr(d));
            break;
          case Hash:
            this.buf.b += "b";
            var v1 = v;
            var $it1 = v1.keys();
            while ($it1.hasNext()) {
              var k = $it1.next();
              this.serializeString(k);
              this.serialize(v1.get(k));
            }
            this.buf.b += "h";
            break;
          case IntHash:
            this.buf.b += "q";
            var v1 = v;
            var $it2 = v1.keys();
            while ($it2.hasNext()) {
              var k = $it2.next();
              this.buf.b += ":";
              this.buf.b += Std.string(k);
              this.serialize(v1.get(k));
            }
            this.buf.b += "h";
            break;
          case haxe.io.Bytes:
            var v1 = v;
            var i = 0;
            var max = v1.length - 2;
            var charsBuf = new StringBuf();
            var b64 = haxe.Serializer.BASE64;
            while (i < max) {
              var b1 = v1.b[i++];
              var b2 = v1.b[i++];
              var b3 = v1.b[i++];
              charsBuf.b += Std.string(b64.charAt(b1 >> 2));
              charsBuf.b += Std.string(
                b64.charAt(((b1 << 4) | (b2 >> 4)) & 63)
              );
              charsBuf.b += Std.string(
                b64.charAt(((b2 << 2) | (b3 >> 6)) & 63)
              );
              charsBuf.b += Std.string(b64.charAt(b3 & 63));
            }
            if (i == max) {
              var b1 = v1.b[i++];
              var b2 = v1.b[i++];
              charsBuf.b += Std.string(b64.charAt(b1 >> 2));
              charsBuf.b += Std.string(
                b64.charAt(((b1 << 4) | (b2 >> 4)) & 63)
              );
              charsBuf.b += Std.string(b64.charAt((b2 << 2) & 63));
            } else if (i == max + 1) {
              var b1 = v1.b[i++];
              charsBuf.b += Std.string(b64.charAt(b1 >> 2));
              charsBuf.b += Std.string(b64.charAt((b1 << 4) & 63));
            }
            var chars = charsBuf.b;
            this.buf.b += "s";
            this.buf.b += Std.string(chars.length);
            this.buf.b += ":";
            this.buf.b += Std.string(chars);
            break;
          default:
            this.cache.pop();
            if (v.hxSerialize != null) {
              this.buf.b += "C";
              this.serializeString(Type.getClassName(c));
              this.cache.push(v);
              v.hxSerialize(this);
              this.buf.b += "g";
            } else {
              this.buf.b += "c";
              this.serializeString(Type.getClassName(c));
              this.cache.push(v);
              this.serializeFields(v);
            }
        }
        break;
      case 4:
        if (this.useCache && this.serializeRef(v)) return;
        this.buf.b += "o";
        this.serializeFields(v);
        break;
      case 7:
        var e = $e[2];
        if (this.useCache && this.serializeRef(v)) return;
        this.cache.pop();
        this.buf.b += Std.string(this.useEnumIndex ? "j" : "w");
        this.serializeString(Type.getEnumName(e));
        if (this.useEnumIndex) {
          this.buf.b += ":";
          this.buf.b += Std.string(v[1]);
        } else this.serializeString(v[0]);
        this.buf.b += ":";
        var l = v.length;
        this.buf.b += Std.string(l - 2);
        var _g = 2;
        while (_g < l) {
          var i = _g++;
          this.serialize(v[i]);
        }
        this.cache.push(v);
        break;
      case 5:
        throw "Cannot serialize function";
        break;
      default:
        throw "Cannot serialize " + Std.string(v);
    }
  },
  serializeFields: function (v) {
    var _g = 0,
      _g1 = Reflect.fields(v);
    while (_g < _g1.length) {
      var f = _g1[_g];
      ++_g;
      this.serializeString(f);
      this.serialize(Reflect.field(v, f));
    }
    this.buf.b += "g";
  },
  serializeRef: function (v) {
    var vt = typeof v;
    var _g1 = 0,
      _g = this.cache.length;
    while (_g1 < _g) {
      var i = _g1++;
      var ci = this.cache[i];
      if (typeof ci == vt && ci == v) {
        this.buf.b += "r";
        this.buf.b += Std.string(i);
        return true;
      }
    }
    this.cache.push(v);
    return false;
  },
  serializeString: function (s) {
    var x = this.shash.get(s);
    if (x != null) {
      this.buf.b += "R";
      this.buf.b += Std.string(x);
      return;
    }
    this.shash.set(s, this.scount++);
    this.buf.b += "y";
    s = StringTools.urlEncode(s);
    this.buf.b += Std.string(s.length);
    this.buf.b += ":";
    this.buf.b += Std.string(s);
  },
  toString: function () {
    return this.buf.b;
  },
  useEnumIndex: null,
  useCache: null,
  scount: null,
  shash: null,
  cache: null,
  buf: null,
  __class__: haxe.Serializer,
};
haxe.Unserializer = $hxClasses["haxe.Unserializer"] = function (buf) {
  this.buf = buf;
  this.length = buf.length;
  this.pos = 0;
  this.scache = new Array();
  this.cache = new Array();
  var r = haxe.Unserializer.DEFAULT_RESOLVER;
  if (r == null) {
    r = Type;
    haxe.Unserializer.DEFAULT_RESOLVER = r;
  }
  this.setResolver(r);
};
haxe.Unserializer.__name__ = ["haxe", "Unserializer"];
haxe.Unserializer.initCodes = function () {
  var codes = new Array();
  var _g1 = 0,
    _g = haxe.Unserializer.BASE64.length;
  while (_g1 < _g) {
    var i = _g1++;
    codes[haxe.Unserializer.BASE64.cca(i)] = i;
  }
  return codes;
};
haxe.Unserializer.run = function (v) {
  return new haxe.Unserializer(v).unserialize();
};
haxe.Unserializer.prototype = {
  unserialize: function () {
    switch (this.buf.cca(this.pos++)) {
      case 110:
        return null;
      case 116:
        return true;
      case 102:
        return false;
      case 122:
        return 0;
      case 105:
        return this.readDigits();
      case 100:
        var p1 = this.pos;
        while (true) {
          var c = this.buf.cca(this.pos);
          if ((c >= 43 && c < 58) || c == 101 || c == 69) this.pos++;
          else break;
        }
        return Std.parseFloat(HxOverrides.substr(this.buf, p1, this.pos - p1));
      case 121:
        var len = this.readDigits();
        if (this.buf.cca(this.pos++) != 58 || this.length - this.pos < len)
          throw "Invalid string length";
        var s = HxOverrides.substr(this.buf, this.pos, len);
        this.pos += len;
        s = StringTools.urlDecode(s);
        this.scache.push(s);
        return s;
      case 107:
        return Math.NaN;
      case 109:
        return Math.NEGATIVE_INFINITY;
      case 112:
        return Math.POSITIVE_INFINITY;
      case 97:
        var buf = this.buf;
        var a = new Array();
        this.cache.push(a);
        while (true) {
          var c = this.buf.cca(this.pos);
          if (c == 104) {
            this.pos++;
            break;
          }
          if (c == 117) {
            this.pos++;
            var n = this.readDigits();
            a[a.length + n - 1] = null;
          } else a.push(this.unserialize());
        }
        return a;
      case 111:
        var o = {};
        this.cache.push(o);
        this.unserializeObject(o);
        return o;
      case 114:
        var n = this.readDigits();
        if (n < 0 || n >= this.cache.length) throw "Invalid reference";
        return this.cache[n];
      case 82:
        var n = this.readDigits();
        if (n < 0 || n >= this.scache.length) throw "Invalid string reference";
        return this.scache[n];
      case 120:
        throw this.unserialize();
        break;
      case 99:
        var name = this.unserialize();
        var cl = this.resolver.resolveClass(name);
        if (cl == null) throw "Class not found " + name;
        var o = Type.createEmptyInstance(cl);
        this.cache.push(o);
        this.unserializeObject(o);
        return o;
      case 119:
        var name = this.unserialize();
        var edecl = this.resolver.resolveEnum(name);
        if (edecl == null) throw "Enum not found " + name;
        var e = this.unserializeEnum(edecl, this.unserialize());
        this.cache.push(e);
        return e;
      case 106:
        var name = this.unserialize();
        var edecl = this.resolver.resolveEnum(name);
        if (edecl == null) throw "Enum not found " + name;
        this.pos++;
        var index = this.readDigits();
        var tag = Type.getEnumConstructs(edecl)[index];
        if (tag == null) throw "Unknown enum index " + name + "@" + index;
        var e = this.unserializeEnum(edecl, tag);
        this.cache.push(e);
        return e;
      case 108:
        var l = new List();
        this.cache.push(l);
        var buf = this.buf;
        while (this.buf.cca(this.pos) != 104) l.add(this.unserialize());
        this.pos++;
        return l;
      case 98:
        var h = new Hash();
        this.cache.push(h);
        var buf = this.buf;
        while (this.buf.cca(this.pos) != 104) {
          var s = this.unserialize();
          h.set(s, this.unserialize());
        }
        this.pos++;
        return h;
      case 113:
        var h = new IntHash();
        this.cache.push(h);
        var buf = this.buf;
        var c = this.buf.cca(this.pos++);
        while (c == 58) {
          var i = this.readDigits();
          h.set(i, this.unserialize());
          c = this.buf.cca(this.pos++);
        }
        if (c != 104) throw "Invalid IntHash format";
        return h;
      case 118:
        var d = HxOverrides.strDate(HxOverrides.substr(this.buf, this.pos, 19));
        this.cache.push(d);
        this.pos += 19;
        return d;
      case 115:
        var len = this.readDigits();
        var buf = this.buf;
        if (this.buf.cca(this.pos++) != 58 || this.length - this.pos < len)
          throw "Invalid bytes length";
        var codes = haxe.Unserializer.CODES;
        if (codes == null) {
          codes = haxe.Unserializer.initCodes();
          haxe.Unserializer.CODES = codes;
        }
        var i = this.pos;
        var rest = len & 3;
        var size = (len >> 2) * 3 + (rest >= 2 ? rest - 1 : 0);
        var max = i + (len - rest);
        var bytes = haxe.io.Bytes.alloc(size);
        var bpos = 0;
        while (i < max) {
          var c1 = codes[buf.cca(i++)];
          var c2 = codes[buf.cca(i++)];
          bytes.b[bpos++] = ((c1 << 2) | (c2 >> 4)) & 255;
          var c3 = codes[buf.cca(i++)];
          bytes.b[bpos++] = ((c2 << 4) | (c3 >> 2)) & 255;
          var c4 = codes[buf.cca(i++)];
          bytes.b[bpos++] = ((c3 << 6) | c4) & 255;
        }
        if (rest >= 2) {
          var c1 = codes[buf.cca(i++)];
          var c2 = codes[buf.cca(i++)];
          bytes.b[bpos++] = ((c1 << 2) | (c2 >> 4)) & 255;
          if (rest == 3) {
            var c3 = codes[buf.cca(i++)];
            bytes.b[bpos++] = ((c2 << 4) | (c3 >> 2)) & 255;
          }
        }
        this.pos += len;
        this.cache.push(bytes);
        return bytes;
      case 67:
        var name = this.unserialize();
        var cl = this.resolver.resolveClass(name);
        if (cl == null) throw "Class not found " + name;
        var o = Type.createEmptyInstance(cl);
        this.cache.push(o);
        o.hxUnserialize(this);
        if (this.buf.cca(this.pos++) != 103) throw "Invalid custom data";
        return o;
      default:
    }
    this.pos--;
    throw (
      "Invalid char " + this.buf.charAt(this.pos) + " at position " + this.pos
    );
  },
  unserializeEnum: function (edecl, tag) {
    if (this.buf.cca(this.pos++) != 58) throw "Invalid enum format";
    var nargs = this.readDigits();
    if (nargs == 0) return Type.createEnum(edecl, tag);
    var args = new Array();
    while (nargs-- > 0) args.push(this.unserialize());
    return Type.createEnum(edecl, tag, args);
  },
  unserializeObject: function (o) {
    while (true) {
      if (this.pos >= this.length) throw "Invalid object";
      if (this.buf.cca(this.pos) == 103) break;
      var k = this.unserialize();
      if (!js.Boot.__instanceof(k, String)) throw "Invalid object key";
      var v = this.unserialize();
      o[k] = v;
    }
    this.pos++;
  },
  readDigits: function () {
    var k = 0;
    var s = false;
    var fpos = this.pos;
    while (true) {
      var c = this.buf.cca(this.pos);
      if (c != c) break;
      if (c == 45) {
        if (this.pos != fpos) break;
        s = true;
        this.pos++;
        continue;
      }
      if (c < 48 || c > 57) break;
      k = k * 10 + (c - 48);
      this.pos++;
    }
    if (s) k *= -1;
    return k;
  },
  get: function (p) {
    return this.buf.cca(p);
  },
  getResolver: function () {
    return this.resolver;
  },
  setResolver: function (r) {
    if (r == null)
      this.resolver = {
        resolveClass: function (_) {
          return null;
        },
        resolveEnum: function (_) {
          return null;
        },
      };
    else this.resolver = r;
  },
  resolver: null,
  scache: null,
  cache: null,
  length: null,
  pos: null,
  buf: null,
  __class__: haxe.Unserializer,
};
if (!haxe.io) haxe.io = {};
haxe.io.Bytes = $hxClasses["haxe.io.Bytes"] = function (length, b) {
  this.length = length;
  this.b = b;
};
haxe.io.Bytes.__name__ = ["haxe", "io", "Bytes"];
haxe.io.Bytes.alloc = function (length) {
  var a = new Array();
  var _g = 0;
  while (_g < length) {
    var i = _g++;
    a.push(0);
  }
  return new haxe.io.Bytes(length, a);
};
haxe.io.Bytes.ofString = function (s) {
  var a = new Array();
  var _g1 = 0,
    _g = s.length;
  while (_g1 < _g) {
    var i = _g1++;
    var c = s.cca(i);
    if (c <= 127) a.push(c);
    else if (c <= 2047) {
      a.push(192 | (c >> 6));
      a.push(128 | (c & 63));
    } else if (c <= 65535) {
      a.push(224 | (c >> 12));
      a.push(128 | ((c >> 6) & 63));
      a.push(128 | (c & 63));
    } else {
      a.push(240 | (c >> 18));
      a.push(128 | ((c >> 12) & 63));
      a.push(128 | ((c >> 6) & 63));
      a.push(128 | (c & 63));
    }
  }
  return new haxe.io.Bytes(a.length, a);
};
haxe.io.Bytes.ofData = function (b) {
  return new haxe.io.Bytes(b.length, b);
};
haxe.io.Bytes.fastGet = function (b, pos) {
  return b[pos];
};
haxe.io.Bytes.prototype = {
  getData: function () {
    return this.b;
  },
  toHex: function () {
    var s = new StringBuf();
    var chars = [];
    var str = "0123456789abcdef";
    var _g1 = 0,
      _g = str.length;
    while (_g1 < _g) {
      var i = _g1++;
      chars.push(HxOverrides.cca(str, i));
    }
    var _g1 = 0,
      _g = this.length;
    while (_g1 < _g) {
      var i = _g1++;
      var c = this.b[i];
      s.b += String.fromCharCode(chars[c >> 4]);
      s.b += String.fromCharCode(chars[c & 15]);
    }
    return s.b;
  },
  toString: function () {
    return this.readString(0, this.length);
  },
  readString: function (pos, len) {
    if (pos < 0 || len < 0 || pos + len > this.length)
      throw haxe.io.Error.OutsideBounds;
    var s = "";
    var b = this.b;
    var fcc = String.fromCharCode;
    var i = pos;
    var max = pos + len;
    while (i < max) {
      var c = b[i++];
      if (c < 128) {
        if (c == 0) break;
        s += fcc(c);
      } else if (c < 224) s += fcc(((c & 63) << 6) | (b[i++] & 127));
      else if (c < 240) {
        var c2 = b[i++];
        s += fcc(((c & 31) << 12) | ((c2 & 127) << 6) | (b[i++] & 127));
      } else {
        var c2 = b[i++];
        var c3 = b[i++];
        s += fcc(
          ((c & 15) << 18) |
            ((c2 & 127) << 12) |
            ((c3 << 6) & 127) |
            (b[i++] & 127)
        );
      }
    }
    return s;
  },
  compare: function (other) {
    var b1 = this.b;
    var b2 = other.b;
    var len = this.length < other.length ? this.length : other.length;
    var _g = 0;
    while (_g < len) {
      var i = _g++;
      if (b1[i] != b2[i]) return b1[i] - b2[i];
    }
    return this.length - other.length;
  },
  sub: function (pos, len) {
    if (pos < 0 || len < 0 || pos + len > this.length)
      throw haxe.io.Error.OutsideBounds;
    return new haxe.io.Bytes(len, this.b.slice(pos, pos + len));
  },
  blit: function (pos, src, srcpos, len) {
    if (
      pos < 0 ||
      srcpos < 0 ||
      len < 0 ||
      pos + len > this.length ||
      srcpos + len > src.length
    )
      throw haxe.io.Error.OutsideBounds;
    var b1 = this.b;
    var b2 = src.b;
    if (b1 == b2 && pos > srcpos) {
      var i = len;
      while (i > 0) {
        i--;
        b1[i + pos] = b2[i + srcpos];
      }
      return;
    }
    var _g = 0;
    while (_g < len) {
      var i = _g++;
      b1[i + pos] = b2[i + srcpos];
    }
  },
  set: function (pos, v) {
    this.b[pos] = v & 255;
  },
  get: function (pos) {
    return this.b[pos];
  },
  b: null,
  length: null,
  __class__: haxe.io.Bytes,
};
haxe.io.Error = $hxClasses["haxe.io.Error"] = {
  __ename__: ["haxe", "io", "Error"],
  __constructs__: ["Blocked", "Overflow", "OutsideBounds", "Custom"],
};
haxe.io.Error.Blocked = ["Blocked", 0];
haxe.io.Error.Blocked.toString = $estr;
haxe.io.Error.Blocked.__enum__ = haxe.io.Error;
haxe.io.Error.Overflow = ["Overflow", 1];
haxe.io.Error.Overflow.toString = $estr;
haxe.io.Error.Overflow.__enum__ = haxe.io.Error;
haxe.io.Error.OutsideBounds = ["OutsideBounds", 2];
haxe.io.Error.OutsideBounds.toString = $estr;
haxe.io.Error.OutsideBounds.__enum__ = haxe.io.Error;
haxe.io.Error.Custom = function (e) {
  var $x = ["Custom", 3, e];
  $x.__enum__ = haxe.io.Error;
  $x.toString = $estr;
  return $x;
};
if (!haxe.remoting) haxe.remoting = {};
haxe.remoting.Connection = $hxClasses["haxe.remoting.Connection"] =
  function () {};
haxe.remoting.Connection.__name__ = ["haxe", "remoting", "Connection"];
haxe.remoting.Connection.prototype = {
  call: null,
  resolve: null,
  __class__: haxe.remoting.Connection,
};
haxe.remoting.Context = $hxClasses["haxe.remoting.Context"] = function () {
  this.objects = new Hash();
};
haxe.remoting.Context.__name__ = ["haxe", "remoting", "Context"];
haxe.remoting.Context.share = function (name, obj) {
  var ctx = new haxe.remoting.Context();
  ctx.addObject(name, obj);
  return ctx;
};
haxe.remoting.Context.prototype = {
  call: function (path, params) {
    if (path.length < 2) throw "Invalid path '" + path.join(".") + "'";
    var inf = this.objects.get(path[0]);
    if (inf == null) throw "No such object " + path[0];
    var o = inf.obj;
    var m = Reflect.field(o, path[1]);
    if (path.length > 2) {
      if (!inf.rec) throw "Can't access " + path.join(".");
      var _g1 = 2,
        _g = path.length;
      while (_g1 < _g) {
        var i = _g1++;
        o = m;
        m = Reflect.field(o, path[i]);
      }
    }
    if (!Reflect.isFunction(m)) throw "No such method " + path.join(".");
    return m.apply(o, params);
  },
  addObject: function (name, obj, recursive) {
    this.objects.set(name, { obj: obj, rec: recursive });
  },
  objects: null,
  __class__: haxe.remoting.Context,
};
haxe.remoting.ExternalConnection = $hxClasses[
  "haxe.remoting.ExternalConnection"
] = function (data, path) {
  this.__data = data;
  this.__path = path;
};
haxe.remoting.ExternalConnection.__name__ = [
  "haxe",
  "remoting",
  "ExternalConnection",
];
haxe.remoting.ExternalConnection.__interfaces__ = [haxe.remoting.Connection];
haxe.remoting.ExternalConnection.escapeString = function (s) {
  return s;
};
haxe.remoting.ExternalConnection.doCall = function (name, path, params) {
  try {
    var cnx = haxe.remoting.ExternalConnection.connections.get(name);
    if (cnx == null) throw "Unknown connection : " + name;
    if (cnx.__data.ctx == null)
      throw "No context shared for the connection " + name;
    var params1 = new haxe.Unserializer(params).unserialize();
    var ret = cnx.__data.ctx.call(path.split("."), params1);
    var s = new haxe.Serializer();
    s.serialize(ret);
    return s.toString() + "#";
  } catch (e) {
    var s = new haxe.Serializer();
    s.serializeException(e);
    return s.toString();
  }
};
haxe.remoting.ExternalConnection.flashConnect = function (
  name,
  flashObjectID,
  ctx
) {
  var cnx = new haxe.remoting.ExternalConnection(
    { ctx: ctx, name: name, flash: flashObjectID },
    []
  );
  haxe.remoting.ExternalConnection.connections.set(name, cnx);
  return cnx;
};
haxe.remoting.ExternalConnection.prototype = {
  call: function (params) {
    var s = new haxe.Serializer();
    s.serialize(params);
    var params1 = s.toString();
    var data = null;
    var fobj = window.document[this.__data.flash];
    if (fobj == null) fobj = window.document.getElementById(this.__data.flash);
    if (fobj == null)
      throw "Could not find flash object '" + this.__data.flash + "'";
    try {
      data = fobj.externalRemotingCall(
        this.__data.name,
        this.__path.join("."),
        params1
      );
    } catch (e) {}
    if (data == null) {
      var domain, pageDomain;
      try {
        domain = fobj.src.split("/")[2];
        pageDomain = js.Lib.window.location.host;
      } catch (e) {
        domain = null;
        pageDomain = null;
      }
      if (domain != pageDomain)
        throw (
          "ExternalConnection call failure : SWF need allowDomain('" +
          pageDomain +
          "')"
        );
      throw (
        "Call failure : ExternalConnection is not " + "initialized in Flash"
      );
    }
    return new haxe.Unserializer(data).unserialize();
  },
  close: function () {
    haxe.remoting.ExternalConnection.connections.remove(this.__data.name);
  },
  resolve: function (field) {
    var e = new haxe.remoting.ExternalConnection(
      this.__data,
      this.__path.slice()
    );
    e.__path.push(field);
    return e;
  },
  __path: null,
  __data: null,
  __class__: haxe.remoting.ExternalConnection,
};
if (!haxe.xml) haxe.xml = {};
haxe.xml.Parser = $hxClasses["haxe.xml.Parser"] = function () {};
haxe.xml.Parser.__name__ = ["haxe", "xml", "Parser"];
haxe.xml.Parser.parse = function (str) {
  var doc = Xml.createDocument();
  haxe.xml.Parser.doParse(str, 0, doc);
  return doc;
};
haxe.xml.Parser.doParse = function (str, p, parent) {
  if (p == null) p = 0;
  var xml = null;
  var state = 1;
  var next = 1;
  var aname = null;
  var start = 0;
  var nsubs = 0;
  var nbrackets = 0;
  var c = str.cca(p);
  while (!(c != c)) {
    switch (state) {
      case 0:
        switch (c) {
          case 10:
          case 13:
          case 9:
          case 32:
            break;
          default:
            state = next;
            continue;
        }
        break;
      case 1:
        switch (c) {
          case 60:
            state = 0;
            next = 2;
            break;
          default:
            start = p;
            state = 13;
            continue;
        }
        break;
      case 13:
        if (c == 60) {
          var child = Xml.createPCData(
            HxOverrides.substr(str, start, p - start)
          );
          parent.addChild(child);
          nsubs++;
          state = 0;
          next = 2;
        }
        break;
      case 17:
        if (c == 93 && str.cca(p + 1) == 93 && str.cca(p + 2) == 62) {
          var child = Xml.createCData(
            HxOverrides.substr(str, start, p - start)
          );
          parent.addChild(child);
          nsubs++;
          p += 2;
          state = 1;
        }
        break;
      case 2:
        switch (c) {
          case 33:
            if (str.cca(p + 1) == 91) {
              p += 2;
              if (HxOverrides.substr(str, p, 6).toUpperCase() != "CDATA[")
                throw "Expected <![CDATA[";
              p += 5;
              state = 17;
              start = p + 1;
            } else if (str.cca(p + 1) == 68 || str.cca(p + 1) == 100) {
              if (HxOverrides.substr(str, p + 2, 6).toUpperCase() != "OCTYPE")
                throw "Expected <!DOCTYPE";
              p += 8;
              state = 16;
              start = p + 1;
            } else if (str.cca(p + 1) != 45 || str.cca(p + 2) != 45)
              throw "Expected <!--";
            else {
              p += 2;
              state = 15;
              start = p + 1;
            }
            break;
          case 63:
            state = 14;
            start = p;
            break;
          case 47:
            if (parent == null) throw "Expected node name";
            start = p + 1;
            state = 0;
            next = 10;
            break;
          default:
            state = 3;
            start = p;
            continue;
        }
        break;
      case 3:
        if (
          !(
            (c >= 97 && c <= 122) ||
            (c >= 65 && c <= 90) ||
            (c >= 48 && c <= 57) ||
            c == 58 ||
            c == 46 ||
            c == 95 ||
            c == 45
          )
        ) {
          if (p == start) throw "Expected node name";
          xml = Xml.createElement(HxOverrides.substr(str, start, p - start));
          parent.addChild(xml);
          state = 0;
          next = 4;
          continue;
        }
        break;
      case 4:
        switch (c) {
          case 47:
            state = 11;
            nsubs++;
            break;
          case 62:
            state = 9;
            nsubs++;
            break;
          default:
            state = 5;
            start = p;
            continue;
        }
        break;
      case 5:
        if (
          !(
            (c >= 97 && c <= 122) ||
            (c >= 65 && c <= 90) ||
            (c >= 48 && c <= 57) ||
            c == 58 ||
            c == 46 ||
            c == 95 ||
            c == 45
          )
        ) {
          var tmp;
          if (start == p) throw "Expected attribute name";
          tmp = HxOverrides.substr(str, start, p - start);
          aname = tmp;
          if (xml.exists(aname)) throw "Duplicate attribute";
          state = 0;
          next = 6;
          continue;
        }
        break;
      case 6:
        switch (c) {
          case 61:
            state = 0;
            next = 7;
            break;
          default:
            throw "Expected =";
        }
        break;
      case 7:
        switch (c) {
          case 34:
          case 39:
            state = 8;
            start = p;
            break;
          default:
            throw 'Expected "';
        }
        break;
      case 8:
        if (c == str.cca(start)) {
          var val = HxOverrides.substr(str, start + 1, p - start - 1);
          xml.set(aname, val);
          state = 0;
          next = 4;
        }
        break;
      case 9:
        p = haxe.xml.Parser.doParse(str, p, xml);
        start = p;
        state = 1;
        break;
      case 11:
        switch (c) {
          case 62:
            state = 1;
            break;
          default:
            throw "Expected >";
        }
        break;
      case 12:
        switch (c) {
          case 62:
            if (nsubs == 0) parent.addChild(Xml.createPCData(""));
            return p;
          default:
            throw "Expected >";
        }
        break;
      case 10:
        if (
          !(
            (c >= 97 && c <= 122) ||
            (c >= 65 && c <= 90) ||
            (c >= 48 && c <= 57) ||
            c == 58 ||
            c == 46 ||
            c == 95 ||
            c == 45
          )
        ) {
          if (start == p) throw "Expected node name";
          var v = HxOverrides.substr(str, start, p - start);
          if (v != parent.get_nodeName())
            throw "Expected </" + parent.get_nodeName() + ">";
          state = 0;
          next = 12;
          continue;
        }
        break;
      case 15:
        if (c == 45 && str.cca(p + 1) == 45 && str.cca(p + 2) == 62) {
          parent.addChild(
            Xml.createComment(HxOverrides.substr(str, start, p - start))
          );
          p += 2;
          state = 1;
        }
        break;
      case 16:
        if (c == 91) nbrackets++;
        else if (c == 93) nbrackets--;
        else if (c == 62 && nbrackets == 0) {
          parent.addChild(
            Xml.createDocType(HxOverrides.substr(str, start, p - start))
          );
          state = 1;
        }
        break;
      case 14:
        if (c == 63 && str.cca(p + 1) == 62) {
          p++;
          var str1 = HxOverrides.substr(str, start + 1, p - start - 2);
          parent.addChild(Xml.createProlog(str1));
          state = 1;
        }
        break;
    }
    c = str.cca(++p);
  }
  if (state == 1) {
    start = p;
    state = 13;
  }
  if (state == 13) {
    if (p != start || nsubs == 0)
      parent.addChild(
        Xml.createPCData(HxOverrides.substr(str, start, p - start))
      );
    return p;
  }
  throw "Unexpected end";
};
haxe.xml.Parser.isValidChar = function (c) {
  return (
    (c >= 97 && c <= 122) ||
    (c >= 65 && c <= 90) ||
    (c >= 48 && c <= 57) ||
    c == 58 ||
    c == 46 ||
    c == 95 ||
    c == 45
  );
};
var js = js || {};
js.App = $hxClasses["js.App"] = function () {};
js.App.__name__ = ["js", "App"];
js.App.update = function (refreshInventory) {
  var s = js.Lib.document.getElementById("statusBar");
  if (s == null) {
    try {
      js.Lib.window.parent.js.App.update(refreshInventory);
    } catch (e) {}
    return false;
  }
  var req = new haxe.Http("/user/data.xml");
  req.onData = function (str) {
    var x = Xml.parse(str).firstElement();
    var $it0 = x.attributes();
    while ($it0.hasNext()) {
      var att = $it0.next();
      var elem = js.Lib.document.getElementById(att);
      if (elem != null) elem.innerHTML = x.get(att);
    }
    var iframe = js.Lib.document.getElementById("iframe");
    if (x.get("readMission") != null) iframe.src = "/user/missions";
    else if (
      refreshInventory == true &&
      js.App.iframeLocation == "/user/" + js.App.userId
    )
      iframe.src = "/user/" + js.App.userId;
    s.innerHTML = x.firstChild().get_nodeValue();
  };
  req.request(false);
  return false;
};
js.App.updateGameAfterBank = function (caps) {
  var s = js.Lib.document.getElementById("statusBar");
  if (s == null) {
    try {
      js.Lib.window.parent.js.App.updateGameAfterBank(caps);
    } catch (e) {}
    return;
  }
  try {
    js.App.cnx.resolve("_Js").resolve("_updateCapsules").call([caps]);
  } catch (e) {}
};
js.App.addMineral = function (x) {
  var div = js.Lib.document.getElementById("mineral");
  if (div == null) return;
  var val = Std.parseInt(div.innerHTML);
  val += x;
  div.innerHTML = Std.string(val);
};
js.App.load = function (url, id) {
  var dat = haxe.Http.requestUrl(url);
  js.Lib.document.getElementById(id).innerHTML = dat;
  return false;
};
js.App.loadForm = function (form, id) {
  var h = new Hash();
  var l = form.elements;
  var _g1 = 0,
    _g = l.length;
  while (_g1 < _g) {
    var i = _g1++;
    var e = l[i];
    if (e.name == null || e.name == "") continue;
    if ((e.type != "checkbox" && e.type != "radio") || e.checked)
      h.set(e.name, e.value);
  }
  var r = new haxe.Http(form.action);
  var $it0 = h.keys();
  while ($it0.hasNext()) {
    var k = $it0.next();
    r.setParameter(k, h.get(k));
  }
  var dat = null;
  r.onData = function (d) {
    form.onsubmit = function (e) {
      return js.App.loadForm(form, id);
    };
    dat = d;
  };
  r.onError = function (e) {
    throw e;
  };
  r.async = false;
  form.onsubmit = function (e) {
    return false;
  };
  r.request(true);
  js.Lib.document.getElementById(id).innerHTML = dat;
  if (dat.indexOf('id="bankAck"') != -1) {
    js.App.update();
    var reg = new EReg('caps="([0-9]+)"', "");
    if (reg.match(dat))
      js.App.updateGameAfterBank(Std.parseInt(reg.matched(1)));
  }
  return false;
};
js.App.toggleVisibility = function (id) {
  var x = js.Lib.document.getElementById(id);
  if (x.style.display == "none") x.style.display = "block";
  else x.style.display = "none";
  return false;
};
js.App.position = function (e) {
  var x = 0,
    y = 0;
  while (e != null) {
    x += e.offsetLeft;
    y += e.offsetTop;
    e = e.offsetParent;
  }
  return { x: x, y: y };
};
js.App.attachEvent = function (elem, evtName, func) {
  if (elem.addEventListener != null)
    elem.addEventListener(evtName, func, false);
  else if (elem.attachEvent != null) elem.attachEvent("on" + evtName, func);
  else {
    evtName = "on" + evtName;
    elem[evtName] = func;
  }
};
js.App.initMouse = function () {
  var doc = js.Lib.document;
  var iframe = doc.getElementById("iframe");
  var flash = doc.getElementById("game");
  var body = doc.body;
  js.App.attachEvent(body, "mousedown", function (e) {
    try {
      js.App.cnx.resolve("_Js").resolve("_onMouseDown").call([]);
    } catch (e1) {}
  });
  js.App.attachEvent(body, "mouseup", function (e) {
    try {
      js.App.cnx.resolve("_Js").resolve("_onMouseUp").call([]);
    } catch (e1) {}
  });
  body.mouseMoved = function (e, inIframe) {
    if (e == null) e = js.Lib.window.event;
    if (e == null) return;
    var posx = null;
    var posy = null;
    if (e.pageX || e.pageY) {
      posx = e.pageX;
      posy = e.pageY;
    } else if (e.clientX || e.clientY) {
      posx = e.clientX + doc.body.scrollLeft + doc.documentElement.scrollLeft;
      posy = e.clientY + doc.body.scrollTop + doc.documentElement.scrollTop;
    }
    if (inIframe == true) {
      var ipos = js.App.position(iframe);
      posx += ipos.x;
      posy += ipos.y;
    }
    var p = js.App.position(flash);
    posx -= p.x;
    posy -= p.y;
    try {
      js.App.cnx.resolve("_Js").resolve("_updateMouse").call([posx, posy]);
    } catch (e1) {}
  };
  js.App.attachEvent(body, "mousemove", function (evt) {
    body.mouseMoved(evt, false);
  });
};
js.App.enterPlay = function() {
  let game = document.querySelector("#swf_game");
  game.style.cursor = "none";
}
js.App.endPlay = function() {
  let game = document.querySelector("#swf_game");
  game.style.cursor = "unset";
}
js.App.log = function (str) {
  js.Lib.document.getElementById("log").innerHTML = str;
};
js.App.main = function () {
  mt.js.Tip.yOffset = -44;
  mt.js.Tip.xOffset = 10;
};
js.Boot = $hxClasses["js.Boot"] = function () {};
js.Boot.__name__ = ["js", "Boot"];
js.Boot.__unhtml = function (s) {
  return s
    .split("&")
    .join("&amp;")
    .split("<")
    .join("&lt;")
    .split(">")
    .join("&gt;");
};
js.Boot.__trace = function (v, i) {
  var msg = i != null ? i.fileName + ":" + i.lineNumber + ": " : "";
  msg += js.Boot.__string_rec(v, "");
  var d;
  if (
    typeof document != "undefined" &&
    (d = document.getElementById("haxe:trace")) != null
  )
    d.innerHTML += js.Boot.__unhtml(msg) + "<br/>";
  else if (typeof console != "undefined" && console.log != null)
    console.log(msg);
};
js.Boot.__clear_trace = function () {
  var d = document.getElementById("haxe:trace");
  if (d != null) d.innerHTML = "";
};
js.Boot.isClass = function (o) {
  return o.__name__;
};
js.Boot.isEnum = function (e) {
  return e.__ename__;
};
js.Boot.getClass = function (o) {
  return o.__class__;
};
js.Boot.__string_rec = function (o, s) {
  if (o == null) return "null";
  if (s.length >= 5) return "<...>";
  var t = typeof o;
  if (t == "function" && (o.__name__ || o.__ename__)) t = "object";
  switch (t) {
    case "object":
      if (o instanceof Array) {
        if (o.__enum__) {
          if (o.length == 2) return o[0];
          var str = o[0] + "(";
          s += "\t";
          var _g1 = 2,
            _g = o.length;
          while (_g1 < _g) {
            var i = _g1++;
            if (i != 2) str += "," + js.Boot.__string_rec(o[i], s);
            else str += js.Boot.__string_rec(o[i], s);
          }
          return str + ")";
        }
        var l = o.length;
        var i;
        var str = "[";
        s += "\t";
        var _g = 0;
        while (_g < l) {
          var i1 = _g++;
          str += (i1 > 0 ? "," : "") + js.Boot.__string_rec(o[i1], s);
        }
        str += "]";
        return str;
      }
      var tostr;
      try {
        tostr = o.toString;
      } catch (e) {
        return "???";
      }
      if (tostr != null && tostr != Object.toString) {
        var s2 = o.toString();
        if (s2 != "[object Object]") return s2;
      }
      var k = null;
      var str = "{\n";
      s += "\t";
      var hasp = o.hasOwnProperty != null;
      for (var k in o) {
        if (hasp && !o.hasOwnProperty(k)) {
          continue;
        }
        if (
          k == "prototype" ||
          k == "__class__" ||
          k == "__super__" ||
          k == "__interfaces__" ||
          k == "__properties__"
        ) {
          continue;
        }
        if (str.length != 2) str += ", \n";
        str += s + k + " : " + js.Boot.__string_rec(o[k], s);
      }
      s = s.substring(1);
      str += "\n" + s + "}";
      return str;
    case "function":
      return "<function>";
    case "string":
      return o;
    default:
      return String(o);
  }
};
js.Boot.__interfLoop = function (cc, cl) {
  if (cc == null) return false;
  if (cc == cl) return true;
  var intf = cc.__interfaces__;
  if (intf != null) {
    var _g1 = 0,
      _g = intf.length;
    while (_g1 < _g) {
      var i = _g1++;
      var i1 = intf[i];
      if (i1 == cl || js.Boot.__interfLoop(i1, cl)) return true;
    }
  }
  return js.Boot.__interfLoop(cc.__super__, cl);
};
js.Boot.__instanceof = function (o, cl) {
  try {
    if (o instanceof cl) {
      if (cl == Array) return o.__enum__ == null;
      return true;
    }
    if (js.Boot.__interfLoop(o.__class__, cl)) return true;
  } catch (e) {
    if (cl == null) return false;
  }
  switch (cl) {
    case Int:
      return Math.ceil(o % 2147483648.0) === o;
    case Float:
      return typeof o == "number";
    case Bool:
      return o === true || o === false;
    case String:
      return typeof o == "string";
    case Dynamic:
      return true;
    default:
      if (o == null) return false;
      if (cl == Class && o.__name__ != null) return true;
      else null;
      if (cl == Enum && o.__ename__ != null) return true;
      else null;
      return o.__enum__ == cl;
  }
};
js.Boot.__cast = function (o, t) {
  if (js.Boot.__instanceof(o, t)) return o;
  else throw "Cannot cast " + Std.string(o) + " to " + Std.string(t);
};
js.Cookie = $hxClasses["js.Cookie"] = function () {};
js.Cookie.__name__ = ["js", "Cookie"];
js.Cookie.NEVER = null;
js.Cookie.cookies = null;
js.Cookie.getCookies = function () {
  if (js.Cookie.cookies == null) js.Cookie.load();
  return js.Cookie.cookies;
};
js.Cookie.get = function (key) {
  if (js.Cookie.cookies == null) js.Cookie.load();
  return js.Cookie.cookies.get(key);
};
js.Cookie.set = function (key, value, expires) {
  if (js.Cookie.cookies == null) js.Cookie.load();
  js.Cookie.cookies.set(key, value);
  if (expires == null)
    js.Lib.document.cookie = key + "=" + (escape(value) + "; path=/");
  else
    js.Lib.document.cookie =
      key +
      "=" +
      (escape(value) + "; expires=" + (expires.toGMTString() + "; path=/"));
};
js.Cookie.del = function (key) {
  if (js.Cookie.cookies == null) js.Cookie.load();
  js.Cookie.set(
    key,
    null,
    (function ($this) {
      var $r;
      var d = new Date();
      d.setTime(new Date().getTime() - 86400000);
      $r = d;
      return $r;
    })(this)
  );
};
js.Cookie.load = function () {
  js.Cookie.NEVER = (function ($this) {
    var $r;
    var d = new Date();
    d.setTime(new Date().getTime() + 432000000 * 1000);
    $r = d;
    return $r;
  })(this);
  js.Cookie.cookies = new Hash();
  var cookiesString = js.Lib.document.cookie.split(";");
  var _g = 0;
  while (_g < cookiesString.length) {
    var cstr = cookiesString[_g];
    ++_g;
    var p = cstr.indexOf("=");
    if (p == -1) continue;
    var n = StringTools.trim(HxOverrides.substr(cstr, 0, p));
    p++;
    var v = unescape(HxOverrides.substr(cstr, p, null));
    js.Cookie.cookies.set(n, v);
  }
};
js.Lib = $hxClasses["js.Lib"] = function () {};
js.Lib.__name__ = ["js", "Lib"];
js.Lib.document = null;
js.Lib.window = null;
js.Lib.debug = function () {
  debugger;
};
js.Lib.alert = function (v) {
  alert(js.Boot.__string_rec(v, ""));
};
js.Lib.eval = function (code) {
  return eval(code);
};
js.Lib.setErrorHandler = function (f) {
  js.Lib.onerror = f;
};
var mt = mt || {};
if (!mt.js) mt.js = {};
mt.js.Tip = $hxClasses["mt.js.Tip"] = function () {};
mt.js.Tip.__name__ = ["mt", "js", "Tip"];
mt.js.Tip.lastRef = null;
mt.js.Tip.placeRef = null;
mt.js.Tip.initialized = null;
mt.js.Tip.tooltip = null;
mt.js.Tip.tooltipContent = null;
mt.js.Tip.mousePos = null;
mt.js.Tip.onHide = null;
mt.js.Tip.excludeList = null;
mt.js.Tip.show = function (refObj, contentHTML, cName, pRef) {
  mt.js.Tip.init();
  if (mt.js.Tip.tooltip == null) {
    mt.js.Tip.tooltip = js.Lib.document.getElementById(mt.js.Tip.tooltipId);
    if (mt.js.Tip.tooltip == null) {
      mt.js.Tip.tooltip = js.Lib.document.createElement("div");
      mt.js.Tip.tooltip.id = mt.js.Tip.tooltipId;
      js.Lib.document.body.insertBefore(
        mt.js.Tip.tooltip,
        js.Lib.document.body.firstChild
      );
    }
    mt.js.Tip.tooltip.style.top = "-1000px";
    mt.js.Tip.tooltip.style.position = "absolute";
    mt.js.Tip.tooltip.style.zIndex = mt.js.Tip.tipZIndex;
  }
  if (mt.js.Tip.tooltipContent == null) {
    mt.js.Tip.tooltipContent = js.Lib.document.getElementById(
      mt.js.Tip.tooltipContentId
    );
    if (mt.js.Tip.tooltipContent == null) {
      mt.js.Tip.tooltipContent = js.Lib.document.createElement("div");
      mt.js.Tip.tooltipContent.id = mt.js.Tip.tooltipContentId;
      mt.js.Tip.tooltip.appendChild(mt.js.Tip.tooltipContent);
    }
  }
  if (pRef == null) pRef = false;
  mt.js.Tip.placeRef = pRef;
  if (cName == null) mt.js.Tip.tooltip.className = mt.js.Tip.defaultClass;
  else mt.js.Tip.tooltip.className = cName;
  if (mt.js.Tip.lastRef != null && mt.js.Tip.onHide != null) {
    mt.js.Tip.onHide();
    mt.js.Tip.onHide = null;
  }
  mt.js.Tip.lastRef = refObj;
  mt.js.Tip.tooltipContent.innerHTML = contentHTML;
  if (mt.js.Tip.placeRef) mt.js.Tip.placeTooltipRef();
  else mt.js.Tip.placeTooltip();
};
mt.js.Tip.exclude = function (id) {
  var e = js.Lib.document.getElementById(id);
  if (e == null) throw id + " not found";
  if (mt.js.Tip.excludeList == null) mt.js.Tip.excludeList = new List();
  mt.js.Tip.excludeList.add(e);
};
mt.js.Tip.placeTooltip = function () {
  if (mt.js.Tip.mousePos == null) return;
  var tts = mt.js.Tip.elementSize(mt.js.Tip.tooltip);
  var w = mt.js.Tip.windowSize();
  var top = 0;
  var left = 0;
  left = mt.js.Tip.mousePos.x + mt.js.Tip.xOffset;
  top = mt.js.Tip.mousePos.y + mt.js.Tip.yOffset;
  if (top + tts.height > w.height - 2 + w.scrollTop) {
    if (mt.js.Tip.mousePos.y - tts.height > 5 + w.scrollTop)
      top = mt.js.Tip.mousePos.y - tts.height - 5;
    else top = w.height - 2 + w.scrollTop - tts.height;
  }
  if (left + tts.width > w.width - 22 + w.scrollLeft) {
    if (mt.js.Tip.mousePos.x - tts.width > 5 + w.scrollLeft)
      left = mt.js.Tip.mousePos.x - tts.width - 5;
    else left = w.width - 22 + w.scrollLeft - tts.width;
  }
  if (top < 0) top = 0;
  if (left < 0) left = 0;
  if (mt.js.Tip.excludeList != null) {
    var $it0 = mt.js.Tip.excludeList.iterator();
    while ($it0.hasNext()) {
      var e = $it0.next();
      var s = mt.js.Tip.elementSize(e);
      if (
        left > s.x + s.width ||
        left + tts.width < s.x ||
        top > s.y + s.height ||
        top + tts.height < s.y
      )
        continue;
      var dx1 = left - (s.x + s.width);
      var dx2 = left + tts.width - s.x;
      var dx = Math.abs(dx1) > Math.abs(dx2) ? dx2 : dx1;
      var dy1 = top - (s.y + s.height);
      var dy2 = top + tts.height - s.y;
      var dy = Math.abs(dy1) > Math.abs(dy2) ? dy2 : dy1;
      var cx = left + tts.width / 2 - mt.js.Tip.mousePos.x;
      var cy = top + tts.height / 2 - mt.js.Tip.mousePos.y;
      if ((cx - dx) * (cx - dx) + cy * cy > cx * cx + (cy - dy) * (cy - dy))
        top -= dy;
      else left -= dx;
    }
  }
  mt.js.Tip.tooltip.style.left = left + "px";
  mt.js.Tip.tooltip.style.top = top + "px";
};
mt.js.Tip.placeTooltipRef = function () {
  var o = mt.js.Tip.elementSize(mt.js.Tip.lastRef);
  var tts = mt.js.Tip.elementSize(mt.js.Tip.tooltip);
  if (o.width <= 0) mt.js.Tip.tooltip.style.left = o.x + "px";
  else
    mt.js.Tip.tooltip.style.left = o.x - tts.width * 0.5 + o.width * 0.5 + "px";
  mt.js.Tip.tooltip.style.top =
    o.y + Math.max(mt.js.Tip.minOffsetY, o.height) + "px";
};
mt.js.Tip.showTip = function (refObj, title, contentBase) {
  contentBase = "<p>" + contentBase + "</p>";
  mt.js.Tip.show(
    refObj,
    '<div class="title">' + title + "</div>" + contentBase
  );
};
mt.js.Tip.hide = function () {
  if (mt.js.Tip.lastRef == null) return;
  mt.js.Tip.lastRef = null;
  if (mt.js.Tip.onHide != null) {
    mt.js.Tip.onHide();
    mt.js.Tip.onHide = null;
  }
  mt.js.Tip.tooltip.style.top = "-1000px";
  mt.js.Tip.tooltip.style.width = "";
};
mt.js.Tip.clean = function () {
  if (mt.js.Tip.lastRef == null) return;
  if (mt.js.Tip.lastRef.parentNode == null) return mt.js.Tip.hide();
  if (mt.js.Tip.lastRef.id != null && mt.js.Tip.lastRef.id != "") {
    if (
      js.Lib.document.getElementById(mt.js.Tip.lastRef.id) != mt.js.Tip.lastRef
    )
      return mt.js.Tip.hide();
  }
  return;
};
mt.js.Tip.elementSize = function (o) {
  var ret = { x: 0, y: 0, width: o.clientWidth, height: o.clientHeight };
  var p = o;
  while (p != null) {
    if (p.offsetParent != null) {
      ret.x += p.offsetLeft - p.scrollLeft;
      ret.y += p.offsetTop - p.scrollTop;
    } else {
      ret.x += p.offsetLeft;
      ret.y += p.offsetTop;
    }
    p = p.offsetParent;
  }
  return ret;
};
mt.js.Tip.windowSize = function () {
  var ret = {
    x: 0,
    y: 0,
    width: js.Lib.window.innerWidth,
    height: js.Lib.window.innerHeight,
    scrollLeft:
      js.Lib.document.body.scrollLeft +
      js.Lib.document.documentElement.scrollLeft,
    scrollTop:
      js.Lib.document.body.scrollTop +
      js.Lib.document.documentElement.scrollTop,
  };
  var isIE = document.all != null && window.opera == null;
  var body = isIE ? js.Lib.document.documentElement : js.Lib.document.body;
  if (ret.width == null) ret.width = body.clientWidth;
  if (ret.height == null) ret.height = body.clientHeight;
  return ret;
};
mt.js.Tip.onMouseMove = function (evt) {
  try {
    var posx = 0;
    var posy = 0;
    if (evt == null) evt = js.Lib.window.event;
    var e = evt;
    if (e.pageX || e.pageY) {
      posx = e.pageX;
      posy = e.pageY;
    } else if (e.clientX || e.clientY) {
      posx =
        e.clientX +
        js.Lib.document.body.scrollLeft +
        js.Lib.document.documentElement.scrollLeft;
      posy =
        e.clientY +
        js.Lib.document.body.scrollTop +
        js.Lib.document.documentElement.scrollTop;
    }
    mt.js.Tip.mousePos = { x: posx, y: posy };
    if (mt.js.Tip.lastRef != null && !mt.js.Tip.placeRef)
      mt.js.Tip.placeTooltip();
  } catch (e) {}
};
mt.js.Tip.trackMenu = function (elt, onOut) {
  mt.js.Tip.init();
  var ftrack = null;
  var body = js.Lib.document.body;
  ftrack = function (evt) {
    if (mt.js.Tip.mousePos == null) return;
    var size = mt.js.Tip.elementSize(elt);
    if (
      mt.js.Tip.mousePos.x < size.x ||
      mt.js.Tip.mousePos.y < size.y ||
      mt.js.Tip.mousePos.x > size.x + size.width ||
      mt.js.Tip.mousePos.y > size.y + size.height
    ) {
      if (body.attachEvent) body.detachEvent("onmousemove", ftrack);
      else body.removeEventListener("mousemove", ftrack, false);
      onOut();
    }
  };
  if (body.attachEvent) body.attachEvent("onmousemove", ftrack);
  else body.addEventListener("mousemove", ftrack, false);
};
mt.js.Tip.init = function () {
  if (mt.js.Tip.initialized) return;
  if (document.body != null) {
    mt.js.Tip.initialized = true;
    document.body.onmousemove = mt.js.Tip.onMouseMove;
  }
};
function $iterator(o) {
  if (o instanceof Array)
    return function () {
      return HxOverrides.iter(o);
    };
  return typeof o.iterator == "function" ? $bind(o, o.iterator) : o.iterator;
}
var $_;
function $bind(o, m) {
  var f = function () {
    return f.method.apply(f.scope, arguments);
  };
  f.scope = o;
  f.method = m;
  return f;
}
if (Array.prototype.indexOf)
  HxOverrides.remove = function (a, o) {
    var i = a.indexOf(o);
    if (i == -1) return false;
    a.splice(i, 1);
    return true;
  };
else null;
if (String.prototype.cca == null)
  String.prototype.cca = String.prototype.charCodeAt;
Math.__name__ = ["Math"];
Math.NaN = Number.NaN;
Math.NEGATIVE_INFINITY = Number.NEGATIVE_INFINITY;
Math.POSITIVE_INFINITY = Number.POSITIVE_INFINITY;
$hxClasses.Math = Math;
Math.isFinite = function (i) {
  return isFinite(i);
};
Math.isNaN = function (i) {
  return isNaN(i);
};
String.prototype.__class__ = $hxClasses.String = String;
String.__name__ = ["String"];
Array.prototype.__class__ = $hxClasses.Array = Array;
Array.__name__ = ["Array"];
Date.prototype.__class__ = $hxClasses.Date = Date;
Date.__name__ = ["Date"];
var Int = ($hxClasses.Int = { __name__: ["Int"] });
var Dynamic = ($hxClasses.Dynamic = { __name__: ["Dynamic"] });
var Float = ($hxClasses.Float = Number);
Float.__name__ = ["Float"];
var Bool = ($hxClasses.Bool = Boolean);
Bool.__ename__ = ["Bool"];
var Class = ($hxClasses.Class = { __name__: ["Class"] });
var Enum = {};
var Void = ($hxClasses.Void = { __ename__: ["Void"] });
Xml.Element = "element";
Xml.PCData = "pcdata";
Xml.CData = "cdata";
Xml.Comment = "comment";
Xml.DocType = "doctype";
Xml.Prolog = "prolog";
Xml.Document = "document";
if (typeof document != "undefined") js.Lib.document = document;
if (typeof window != "undefined") {
  js.Lib.window = window;
  js.Lib.window.onerror = function (msg, url, line) {
    var f = js.Lib.onerror;
    if (f == null) return false;
    return f(msg, [url + ":" + line]);
  };
}
js.XMLHttpRequest = window.XMLHttpRequest
  ? XMLHttpRequest
  : window.ActiveXObject
  ? function () {
      try {
        return new ActiveXObject("Msxml2.XMLHTTP");
      } catch (e) {
        try {
          return new ActiveXObject("Microsoft.XMLHTTP");
        } catch (e1) {
          throw "Unable to create XMLHttpRequest object.";
        }
      }
    }
  : (function ($this) {
      var $r;
      throw "Unable to create XMLHttpRequest object.";
      return $r;
    })(this);
mt.js.Tip.init();
DateTools.DAYS_OF_MONTH = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
haxe.Serializer.USE_CACHE = false;
haxe.Serializer.USE_ENUM_INDEX = false;
haxe.Serializer.BASE64 =
  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789%:";
haxe.Unserializer.DEFAULT_RESOLVER = Type;
haxe.Unserializer.BASE64 =
  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789%:";
haxe.Unserializer.CODES = null;
haxe.remoting.ExternalConnection.connections = new Hash();
js.App.ctx = (function ($this) {
  var $r;
  var x = new haxe.remoting.Context();
  x.addObject("App", js.App);
  $r = x;
  return $r;
})(this);
js.App.cnx = haxe.remoting.ExternalConnection.flashConnect(
  "fj_cx",
  "game",
  js.App.ctx
);
js.App.iframeLocation = null;
js.App.userId = null;
js.App.score = null;
js.Lib.onerror = null;
mt.js.Tip.xOffset = 3;
mt.js.Tip.yOffset = 22;
mt.js.Tip.defaultClass = "normalTip";
mt.js.Tip.tooltipId = "tooltip";
mt.js.Tip.tooltipContentId = "tooltipContent";
mt.js.Tip.minOffsetY = 23;
mt.js.Tip.tipZIndex = 10;
js.App.main();

var Alphabounce = ($hxClasses["Alphabounce"] = function () {});
Alphabounce.__name__ = ["Alphabounce"];
Alphabounce.showTab = function(name) {
    let section = document.getElementById('section');

    for (let i = 0; i < section.childElementCount; i++) {
        let currentTab = section.children[i];
        currentTab.style.display = "none";
    }

    let activeTab = document.getElementById(name);
    activeTab.style.display = "block";
}