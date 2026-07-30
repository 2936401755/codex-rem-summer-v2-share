# 夏日蕾姆 Codex 桌面宠物 v2（macOS）

这是适用于 Codex macOS 桌面端的自定义宠物资源包。

## 推荐安装方式

1. 双击 ZIP，完整解压本包。
2. 双击 `install-rem-summer.command`。
3. 如果 macOS 阻止首次运行，请按住 Control 点击该文件，选择“打开”；也可以在终端中进入解压目录后运行：

   ```bash
   bash install-rem-summer.command
   ```

4. 使用 `Command + Q` 完全退出 Codex，然后重新打开。
5. 打开“个人资料菜单 → Pets”，或进入“Settings → Pets”，选择“夏日蕾姆”。
6. 输入 `/pet`，或从命令菜单选择“Wake Pet”，唤醒浮动宠物。

安装脚本会把 `rem-summer` 复制到：

```text
${CODEX_HOME:-$HOME/.codex}/pets/rem-summer
```

如果目标目录已经存在，脚本会先在同级目录创建带时间戳的备份。

## 手动安装

在终端中执行：

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/pets"
cp -R "rem-summer" "${CODEX_HOME:-$HOME/.codex}/pets/rem-summer"
```

最终应存在：

```text
${CODEX_HOME:-$HOME/.codex}/pets/rem-summer/pet.json
${CODEX_HOME:-$HOME/.codex}/pets/rem-summer/spritesheet.webp
```

然后完全退出并重新打开 Codex，在“Settings → Pets”中选择“夏日蕾姆”。

## 包信息

- 宠物 ID：`rem-summer`
- 精灵图版本：`2`
- 精灵图尺寸：`1536 × 2288`
- 精灵图 SHA-256：
  `4344B826DA93FFF53F50705B6BE0B1FD33BAC338891C314078F9450608007468`

自定义宠物保存在本机，不会自动同步到其他设备。

## 分享说明

这是《Re:从零开始的异世界生活》角色“蕾姆”的非官方同人桌宠资源，仅建议个人、非商业使用与分享；角色及相关权利归原权利方所有。
