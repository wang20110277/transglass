package com.trans.glass;

import android.widget.LinearLayout;

/**
 * 内容页:hero + 使用记录时间线。
 */
public class ContentFragment extends BaseTabFragment {

    @Override
    protected void buildPage(LinearLayout page) {
        addHero(page, "内容", "使用记录与更多功能");

        LinearLayout timeline = addCard(page, "使用记录");
        addText(timeline, "暂无记录", COLOR_TEXT, 15f);
        addText(timeline, "连接眼镜后将自动同步使用记录", COLOR_TEXT_DIM, 12f);

        LinearLayout future = addCard(page, "更多内容");
        addText(future, "提词板 · 翻译语言包 · 应用市场", COLOR_TEXT_DIM, 13f);
        addText(future, "(v0.5+ 陆续开放)", COLOR_TEXT_FAINT, 12f);
    }
}
