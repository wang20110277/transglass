package com.trans.glass;

import android.app.Fragment;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * Tab 页基类:DZZ.jpg 风格 —— 纯黑背景 + 顶部绿色渐变 hero + 圆角深灰卡片。
 */
public abstract class BaseTabFragment extends Fragment {

    // —— 主题色板(与 MainActivity 一致)——
    protected static final int COLOR_BG = 0xFF000000;
    protected static final int COLOR_CARD = 0xFF171717;
    protected static final int COLOR_ACCENT = 0xFF00D200;
    protected static final int COLOR_TEXT = 0xFFF2F2F2;
    protected static final int COLOR_TEXT_DIM = 0xFF8A8A8A;
    protected static final int COLOR_TEXT_FAINT = 0xFF555555;
    protected static final int COLOR_TRACK = 0xFF242424;

    protected LinearLayout page;

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        ScrollView scroll = new ScrollView(getActivity());
        scroll.setBackgroundColor(COLOR_BG);
        scroll.setFillViewport(true);
        page = new LinearLayout(getActivity());
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(16), dp(12), dp(16), dp(24));
        scroll.addView(page, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        buildPage(page);
        return scroll;
    }

    /** 子类实现:向 page 里添加模块 */
    protected abstract void buildPage(LinearLayout page);

    protected int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density);
    }

    /** 顶部绿色渐变 hero(对应参考图顶部大色块) */
    protected void addHero(LinearLayout page, String title, String subtitle) {
        GradientDrawable bg = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[]{0xFF0F9D4A, 0xFF07C855, 0xFF00D200});
        bg.setCornerRadius(dp(20));

        LinearLayout hero = new LinearLayout(getActivity());
        hero.setOrientation(LinearLayout.VERTICAL);
        hero.setPadding(dp(20), dp(22), dp(20), dp(22));
        hero.setBackground(bg);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(16);
        page.addView(hero, lp);

        TextView t = new TextView(getActivity());
        t.setText(title);
        t.setTextSize(24);
        t.setTextColor(0xFFFFFFFF);
        t.getPaint().setFakeBoldText(true);
        hero.addView(t);

        if (subtitle != null) {
            TextView s = new TextView(getActivity());
            s.setText(subtitle);
            s.setTextSize(13);
            s.setTextColor(0xCCFFFFFF);
            LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            sp.topMargin = dp(6);
            hero.addView(s, sp);
        }
    }

    /** 圆角卡片容器 */
    protected LinearLayout addCard(LinearLayout page, String title) {
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(COLOR_CARD);
        bg.setCornerRadius(dp(16));

        LinearLayout card = new LinearLayout(getActivity());
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(18), dp(16), dp(18), dp(16));
        card.setBackground(bg);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(12);
        page.addView(card, lp);
        if (title != null) {
            TextView tv = new TextView(getActivity());
            tv.setText(title);
            tv.setTextSize(15);
            tv.setTextColor(COLOR_TEXT);
            tv.getPaint().setFakeBoldText(true);
            tv.setPadding(0, 0, 0, dp(10));
            card.addView(tv);
        }
        return card;
    }

    /** 卡片内一行"标签:值",值高亮为亮绿 */
    protected void addRow(LinearLayout card, String label, String value) {
        addRow(card, label, value, COLOR_TEXT);
    }

    protected void addRow(LinearLayout card, String label, String value, int valueColor) {
        LinearLayout row = new LinearLayout(getActivity());
        row.setOrientation(LinearLayout.HORIZONTAL);
        TextView l = new TextView(getActivity());
        l.setText(label);
        l.setTextColor(COLOR_TEXT_DIM);
        l.setTextSize(14);
        TextView r = new TextView(getActivity());
        r.setText(value);
        r.setTextColor(valueColor);
        r.setTextSize(14);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
        row.addView(l, lp);
        row.addView(r, LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        rp.topMargin = dp(6);
        rp.bottomMargin = dp(6);
        card.addView(row, rp);
    }

    /** 卡片内独立文本 */
    protected void addText(LinearLayout card, String text, int color, float sizeSp) {
        TextView tv = new TextView(getActivity());
        tv.setText(text);
        tv.setTextColor(color);
        tv.setTextSize(sizeSp);
        card.addView(tv, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
    }

    /** 带横向进度条的行(如电量/音量) */
    protected void addProgressRow(LinearLayout card, String label, int percent) {
        TextView l = new TextView(getActivity());
        l.setText(label + "  " + percent + "%");
        l.setTextColor(COLOR_TEXT_DIM);
        l.setTextSize(13);
        card.addView(l, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        ProgressBar pb = new ProgressBar(getActivity(), null,
                android.R.attr.progressBarStyleHorizontal);
        pb.setMax(100);
        pb.setProgress(percent);

        // 自绘圆角轨道 + 亮绿进度
        GradientDrawable fill = new GradientDrawable();
        fill.setColor(COLOR_ACCENT);
        fill.setCornerRadius(dp(3));
        android.graphics.drawable.ClipDrawable clip = new android.graphics.drawable.ClipDrawable(
                fill, Gravity.LEFT, android.graphics.drawable.ClipDrawable.HORIZONTAL);
        android.graphics.drawable.LayerDrawable layers = new android.graphics.drawable.LayerDrawable(
                new android.graphics.drawable.Drawable[]{makeTrack(), clip});
        pb.setProgressDrawable(layers);

        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(6));
        plp.topMargin = dp(6);
        plp.bottomMargin = dp(10);
        card.addView(pb, plp);
    }

    private GradientDrawable makeTrack() {
        GradientDrawable track = new GradientDrawable();
        track.setColor(COLOR_TRACK);
        track.setCornerRadius(dp(3));
        return track;
    }
}
