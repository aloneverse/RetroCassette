set -e
D=app/src/main/res/drawable
J=app/src/main/java/com/retro/musicwidget
cat > $D/glass_bg.xml << 'XEOF'
<?xml version="1.0" encoding="utf-8"?>
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item>
        <shape android:shape="rectangle">
            <solid android:color="#26FFFFFF"/>
            <corners android:radius="30dp"/>
            <stroke android:width="1dp" android:color="#80FFFFFF"/>
        </shape>
    </item>
    <item>
        <shape android:shape="rectangle">
            <gradient android:angle="315" android:startColor="#66FFFFFF" android:centerColor="#00FFFFFF" android:endColor="#2EFFFFFF"/>
            <corners android:radius="30dp"/>
        </shape>
    </item>
    <item android:left="2dp" android:top="2dp" android:right="2dp" android:bottom="2dp">
        <shape android:shape="rectangle">
            <corners android:radius="28dp"/>
            <stroke android:width="1dp" android:color="#33FFFFFF"/>
        </shape>
    </item>
</layer-list>
XEOF
cat > $D/progress_glass.xml << 'XEOF'
<?xml version="1.0" encoding="utf-8"?>
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:id="@android:id/background">
        <shape><corners android:radius="3dp"/><solid android:color="#59FFFFFF"/></shape>
    </item>
    <item android:id="@android:id/progress">
        <clip><shape><corners android:radius="3dp"/><solid android:color="#F5FFFFFF"/></shape></clip>
    </item>
</layer-list>
XEOF
cat > $D/art_clip.xml << 'XEOF'
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android" android:shape="rectangle">
    <solid android:color="#33FFFFFF"/>
    <corners android:radius="10dp"/>
</shape>
XEOF
cat > $D/art_placeholder.xml << 'XEOF'
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android" android:shape="rectangle">
    <gradient android:angle="315" android:startColor="#FFD36E" android:centerColor="#E8806A" android:endColor="#6B3FA0"/>
</shape>
XEOF
mk() {
cat > $D/$1.xml << XEOF
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp" android:height="24dp" android:viewportWidth="24" android:viewportHeight="24">
    <path android:fillColor="#FFFFFF" android:pathData="$2"/>
</vector>
XEOF
}
mk ic_rew "M12,6v12l-9,-6zM21,6v12l-9,-6z"
mk ic_fwd "M12,6v12l9,-6zM3,6v12l9,-6z"
mk ic_play "M7,4v16l13,-8z"
mk ic_pause "M6,4h4v16H6zM14,4h4v16h-4z"
mk ic_wave "M3,10h2v4H3zM7,6h2v12H7zM11,9h2v6h-2zM15,4h2v16h-2zM19,8h2v8h-2z"
mk ic_buds "M7,4a3,3 0 0 0 -3,3v3a3,3 0 0 0 2,2.8V19a1,1 0 0 0 2,0v-6.2A3,3 0 0 0 10,10V7a3,3 0 0 0 -3,-3zM17,4a3,3 0 0 0 -3,3v3a3,3 0 0 0 2,2.8V19a1,1 0 0 0 2,0v-6.2A3,3 0 0 0 20,10V7a3,3 0 0 0 -3,-3z"
cat > app/src/main/res/xml/widget_info.xml << 'XEOF'
<?xml version="1.0" encoding="utf-8"?>
<appwidget-provider xmlns:android="http://schemas.android.com/apk/res/android"
    android:minWidth="250dp"
    android:minHeight="120dp"
    android:targetCellWidth="4"
    android:targetCellHeight="2"
    android:updatePeriodMillis="1800000"
    android:resizeMode="horizontal|vertical"
    android:widgetCategory="home_screen"
    android:initialLayout="@layout/widget_music"/>
