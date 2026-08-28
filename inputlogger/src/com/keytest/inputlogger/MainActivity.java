package com.keytest.inputlogger;

import android.app.Activity;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.os.Bundle;
import android.util.Log;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;

import java.util.ArrayDeque;
import java.util.Locale;

/**
 * KEY2 input logger. Mirrors the input surface of BrickBreaker's game View (i/d):
 * a single focusable custom View that overrides onKeyDown/onKeyUp/onGenericMotionEvent/
 * onCapturedPointerEvent/onTouchEvent. Every event is drawn to screen (ring buffer)
 * and echoed to logcat under tag "INPUTLOG".
 *
 * Goal: confirm on the real device exactly what the KEY2 physical keyboard and the
 * capacitive keyboard swipe layer deliver to an app, so the BrickBreaker port mapping
 * can be finalised.
 *
 *  - Tap the TOP 15% of the screen  -> toggle requestPointerCapture()/releasePointerCapture()
 *    (BrickBreaker never calls this, so its onCapturedPointerEvent path is dead; this lets
 *     us see what capture mode would give us on KEY2.)
 *  - Tap the BOTTOM 15% of the screen -> clear the log.
 */
public class MainActivity extends Activity {

    static final String TAG = "INPUTLOG";

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LogView v = new LogView(this);
        setContentView(v);
        v.requestFocus();
    }

    static String keyDir(int keyCode, KeyEvent e) {
        // Reproduces BrickBreaker i/d.d(int,KeyEvent): -1 left, +1 right, 0 none.
        if (keyCode == 21 || keyCode == 29 || keyCode == 45) return "LEFT(-1)";
        if (keyCode == 22 || keyCode == 40 || keyCode == 44) return "RIGHT(+1)";
        char c = Character.toLowerCase((char) e.getUnicodeChar());
        if (c == 'a' || c == 'q') return "LEFT(-1)";
        if (c == 'l' || c == 'p') return "RIGHT(+1)";
        return "none(0)";
    }

    static String describeDevice(int deviceId) {
        InputDevice d = InputDevice.getDevice(deviceId);
        if (d == null) return "dev#" + deviceId + " <null>";
        return "dev#" + deviceId + " '" + d.getName() + "'"
                + " src=0x" + Integer.toHexString(d.getSources());
    }

    static String srcNames(int source) {
        StringBuilder sb = new StringBuilder();
        if ((source & InputDevice.SOURCE_KEYBOARD) == InputDevice.SOURCE_KEYBOARD) sb.append("KEYBOARD ");
        if ((source & InputDevice.SOURCE_DPAD) == InputDevice.SOURCE_DPAD) sb.append("DPAD ");
        if ((source & InputDevice.SOURCE_GAMEPAD) == InputDevice.SOURCE_GAMEPAD) sb.append("GAMEPAD ");
        if ((source & InputDevice.SOURCE_TOUCHSCREEN) == InputDevice.SOURCE_TOUCHSCREEN) sb.append("TOUCHSCREEN ");
        if ((source & InputDevice.SOURCE_MOUSE) == InputDevice.SOURCE_MOUSE) sb.append("MOUSE ");
        if ((source & InputDevice.SOURCE_MOUSE_RELATIVE) == InputDevice.SOURCE_MOUSE_RELATIVE) sb.append("MOUSE_RELATIVE ");
        if ((source & InputDevice.SOURCE_TOUCHPAD) == InputDevice.SOURCE_TOUCHPAD) sb.append("TOUCHPAD ");
        if ((source & InputDevice.SOURCE_TRACKBALL) == InputDevice.SOURCE_TRACKBALL) sb.append("TRACKBALL ");
        if ((source & InputDevice.SOURCE_STYLUS) == InputDevice.SOURCE_STYLUS) sb.append("STYLUS ");
        if ((source & 0x00400000) == 0x00400000) sb.append("ROTARY_ENCODER ");
        if (sb.length() == 0) sb.append("0x").append(Integer.toHexString(source));
        return sb.toString().trim();
    }

    class LogView extends View {
        final Paint p = new Paint();
        final Paint hdr = new Paint();
        final ArrayDeque<String> lines = new ArrayDeque<>();
        boolean captured = false;

        LogView(Activity a) {
            super(a);
            setFocusable(true);
            setFocusableInTouchMode(true);
            setDefaultFocusHighlightEnabled(false);
            setBackgroundColor(Color.BLACK);
            p.setColor(Color.GREEN);
            p.setTextSize(26f);
            p.setAntiAlias(true);
            hdr.setColor(Color.YELLOW);
            hdr.setTextSize(28f);
            hdr.setAntiAlias(true);
            add("--- KEY2 input logger. tap TOP=toggle pointer-capture, BOTTOM=clear ---");
        }

        void add(String s) {
            Log.d(TAG, s);
            synchronized (lines) {
                lines.addLast(s);
                while (lines.size() > 40) lines.removeFirst();
            }
            postInvalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            float y = 40f;
            c.drawText("captured=" + captured
                    + "  W=" + getWidth() + " H=" + getHeight()
                    + "  scale=min/720=" + String.format(Locale.US, "%.3f", Math.min(getWidth(), getHeight()) / 720f),
                    12f, y, hdr);
            y += 40f;
            synchronized (lines) {
                for (String s : lines) {
                    c.drawText(s, 12f, y, p);
                    y += 30f;
                }
            }
        }

        // ---- KEYS ----
        @Override
        public boolean onKeyDown(int keyCode, KeyEvent e) {
            add("KEYDOWN  code=" + keyCode + " '" + KeyEvent.keyCodeToString(keyCode) + "'"
                    + " uni=" + fmtChar(e.getUnicodeChar())
                    + " rpt=" + e.getRepeatCount()
                    + " meta=0x" + Integer.toHexString(e.getMetaState())
                    + " " + describeDevice(e.getDeviceId())
                    + " evSrc=" + srcNames(e.getSource())
                    + " => paddle " + keyDir(keyCode, e));
            return true;
        }

        @Override
        public boolean onKeyUp(int keyCode, KeyEvent e) {
            add("KEYUP    code=" + keyCode + " '" + KeyEvent.keyCodeToString(keyCode) + "'"
                    + " uni=" + fmtChar(e.getUnicodeChar())
                    + " " + describeDevice(e.getDeviceId())
                    + " => paddle " + keyDir(keyCode, e));
            return true;
        }

        // ---- GENERIC MOTION (BrickBreaker's real trackpad/scroll path) ----
        @Override
        public boolean onGenericMotionEvent(MotionEvent e) {
            int a = e.getActionMasked();
            String tag;
            if ((e.getSource() & 4) != 0) {              // SOURCE_CLASS_TRACKBALL -> BrickBreaker i(x*10,y*10)
                tag = "GENERIC[trackball-branch] i(x*10,y*10)";
            } else if (a == 8) {                          // ACTION_SCROLL -> BrickBreaker i(hs*12,-vs*12)
                tag = "GENERIC[ACTION_SCROLL-branch] i(hscroll*12,-vscroll*12)";
            } else {
                tag = "GENERIC[falls through to super] action=" + a;
            }
            add(tag
                    + " " + describeDevice(e.getDeviceId())
                    + " evSrc=" + srcNames(e.getSource())
                    + axes(e));
            // consume scroll/trackball like BrickBreaker does, let the rest go to super
            return ((e.getSource() & 4) != 0) || a == 8 || super.onGenericMotionEvent(e);
        }

        // ---- CAPTURED POINTER (dead in BrickBreaker; live here if you tapped TOP) ----
        @Override
        public boolean onCapturedPointerEvent(MotionEvent e) {
            add("CAPTURED action=" + e.getActionMasked()
                    + " relX=" + f(e.getAxisValue(MotionEvent.AXIS_RELATIVE_X))
                    + " relY=" + f(e.getAxisValue(MotionEvent.AXIS_RELATIVE_Y))
                    + " axis0=" + f(e.getAxisValue(0)) + " axis1=" + f(e.getAxisValue(1))
                    + " " + describeDevice(e.getDeviceId())
                    + " evSrc=" + srcNames(e.getSource())
                    + axes(e));
            return true;
        }

        // ---- TOUCHSCREEN ----
        @Override
        public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                float fy = e.getY();
                if (fy < getHeight() * 0.15f) {
                    captured = !captured;
                    if (captured) requestPointerCapture(); else releasePointerCapture();
                    add("[pointer capture " + (captured ? "REQUESTED" : "RELEASED") + "]");
                    return true;
                }
                if (fy > getHeight() * 0.85f) {
                    synchronized (lines) { lines.clear(); }
                    add("[cleared]");
                    return true;
                }
            }
            add("TOUCH    action=" + a
                    + " x=" + f(e.getX()) + " y=" + f(e.getY())
                    + " " + describeDevice(e.getDeviceId())
                    + " evSrc=" + srcNames(e.getSource()));
            return true;
        }

        @Override
        public void onPointerCaptureChange(boolean hasCapture) {
            add("[onPointerCaptureChange hasCapture=" + hasCapture + "]");
        }
    }

    static String axes(MotionEvent e) {
        return " | X=" + f(e.getX()) + " Y=" + f(e.getY())
                + " HS=" + f(e.getAxisValue(MotionEvent.AXIS_HSCROLL))
                + " VS=" + f(e.getAxisValue(MotionEvent.AXIS_VSCROLL))
                + " relX=" + f(e.getAxisValue(MotionEvent.AXIS_RELATIVE_X))
                + " relY=" + f(e.getAxisValue(MotionEvent.AXIS_RELATIVE_Y));
    }

    static String f(float v) { return String.format(Locale.US, "%.2f", v); }

    static String fmtChar(int u) {
        if (u <= 0) return String.valueOf(u);
        char c = (char) u;
        return u + (Character.isLetterOrDigit(c) ? "('" + c + "')" : "");
    }
}
