package com.trans.glass;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.Toast;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * 传思眼镜管理端 · v0.2 绿色主题
 * 参考 DZZ.jpg:纯黑背景 / 底部深灰导航栏 / 亮绿强调色(#00D200)。
 * 底部四 Tab:仪表盘 / 设备 / 内容 / 我的(图标 + 文字)。
 * 纯 Framework API(无 Jetpack),Termux 命令行构建链友好。
 */
public class MainActivity extends Activity {

    private FrameLayout content;
    private final TextView[] tabLabels = new TextView[4];
    private final ImageView[] tabIcons = new ImageView[4];
    private final LinearLayout[] tabItems = new LinearLayout[4];

    // —— 绿色主题色板(取自参考图)——
    private static final int COLOR_BG = 0xFF000000;       // 纯黑背景
    private static final int COLOR_BAR = 0xFF171717;       // 底栏深灰
    private static final int COLOR_INACTIVE = 0xFF7A7A7A;  // 未选中灰
    private static final int COLOR_ACTIVE = 0xFF00D200;    // 亮绿强调色
    private static final int COLOR_BAR_TOP = 0xFF232323;   // 底栏上沿分隔

    private static final int[] TAB_ICONS = {
            R.drawable.ic_tab_dashboard,
            R.drawable.ic_tab_devices,
            R.drawable.ic_tab_content,
            R.drawable.ic_tab_profile,
    };
    private static final String[] TAB_NAMES = {"仪表盘", "设备", "内容", "我的"};

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(COLOR_BG);

        content = new FrameLayout(this);
        content.setId(View.generateViewId());
        root.addView(content, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        root.addView(buildBottomBar(), new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                (int) (60 * getResources().getDisplayMetrics().density)));

        setContentView(root);
        selectTab(0);
    }

    private LinearLayout buildBottomBar() {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.VERTICAL);  // bar 内部:分隔线在上,图标行在下
        bar.setBackgroundColor(COLOR_BAR);

        // 底栏上沿 1px 分隔线,贴近参考图的层次感
        View topLine = new View(this);
        topLine.setBackgroundColor(COLOR_BAR_TOP);
        bar.addView(topLine, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(1)));

        // 图标+文字的行
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);

        for (int i = 0; i < 4; i++) {
            LinearLayout item = new LinearLayout(this);
            item.setOrientation(LinearLayout.VERTICAL);
            item.setGravity(Gravity.CENTER_HORIZONTAL);
            item.setPadding(0, dp(8), 0, dp(6));
            item.setBackground(getResources().getDrawable(R.drawable.tab_ripple));

            ImageView icon = new ImageView(this);
            icon.setImageResource(TAB_ICONS[i]);
            int side = dp(22);
            LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(side, side);
            ip.gravity = Gravity.CENTER_HORIZONTAL;
            item.addView(icon, ip);
            tabIcons[i] = icon;

            TextView tv = new TextView(this);
            tv.setText(TAB_NAMES[i]);
            tv.setTextSize(11);
            tv.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            tp.topMargin = dp(4);
            item.addView(tv, tp);
            tabLabels[i] = tv;

            final int idx = i;
            item.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectTab(idx);
                }
            });
            tabItems[i] = item;
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                    LinearLayout.LayoutParams.MATCH_PARENT, 1f);
            row.addView(item, lp);
        }

        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f);
        bar.addView(row, rp);
        return bar;
    }

    private void selectTab(int index) {
        for (int i = 0; i < 4; i++) {
            boolean active = (i == index);
            tabLabels[i].setTextColor(active ? COLOR_ACTIVE : COLOR_INACTIVE);
            tabLabels[i].getPaint().setFakeBoldText(active);
            tabIcons[i].setColorFilter(active ? COLOR_ACTIVE : COLOR_INACTIVE,
                    PorterDuff.Mode.SRC_ATOP);
            tabIcons[i].setScaleX(active ? 1.08f : 1f);
            tabIcons[i].setScaleY(active ? 1.08f : 1f);
        }
        BaseTabFragment f;
        switch (index) {
            case 0: f = new DashboardFragment(); break;
            case 1: f = new DevicesFragment(); break;
            case 2: f = new ContentFragment(); break;
            default: f = new ProfileFragment(); break;
        }
        getFragmentManager().beginTransaction()
                .replace(content.getId(), f)
                .commit();
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density);
    }

    // —— 再按一次返回键退出,防止误触 ——
    private long lastBackAt = 0L;

    @Override
    public void onBackPressed() {
        long now = System.currentTimeMillis();
        if (now - lastBackAt < 2000L) {
            super.onBackPressed();
        } else {
            lastBackAt = now;
            Toast.makeText(this, "再按一次返回键退出", Toast.LENGTH_SHORT).show();
        }
    }
}
