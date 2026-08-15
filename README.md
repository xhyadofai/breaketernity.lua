# breaketernity.lua

A big number library written in Lua, currently at V0.0.1.
一个用 Lua 编写的大数库，目前版本为 V0.0.1。

It's pretty garbage right now, but feel free to download it if you're curious — and maybe drop a star ⭐ if you're feeling generous.
现在还很垃圾，但如果你感兴趣的话可以下下来玩玩——顺便点个 star ⭐ 就更好了。

---

Overview / 概述

Inspired by breaketernity.js, this library represents numbers as tables with the following structure:
参考了 breaketernity.js，这个库用 table 来表示数字，结构如下：

{ layer, exponent, mantissa, sign }

Where:
其中：

layer — the layer of the number (tetration level) / 层数（指数塔层数）
exponent — the exponent (power of 10) / 指数（10 的幂次）
mantissa — the mantissa (between 1 and 10) / 底数（1 到 10 之间）
sign — either 1 or -1 / 符号（1 或 -1）

The actual value is:
实际值为：

sign × mantissa × 10^exponent × e^layer

Note / 注意：
The "actual layer" can be converted to a "display layer" for rendering, but not the other way around. They're kept separate because the author is a student and couldn't figure out how to unify them. Don't judge.
实际层可以转化成显示层用于渲染，但显示层没法转化回实际层。这两个是独立的，因为作者是个学生，他写不出来……别骂了别骂了。

---

Rendering / 渲染

We use some magical stuff (don't ask) to render these numbers into readable strings — scientific notation, tetration notation, you name it.
我们用了一些神奇的妙妙内容（别问）把这些数字渲染成可读的字符串——科学计数法、指数塔表示法，应有尽有。

---

Status / 状态

Version / 版本: 0.0.1
Stability / 稳定性: Questionable / 堪忧
Bugs / Bug: Definitely. Many. / 肯定有，而且非常多
Optimization / 优化: Not yet. / 还没做

---

Contributions / 贡献

Issues and pull requests are more than welcome.
欢迎大家提 issue 和 PR。

If you find a bug, please report it. If you fix one, even better.
如果发现了 Bug，欢迎提 issue；如果你修好了，那就更好了。

---

License / 许可证

MIT — do whatever you want with it.
MIT —— 想干嘛就干嘛。

---

Why this exists / 为什么会有这个东西

Because JavaScript has breaketernity.js, and Lua deserves one too.
因为 JavaScript 有 breaketernity.js，Lua 也应该有一个。

Also, the author had too much free time and a weird obsession with big numbers.
另外，作者闲得慌，而且对大数有种奇怪的执念。

---

Star History / Star 记录

If you star this repo, you're legally obligated to tell your friends about it.
如果你点了 star，那你就有义务告诉你的朋友们。

(Not really, but it would be nice.)
（开玩笑的，但还是点一下吧。）

---