XEOF
cat > app/src/main/res/layout/widget_music.xml << 'XEOF'
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/root"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical"
    android:gravity="center_vertical"
    android:paddingTop="12dp"
    android:paddingBottom="10dp"
    android:paddingStart="18dp"
    android:paddingEnd="18dp"
    android:background="@drawable/glass_bg">
    <LinearLayout android:layout_width="match_parent" android:layout_height="wrap_content" android:orientation="horizontal" android:gravity="center_vertical">
        <ImageView android:id="@+id/art" android:layout_width="40dp" android:layout_height="40dp" android:scaleType="centerCrop" android:background="@drawable/art_clip" android:clipToOutline="true" android:src="@drawable/art_placeholder"/>
        <LinearLayout android:layout_width="0dp" android:layout_height="wrap_content" android:layout_weight="1" android:layout_marginStart="10dp" android:orientation="vertical">
            <TextView android:id="@+id/title" android:layout_width="match_parent" android:layout_height="wrap_content" android:textAllCaps="true" android:textStyle="bold" android:textSize="14sp" android:textColor="#FFFFFF" android:shadowColor="#66000000" android:shadowRadius="3" android:maxLines="1" android:ellipsize="end"/>
            <TextView android:id="@+id/artist" android:layout_width="match_parent" android:layout_height="wrap_content" android:textSize="13sp" android:textColor="#B3FFFFFF" android:shadowColor="#66000000" android:shadowRadius="3" android:maxLines="1" android:ellipsize="end"/>
        </LinearLayout>
        <ImageView android:layout_width="22dp" android:layout_height="22dp" android:src="@drawable/ic_wave" android:alpha="0.9"/>
    </LinearLayout>
    <LinearLayout android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="10dp" android:orientation="horizontal" android:gravity="center_vertical">
        <TextView android:id="@+id/el" android:layout_width="wrap_content" android:layout_height="wrap_content" android:textSize="10sp" android:textColor="#FFFFFF" android:shadowColor="#66000000" android:shadowRadius="3" android:text="0:00"/>
        <ProgressBar android:id="@+id/progress" style="?android:attr/progressBarStyleHorizontal" android:layout_width="0dp" android:layout_height="5dp" android:layout_weight="1" android:layout_marginStart="8dp" android:layout_marginEnd="8dp" android:minHeight="5dp" android:maxHeight="5dp" android:max="1000" android:progress="0" android:progressDrawable="@drawable/progress_glass"/>
        <TextView android:id="@+id/re" android:layout_width="wrap_content" android:layout_height="wrap_content" android:textSize="10sp" android:textColor="#FFFFFF" android:shadowColor="#66000000" android:shadowRadius="3" android:text="-0:00"/>
    </LinearLayout>
    <FrameLayout android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="4dp">
        <LinearLayout android:layout_width="match_parent" android:layout_height="wrap_content" android:orientation="horizontal" android:gravity="center">
            <ImageButton android:id="@+id/btn_prev" android:layout_width="38dp" android:layout_height="38dp" android:padding="5dp" android:background="@null" android:scaleType="fitCenter" android:src="@drawable/ic_rew"/>
            <ImageButton android:id="@+id/btn_play" android:layout_width="46dp" android:layout_height="46dp" android:layout_marginStart="-4dp" android:layout_marginEnd="-4dp" android:padding="4dp" android:background="@null" android:scaleType="fitCenter" android:src="@drawable/ic_pause"/>
            <ImageButton android:id="@+id/btn_next" android:layout_width="38dp" android:layout_height="38dp" android:padding="5dp" android:background="@null" android:scaleType="fitCenter" android:src="@drawable/ic_fwd"/>
        </LinearLayout>
        <ImageView android:layout_width="22dp" android:layout_height="22dp" android:layout_gravity="end|center_vertical" android:src="@drawable/ic_buds" android:alpha="0.8"/>
    </FrameLayout>
</LinearLayout>
XEOF
cat > $J/MusicWidget.java << 'XEOF'
package com.retro.musicwidget;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.SystemClock;
import android.widget.RemoteViews;
import java.util.ArrayList;
import java.util.List;

public class MusicWidget extends AppWidgetProvider {
    static final String A_PLAY = "com.retro.musicwidget.PLAY";
    static final String A_NEXT = "com.retro.musicwidget.NEXT";
    static final String A_PREV = "com.retro.musicwidget.PREV";

    @Override
    public void onUpdate(Context c, AppWidgetManager m, int[] ids) {
        m.updateAppWidget(ids, build(c));
    }

    @Override
    public void onReceive(Context c, Intent i) {
        super.onReceive(c, i);
        String a = i.getAction();
        if (a == null) return;
        MediaController mc = active(c);
        if (mc != null) {
            MediaController.TransportControls t = mc.getTransportControls();
            if (a.equals(A_PLAY)) {
                PlaybackState s = mc.getPlaybackState();
                if (s != null && s.getState() == PlaybackState.STATE_PLAYING) t.pause(); else t.play();
            } else if (a.equals(A_NEXT)) t.skipToNext();
            else if (a.equals(A_PREV)) t.skipToPrevious();
        }
        refresh(c);
    }

