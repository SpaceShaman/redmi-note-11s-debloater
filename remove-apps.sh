#!/usr/bin/env bash

failed=0
for package in \
  com.netflix.mediaclient \
  com.mi.global.bbs \
  com.google.android.apps.photos \
  com.zhiliaoapp.musically \
  com.google.android.apps.tachyon \
  com.ecosia.android \
  com.alibaba.aliexpresshd \
  com.google.android.apps.youtube.music \
  com.xiaomi.midrop \
  cn.wps.xiaomi.abroad.lite \
  com.xiaomi.scanner \
  com.miui.calculator \
  com.mi.globalbrowser \
  com.google.android.apps.docs \
  com.miui.weather2 \
  com.miui.screenrecorder \
  com.google.android.apps.magazines \
  cn.wps.moffice_eng \
  com.tencent.igxiaomi \
  com.google.android.apps.podcasts \
  com.linkedin.android \
  com.spotify.music \
  com.miui.notes \
  com.amazon.appmanager \
  com.miui.fm \
  com.mi.global.shop \
  com.google.android.videos \
  com.amazon.mShop.android.shopping \
  com.facebook.katana \
  com.duokan.phone.remotecontroller \
  com.miui.compass \
  com.xiaomi.smarthome \
  com.miui.android.fashiongallery \
  com.android.soundrecorder
do
  printf '%s: ' "$package"
  adb shell pm uninstall --user 0 "$package" || failed=1
done

exit "$failed"
