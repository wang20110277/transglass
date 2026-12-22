package com.trans.glass;

import android.widget.LinearLayout;

/**
 * 仪表盘:hero 状态卡 + 设备信息 + 快捷调节(进度条)+ 今日概览。
 */
public class DashboardFragment extends BaseTabFragment {

    @Override
    protected void buildPage(LinearLayout page) {
        addHero(page, "传思眼镜 TG-1", "已连接 · 电量 82%");

        // 设备状态卡
        LinearLayout statusCard = addCard(page, null);
        addRow(statusCard, "连接状态", "已连接", COLOR_ACCENT);
        addRow(statusCard, "眼镜电量", "82%");
        addRow(statusCard, "佩戴状态", "未佩戴");
        addRow(statusCard, "信号强度", "-52 dBm");

        // 快捷调节(带进度条)
        LinearLayout quickCard = addCard(page, "快捷调节");
        addProgressRow(quickCard, "显示亮度", 60);
        addProgressRow(quickCard, "媒体音量", 40);
        addRow(quickCard, "影院模式", "关闭");
        addRow(quickCard, "勿扰模式", "关闭");

        // 今日概览
        LinearLayout todayCard = addCard(page, "今日概览");
        addRow(todayCard, "使用时长", "0 分钟");
        addRow(todayCard, "通知转发", "0 条");

        // 固件提示
        LinearLayout fwCard = addCard(page, null);
        addText(fwCard, "固件已是最新版本 (v0.9.1)", COLOR_TEXT_FAINT, 13f);
    }
}
