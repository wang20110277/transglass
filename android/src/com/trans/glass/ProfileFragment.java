package com.trans.glass;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * 我的:hero + 账号 + 设置入口 + 关于 + 退出按钮。
 */
public class ProfileFragment extends BaseTabFragment {

    @Override
    protected void buildPage(LinearLayout page) {
        addHero(page, "我的", "账号与偏好设置");

        LinearLayout userCard = addCard(page, "账号");
        addText(userCard, "未登录", COLOR_TEXT, 16f);
        addText(userCard, "登录后可同步设备与内容 (v1.0 开放)", COLOR_TEXT_DIM, 12f);

        LinearLayout settingsCard = addCard(page, "设置");
        addRow(settingsCard, "语言", "跟随系统");
        addRow(settingsCard, "主题", "绿色 · 深色");
        addRow(settingsCard, "通知转发规则", "未配置");

        LinearLayout aboutCard = addCard(page, "关于");
        addRow(aboutCard, "版本", "v0.2 (Termux 构建)");
        addText(aboutCard, "隐私政策 · 开源许可", COLOR_TEXT_DIM, 13f);

        addExitButton(page);
    }

    /** 退出应用按钮:红字圆角描边样式,点击结束 Activity */
    private void addExitButton(LinearLayout page) {
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.TRANSPARENT);
        bg.setCornerRadius(dp(14));
        bg.setStroke(dp(1), 0xFF666666);

        TextView btn = new TextView(getActivity());
        btn.setText("退出应用");
        btn.setTextColor(0xFFE53935);
        btn.setTextSize(15);
        btn.getPaint().setFakeBoldText(true);
        btn.setGravity(Gravity.CENTER);
        btn.setBackground(bg);
        btn.setClickable(true);
        btn.setFocusable(true);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Activity a = getActivity();
                if (a != null) a.finish();
            }
        });

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(46));
        lp.topMargin = dp(18);
        page.addView(btn, lp);
    }
}
