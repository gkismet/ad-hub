# ad-hub（已停更 / Archived）

**2026-12-13 起本仓库不再更新。** Flutter 包 `ad_hub`、广告配置和工具已经搬到团队内部 SVN 的 AdHub 目录，和 Unity 的 GK 广告框架基准放在一起，以后只在那里维护。

- 新项目：从团队 SVN 的 AdHub 用 `tools/sync_flutter.ps1` 把包拷进项目的 `packages/ad_hub`，pubspec 写 `ad_hub: { path: packages/ad_hub }`；配置用 `tools/sync_config.ps1` 拷进 `assets/adhub_config.json`。
- 老项目：如果 pubspec 里还是 `git: url: https://github.com/gkismet/ad-hub.git`，请改成上面的 path 依赖。已有的 tag（v0.3.1 ~ v0.4.2）保留，现有项目暂时照常能拉到。
- 和 iap_hub 联动去广告：`IapHub.init(..., onAdsRemoved: AdHub.setAdsRemoved)`（iap_hub 不会自动调用）。

---

**This repository is archived as of 2026-12-13.** The Flutter package `ad_hub`, its configs and tools now live in the team's internal SVN (AdHub). Existing tags (v0.3.1 – v0.4.2) are kept so current git dependencies keep resolving; new work happens only in SVN.
