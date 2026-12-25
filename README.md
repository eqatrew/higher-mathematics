# 高等数学：从映射到分析学

一本使用 LaTeX（XeLaTeX + ctexbook）排版的中文高等数学笔记，内容从集合、映射与一元微积分出发，延伸到多元函数微分学、重积分、曲线曲面积分、无穷级数、微分方程、积分深化与经济应用，共 18 章。

## 成品

- [高等数学.pdf](高等数学.pdf)（476 页）

## 仓库结构

- `高等数学.tex`：主文件
- `preamble.tex`：页面、字体、颜色与宏定义
- `front/`：封面、前言、符号说明
- `sections/`：各章正文与附录
- `build.ps1` / `build-short.ps1`：编译脚本
- `编译说明.md`：内容概览与编译方法
- `更新说明.md`：版本更新记录

## 编译

推荐使用 TeX Live / TinyTeX 并运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
```

或手动使用 XeLaTeX 编译多遍。依赖项与详细说明见 [编译说明.md](编译说明.md)。

## 说明

- 仓库中的 `_build/`、LaTeX 中间文件与 `防伪说明.md` 不纳入版本管理。
- 该书为个人学习整理，不是教材的替代品。
