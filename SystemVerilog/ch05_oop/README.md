# Chapter 5: Basic OOP

Classes, handles and objects, constructors, methods, and what happens when you copy a handle.

---

## bustxn_tb.sv: get/put vs public access

**What it shows:** a `BusTxn` class with a 4-bit `id` and a 16-bit `addr`, set two ways:
directly (`t.id = 3;`) and through methods (`t.put_id(9)`, `t.get_id()`).

**Key idea:** a get method's return type must match the property. With no return type,
a function returns only 1 bit, so `get_id()` would silently return 1 instead of 9.

**Expected output**
```
addr = 1000, id = 3
id = 9
```

**Bugs I hit and fixed**
- Wrote `a = id;` in the constructor. The left side receives the value: it must be `id = a;`.
- Wrote `t.new(...)`. A handle that points to nothing can't be followed with a dot: it's `t = new(...)`.
- Wrote `t.id(3);`. Properties are variables, so they take `=`; brackets are only for calling methods.

---

## memreq_tb.sv: handle copy

**What it shows:** a `MemReq` class built with pass-by-name arguments, changed with public
access and get/put, then shared between two handles.

**Key idea:** `u = m;` copies the *handle* (the arrow), not the object. Both now point to one
object, so changing `len` through `u` is seen through `m`. `u = new();` would build a second,
separate object instead.

**Expected output**
```
addr = a000, len = 4, rw = 1
addr = a000, len = 4, rw = 0
len = 16
len = 20
```

**Bugs I hit and fixed**
- Used property names in pass-by-name (`.len(4)`). It takes the constructor's *argument* names (`.a(4)`).
- Wrote `u = new();` to share m's object. That builds a new object; sharing is `u = m;`.
- Called `m.get_len();` on its own line. Its value was thrown away; it has to go inside `$display`.

---

## wait_and_show.sv: a task inside a class

**What it shows:** a `wait_and_show` task that waits 10 time units and then calls `display()`.

**Key idea:** as the name says, it waits and then shows. A task can have time inside it,
which a function can't: the time printed before and after the call differs by 10 units.
That's why a driver, which waits for clock edges, needs tasks.

**Expected output**
```
before : 0
addr = 0, len = 0, rw = 0
after : 10
```

**Bugs I hit and fixed**
- Compiler error *"Instantiations must have brackets (): m"*. I had declared the class as
  `Memreq` but used it as `MemReq`. SystemVerilog is case-sensitive, so `MemReq` wasn't a known
  class and the compiler read `MemReq m;` as a module instance. Fixed by spelling both the same.
- Wrote `wait_and_show.display();`. Outside the class a method is called through the handle:
  `m.wait_and_show();` (the task already calls `display()` inside itself).
