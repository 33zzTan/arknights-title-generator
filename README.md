# Arknights Title Generator · 方舟标题界面生成器

把一张照片做成《明日方舟》地区标题界面的样子：冷调配色、上下压暗、地名与四行说明、金色菱形 START。纯前端，双击 `index.html` 就能用。

![demo](screenshots/demo.jpg)

## 快速开始

```bash
git clone https://github.com/33zzTan/arknights-title-generator.git
cd arknights-title-generator
# 直接双击 index.html，或起个静态服务：
npx serve .
```

不需要构建，不需要联网。字体已放在 `assets/fonts/`。

## 用法

1. 拖入一张照片（或点「示例底图」先看看效果）
2. 填地名；点右边的 ▾ 可以选 12 个内置城市，选完会连说明一起填上
3. 想调色就展开「调整图片」，想改蒙版就展开「蒙版」
4. 导出 PNG（1888×1416 或 3776×2832）

地名和说明都可以留空。左上按钮、版本号、备案号、START、适龄徽标是固定的，用来贴近原作。

## 部署

纯静态，同一份文件三种放法：

| 方式 | 做法 |
|---|---|
| **本地自用** | 双击 `index.html` 或 `启动.bat` |
| **GitHub Pages** | 推到 `main`，`.github/workflows/pages.yml` 会自动发布 |
| **Railway** | 连这个仓库，自动识别 `Dockerfile`（nginx，监听 `$PORT`）；或本地 `railway up` |
| **Netlify / Cloudflare** | 拖文件夹或 zip 上传，`netlify.toml` 已写好输出目录 |

> Railway 版只是把静态文件放进 nginx 容器，没有后端，也没有额外依赖。

## 关于复刻

- 版式参考抖音上的一张图文（明日方舟地区介绍界面），按 1888×1416 量取坐标；主要元素的位置偏差在 1–2px 内。
- 做不到完全一样：字体是开源的近似替代，原图经过视频压缩，调色也没有原始未调色照片可比对，所以颜色只是接近。
- 这是同人复刻，用于学习和自己做图。《明日方舟》及其视觉识别归上海鹰角网络所有；仓库里不含任何游戏素材或切图。
- 默认示例文案来自那张参考图，仅作对照，请替换成自己的内容。

## 城市预设

`presets/presets.js` 里维护，加一项就多一个城市：

```js
{ id: "my-city", name: "按钮名", title: "地名", desc: "140–170 字的说明" }
```

说明控制在 140–170 字，能排成四行。目前有：沈阳、北京、上海、广州、深圳、成都、杭州、西安、重庆、武汉、南京、长沙。

## 字体

- 中文：Noto Sans SC（与思源黑体同源），400 / 500 / 700
- 西文：Chakra Petch

都是 SIL OFL-1.1，可商用。授权全文见 [assets/fonts/NOTICE.md](assets/fonts/NOTICE.md)。
原作里的 Novecento、Bender 是商业字体，没有随仓库分发。

## License

代码 MIT（见 [LICENSE](LICENSE)）；字体 OFL-1.1。