    static MediaController active(Context c) {
        try {
            MediaSessionManager sm = (MediaSessionManager) c.getSystemService(Context.MEDIA_SESSION_SERVICE);
            List<MediaController> l = sm.getActiveSessions(new ComponentName(c, NotifListener.class));
            if (l == null || l.isEmpty()) return null;
            String mp = c.getSharedPreferences("w", 0).getString("music_pkg", null);
            if (mp != null) {
                List<MediaController> f = new ArrayList<>();
                for (MediaController q : l) if (mp.equals(q.getPackageName())) f.add(q);
                l = f;
                if (l.isEmpty()) return null;
            }
            for (MediaController x : l) {
                PlaybackState s = x.getPlaybackState();
                if (s != null && s.getState() == PlaybackState.STATE_PLAYING) return x;
            }
            return l.get(0);
        } catch (SecurityException e) {
            return null;
        }
    }

    static void refresh(Context c) {
        AppWidgetManager m = AppWidgetManager.getInstance(c);
        int[] ids = m.getAppWidgetIds(new ComponentName(c, MusicWidget.class));
        if (ids.length > 0) m.updateAppWidget(ids, build(c));
    }

    static void tick(Context c) {
        AppWidgetManager m = AppWidgetManager.getInstance(c);
        int[] ids = m.getAppWidgetIds(new ComponentName(c, MusicWidget.class));
        if (ids.length == 0) return;
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.widget_music);
        fill(v, active(c));
        m.partiallyUpdateAppWidget(ids, v);
    }

    static String fmt(long ms) {
        if (ms < 0) ms = 0;
        long s = ms / 1000;
        return (s / 60) + ":" + (s % 60 < 10 ? "0" : "") + (s % 60);
    }

    static void fill(RemoteViews v, MediaController mc) {
        long dur = 0, pos = 0;
        if (mc != null) {
            MediaMetadata md = mc.getMetadata();
            if (md != null) dur = md.getLong(MediaMetadata.METADATA_KEY_DURATION);
            PlaybackState s = mc.getPlaybackState();
            if (s != null) {
                pos = s.getPosition();
                if (s.getState() == PlaybackState.STATE_PLAYING) {
                    pos += (long) ((SystemClock.elapsedRealtime() - s.getLastPositionUpdateTime()) * s.getPlaybackSpeed());
                }
            }
            if (dur > 0 && pos > dur) pos = dur;
            if (pos < 0) pos = 0;
        }
        v.setProgressBar(R.id.progress, 1000, dur > 0 ? (int) (pos * 1000 / dur) : 0, false);
        v.setTextViewText(R.id.el, fmt(pos));
        v.setTextViewText(R.id.re, "-" + fmt(dur > 0 ? dur - pos : 0));
    }

    static RemoteViews build(Context c) {
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.widget_music);
        MediaController mc = active(c);
        boolean playing = false;
        String title = "Nothing playing";
        String artist = "Tap to open music";
        Bitmap art = null;
        if (mc != null) {
            MediaMetadata md = mc.getMetadata();
            if (md != null) {
                CharSequence t = md.getText(MediaMetadata.METADATA_KEY_TITLE);
                CharSequence a = md.getText(MediaMetadata.METADATA_KEY_ARTIST);
                if (t != null) {
                    title = t.toString();
                    artist = a != null ? a.toString() : "";
                }
                art = md.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
                if (art == null) art = md.getBitmap(MediaMetadata.METADATA_KEY_ART);
            }
            PlaybackState s = mc.getPlaybackState();
            playing = s != null && s.getState() == PlaybackState.STATE_PLAYING;
        }
        v.setTextViewText(R.id.title, title);
        v.setTextViewText(R.id.artist, artist);
        if (art != null) v.setImageViewBitmap(R.id.art, Bitmap.createScaledBitmap(art, 128, 128, true));
        else v.setImageViewResource(R.id.art, R.drawable.art_placeholder);
        fill(v, mc);
        v.setImageViewResource(R.id.btn_play, playing ? R.drawable.ic_pause : R.drawable.ic_play);

        Intent open = new Intent(c, LaunchActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        PendingIntent po = PendingIntent.getActivity(c, 0, open, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
        v.setOnClickPendingIntent(R.id.root, po);
        v.setOnClickPendingIntent(R.id.art, po);
        v.setOnClickPendingIntent(R.id.btn_prev, act(c, A_PREV, 1));
        v.setOnClickPendingIntent(R.id.btn_play, act(c, A_PLAY, 2));
        v.setOnClickPendingIntent(R.id.btn_next, act(c, A_NEXT, 3));
        return v;
    }

    static PendingIntent act(Context c, String a, int code) {
        Intent i = new Intent(c, MusicWidget.class).setAction(a);
        return PendingIntent.getBroadcast(c, code, i, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }
}
XEOF
