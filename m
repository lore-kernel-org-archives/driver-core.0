Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358822;
	b=DvhtaVhRPXPj2wkhVdKczsLt8J1sJwpic3LEolgZZjT6oV2TRIKE10LXcRvDVVmA6k06
	 fDTAkkU5CPNFQzcJNz+Pjy3B9qJeiIfMjFDiDRllq+2sm11IYpBAJOdZ2vcB99jL20PhK
	 Jk+OTuc9qhMAvoAmye5xj82Kz2sLufuT2BQI63IUEag2mm4Mvo1cDvSvwsUURksuxdtYY
	 PtUmhg4Mnj996HMG7e0zylisYKzN/t4okeeGsw4Ta4Ft/6fqZMuB/FcevNTpRtx2I9c4h
	 I1utUhAXsrFoXqPH0bnmlW48kpnB8JALs0NhdWxPj4P/5Q+2Y5WarCcsK1m3/dB6gKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358822;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=z1mnCB3n0F21IsQX/rcPfsjxoCK5SFk0x/JWgnV3MW4=;
	b=b9cU0nPbcm8bVLmTwXR9BuoWsObv/hNYX7WxOYvIjIwIVUWMzw1JDn0c5Ij8w8XdaTTK
	 vAW5gGaPlGVlcEKVetZxE7MwAJliceXQIrZmKLz+LuOJHD3+f5xugnDv7D26yJQJsCTkx
	 vBeEdjEmsypVX6TRGg7sATY6JxZKPS0s2LaEZikuimdIDzXsVJFSew8/Ci8WfariTOVkZ
	 WrsLq3u4diAo+SitUZ/SlDpLIkYB1rTMR35M8KBwHu8P9ycNLp/dWQiJRDr3zm1YeHXAj
	 86qaVCiLBYk4DRxnE3AGm9+NW2z1dMSpLFndyVHPTx3cKczZr9sh2vcVdn5/wQlYi2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E30606A6A2
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 04:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E30606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be386bb06so539373eaf.1
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 20:33:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358821; x=1796963621;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z1mnCB3n0F21IsQX/rcPfsjxoCK5SFk0x/JWgnV3MW4=;
        b=ofGOQbpJJa2Eemdx9nogZbnZaOUUjNdebRfRw+BOWEBzs07WwF+C6G8pRABLpA9FC1
         yb04hxSf+tKLVfsoI1z0jvFsRGX+s3ScGAxyVsQxuMqRoBbKps1e7I/nyS6X0KQQM3HB
         wrCX0djrIYDYp5nSaGF3MOyMQhCAczi0HXzztG1zmqbWaQC/rBLiRqCJbFJo+mgyFdUE
         VytpnhKoyD9PCiTnrQnXSz3LHRHfFBpStBA+s9N0hsejSoCVvU7IDwFGtTYRu3BTHIvj
         tQ19bcLIvcmQ4uhMn54iYOdSsR8diieL1LmQR/Wl+LepXbKRlRLl1XMtp+7G9MVFdCZz
         b4Yw==
X-Gm-Message-State: APuU4Z+AllHD8p6iAOb/0Z8BREve+0lQ+OLYXNVEDZjndYWisFubuioU
	aEwcLsMz82bxfprW6SWz20tyIlS8akSinzh/zZ8DnzS/E7ncPrQpu6zUQmdPazTDcZYJtf2v7Uw
	btvHJEpZ4L4BCHjuYTsZ5lFzU6KW3+9k9JmCn75duk+CtLTY1PBVlC9h7Q5o=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:55d8:20b0:71a:cdb1:2fa with SMTP id
 006d021491bc7-71bf21b2b6fmr499678eaf.89.1796358821625; Thu, 03 Dec 2026
 20:33:41 -0800 (PST)
Date: Thu, 03 Dec 2026 20:33:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1242a5.22b41460.29d412.0204.GAE@google.com>
Subject: [syzbot] Monthly kernfs report (Dec 2026)
From: syzbot <syzbot+lista59973b1487f7a65a7c1@syzkaller.appspotmail.com>
To: driver-core@lists.linux.dev, gregkh@linuxfoundation.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, tj@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello kernfs maintainers/developers,

This is a 31-day syzbot report for the kernfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/kernfs

During the period, 1 new issues were detected and 0 were fixed.
In total, 18 issues are still open and 31 have already been fixed.
There are also 11 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 6670    No    possible deadlock in kernfs_remove_by_name_ns (2)
                  https://syzkaller.appspot.com/bug?extid=b50eba6bf6cd3f8ba7d0
<2> 2479    Yes   possible deadlock in kernfs_remove
                  https://syzkaller.appspot.com/bug?extid=2d7d0fbb5fb979113ff3
<3> 106     Yes   INFO: task hung in kernfs_add_one
                  https://syzkaller.appspot.com/bug?extid=e4804edf2708e8b7d2a5
<4> 780     Yes   WARNING in kernfs_remove_by_name_ns (3)
                  https://syzkaller.appspot.com/bug?extid=93cbdd0ab421adc5275d
<5> 196     Yes   INFO: task hung in fdget_pos
                  https://syzkaller.appspot.com/bug?extid=0ee1ef35cf7e70ce55d7

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
