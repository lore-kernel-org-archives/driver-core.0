Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432416;
	b=Yv3yUiBCpb1/N6C4Do/O0UrSB7HqFONO7dy4X3VkhYKcywXUdWE40fDFfrHptUOXnup5
	 WjV+zq6n7i8bylegf27XToMB7hXG/wOZmE2vpkN6OEC2VbtiBOrnfdo++GRXG04mQ68z1
	 CEycOMr71+qfZYmRXf2QaYIOi8U/Hue3I8nltkEvkCRuCaypqUM7g/wZ6WhpRxqUYyfmu
	 xiA0ufQ+qkN6Kw6sE+Bam5YHO5QuIOTzVm/r/hwLuxa6PehR6AhbNpfcOq5Dw+Ev9X5n0
	 QonRU5cv33RVeNvyXoyBK4m2ftHOEf3z5+8KI1TAoMR43Div4GLXgBTeMwtF5Abl+Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432416;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=qPOe+Y/6aeNFWrdK22+ZGL+RDNpykRr9j5dJ++DiB0c=;
	b=WFuRd78XkG4aTrcvv5Hnq/ad4La7SH4W99AjHu4c3y9PkUNNfcbhTIAX0jFgwuJA6hqz
	 QnWR4p40heFJDxkBFw1FlCXKIXDJoCV25fMITuyvbKUD+7QIVpw18G64vqtdo4x7tG7S7
	 RAdzNeFOP9na64Sh7PajehKlGEeHlPclmnkr7WZrN7K5cch2+xwhb2x/b5rB73wBRggRX
	 7E7kecNR+0KhjRDwhx0l2VypZsb2Ok+DEuJJjWG/k6rQ992BYVE76v5HQj8HT+NY1nFFH
	 TRrPVMLkwJhw9RcrYUmBpdc8N8w2QmK9YYRXc9ya/LN5LUpO6CTd9Mx5RdohLi3mDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9397606A682
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 04:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9397606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-466d41a1d9aso5310301fac.0
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 20:33:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798432415; x=1799037215;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPOe+Y/6aeNFWrdK22+ZGL+RDNpykRr9j5dJ++DiB0c=;
        b=hmuMxx3/UF4ljVvy7CljJoFJ21JocEqLiSw2aeekySiT6En2Xm3JgpExodNm0UQwir
         eaRFWtm5ohCbvZWxfTAiQqOUA+aYoG4IhfTA5ccDgX5BKSMmH9hImEHr0tbqpRW5km8r
         48arCv5QGGxB9KOlMw3NQKzkkEJzDQRQi7HQMZvGcE7e/LR5P/WgiWduZ1RVSVpuTDv1
         LG43BNqCP/L+hEQTnuEDy40AG2oQOQUq+5A3GU9xmFxXZWeOs+RDJ53OfYgx8Fu3NTwr
         WM8RWqY9J27wUMTcZtog0mjy+YE43Wx0BmCeu2pOyiPOKD8X1vMU7PPWJoSnQzEMeLOX
         V2Xw==
X-Forwarded-Encrypted: i=1; AL+hErFg1E7Xd6ksZMv4nvRGQM8lDwpdAfUKEADXHRmfuBAJgObmt1RzICwDDWxHyBCJk/0cXdFbugB9lRY/CA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHV6RlKXKtBwbH/doqJDVlL3KQtqBr6vmCtRxuaEelKpNnItzHS
	Lj2CD4hQ98W49yR1uSCJNuGi+ZXbUVwfDXw1v0pyNaHtErHv7ccEHa+7i4XURXKXVDivM5gzIlx
	eXRyRG2ReaH9phuQese5KKsd5q3LUQwQX3C8xEwKELiOdzFb/ZKf9fHfEaEg=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f23:b0:587:b040:9c20 with SMTP id
 5614622812f47-589a2a2ab0fmr14862122b6e.19.1798432414813; Sun, 27 Dec 2026
 20:33:34 -0800 (PST)
Date: Sun, 27 Dec 2026 20:33:34 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b31e69e.cb0b2b3a.6cf20.0074.GAE@google.com>
Subject: [syzbot] Monthly driver-core report (Dec 2026)
From: syzbot <syzbot+listb5fc3d7ced7c975e2346@syzkaller.appspotmail.com>
To: dakr@kernel.org, driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello driver-core maintainers/developers,

This is a 31-day syzbot report for the driver-core subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/driver-core

During the period, 0 new issues were detected and 1 were fixed.
In total, 10 issues are still open and 93 have already been fixed.
There are also 7 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 334     Yes   KASAN: slab-use-after-free Read in disable_device
                  https://syzkaller.appspot.com/bug?extid=4393dfdddf166f2de2b0
<2> 110     No    INFO: task hung in usb_disable_device (2)
                  https://syzkaller.appspot.com/bug?extid=5cf28d3643d94bfb0821
<3> 101     Yes   KASAN: slab-use-after-free Read in lockref_get (2)
                  https://syzkaller.appspot.com/bug?extid=227dbc9afd022922d624
<4> 23      Yes   general protection fault in bus_remove_device
                  https://syzkaller.appspot.com/bug?extid=87188222c77c0dbbdb4d
<5> 8       Yes   BUG: unable to handle kernel paging request in usb_driver_release_interface
                  https://syzkaller.appspot.com/bug?extid=863936f50214e843ae0c
<6> 11      No    KASAN: slab-use-after-free Read in remove_one_compat_dev
                  https://syzkaller.appspot.com/bug?extid=7db35adbc02c5b86d4e0
<7> 5       Yes   possible deadlock in device_register (2)
                  https://syzkaller.appspot.com/bug?extid=a246ab421a728c78b4ad

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
