package com.unity3d.player;

import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CaptureRequest;
import com.unity3d.player.a.AbstractC0019t;

/* JADX INFO: renamed from: com.unity3d.player.j, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0037j extends CameraCaptureSession.StateCallback {
    public final /* synthetic */ C0047o a;

    public C0037j(C0047o c0047o) {
        this.a = c0047o;
    }

    @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
    public void onConfigured(CameraCaptureSession cameraCaptureSession) {
        C0047o c0047o = this.a;
        if (c0047o.b == null) {
            return;
        }
        synchronized (c0047o.t) {
            C0047o c0047o2 = this.a;
            c0047o2.r = cameraCaptureSession;
            try {
                c0047o2.q = c0047o2.b.createCaptureRequest(1);
                C0047o c0047o3 = this.a;
                c0047o3.q.addTarget(c0047o3.w);
                C0047o c0047o4 = this.a;
                c0047o4.q.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, c0047o4.n);
                this.a.e();
            } catch (CameraAccessException e) {
                AbstractC0019t.Log(6, "Camera2: CameraAccessException " + e);
            } catch (IllegalStateException e2) {
                AbstractC0019t.Log(6, "Camera2: IllegalStateException " + e2);
            }
        }
    }

    @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
    public final void onConfigureFailed(CameraCaptureSession cameraCaptureSession) {
        this.a.A = 3;
        AbstractC0019t.Log(6, "Camera2: CaptureSession configuration failed.");
    }
}
