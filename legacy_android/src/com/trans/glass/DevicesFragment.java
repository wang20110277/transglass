package com.trans.glass;

import android.widget.LinearLayout;

/**
 * 设备页:hero + 已绑定列表 + 设备信息。
 */
public class DevicesFragment extends BaseTabFragment {

    @Override
    protected void buildPage(LinearLayout page) {
        addHero(page, "设备", "1 台眼镜已绑定");

        LinearLayout devCard = addCard(page, "传思眼镜 TG-1");
        addRow(devCard, "型号", "TransGlass TG-1");
        addRow(devCard, "序列号", "TG1-2026-000001");
        addRow(devCard, "固件版本", "v0.9.1");
        addRow(devCard, "MAC 地址", "00:11:22:33:44:55");
        addRow(devCard, "连接状态", "已连接", COLOR_ACCENT);

        LinearLayout opsCard = addCard(page, "设备操作");
        addText(opsCard, "重命名 · 解除绑定 · 固件升级", COLOR_TEXT_DIM, 13f);
        addText(opsCard, "(v0.2+ 开放)", COLOR_TEXT_FAINT, 12f);
    }
}
