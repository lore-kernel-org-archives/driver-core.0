Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604548;
	b=v6D1n2N1a6np/LayyURo1NWTy/2+uorphs4yUj3Nd8NUPq50f00BSgwSAcgD14gdLcvz
	 /e/QDKYMXwSFBXV6A0oXRU82F6NoO4raMxTgwANOVg6iKXfy4mueqvIqTMCJVyOiIWIzI
	 7lCqH3M7z2/ZzGW3za6i/BXYv89cj1t7qH8n6kNo/cHKm80dCJm6ZhUAdChdsycMpmPIF
	 BEb1aZUpvTJFbRvNFLBslPbOBrM1tq2NAQc0KNdtJYuagFpCUCSP8j0OVM7ysz2kgWY4C
	 CycZMCU143pyqltNr/cQKfUL/EN37BfuPpnCxx3XqYnYb6IcEzBbr+Rwf9Hn3VjDz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604548;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=856tSpgm12ktSGrBlVxF+ugMHrXT+/AQfvQuC1DZ5oU=;
	b=f7lQLtKALm05lTDHnYW+RBEOEwWsm7434uyrlBebDNWyFehWrrasfr5IOgllvUWlnv/V
	 oKo8GdkvARgy8OMMPdTZOkK3a9CuCWlafWFqxl6MB/qpb2cph31TaxSBIwVaaTFQGqH7a
	 YEo0pQimOV4ti+TaCdRt7CdPqEYfBXCfStWiUNDQ1TVPjd6yDM+Z1AY4cLWlGtIanySIr
	 BEGY++JzdoFUJT0wRs5XI3ba2Dm21KVuuJQ1YTwoE3AL3tYBYhaFCp+LGMRViDZdx8x/2
	 3yhF2CKnwCl9koJxg+9W0D09ccOqUbmEBjCw3j6HjO9AwTrEn3m5Kq0xGrbgd8tXXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98690606A683
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 04:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98690606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-59484ac6899so1009713b6e.1
        for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 20:22:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604546; x=1799209346;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=856tSpgm12ktSGrBlVxF+ugMHrXT+/AQfvQuC1DZ5oU=;
        b=u4Ky9YMcNbYiLGpGT/fhbsVKDtAEZNSAXdVWbGAZp12fLEAcW8TrhNG3JpNShCI2Y8
         /7I63vN8KnhJZzoPUi3hLCnGbtGzgx+udJYtzYppTxytjWnzGXRILwbxLeuSuyQPng+P
         DIAKJq7kATqMRZxq6ucHVun+0iicSoyBR1OpRJUsfVmIy/MU3ugQLQz4oSFzcUqjXQJj
         VQV/hGHEo5eJCg35tHVwt/nURJcpKw0GL9OJY0f0Di8s9vRrgUyZzqtfF0TXZvIvTFrz
         tVmZp1A4HslPa+aw8kTxagtCwmdzfLlNeeKtqRhX5mBqgPgBgWZVE94aZojoPYoJjvgj
         W8+g==
X-Forwarded-Encrypted: i=1; AL+hErHfA33xXADqXQe9ZMKMOv2mDKLZwp9kTMPxJNaAEAQs37a9/G48gioxEjCMHUJdz/olmCuTvthle3kLVQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGABjuTeTyKyNp+aeo+TFA8p0q4W3X0HSehL2nGaakqavrGfPS4
	eAYO8zxWwvl4WdDE18nR8ag7dAxMqT8r4B2mHlVGe3wtf8eYkruS3BRDphWZqrc323gdHnPRp6P
	+k9pYN3b8e4jP/+0SbccnaGcpEtu17ZQ/SbBNyOkkkC79zkMcvBYp3HbwE0E=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4491:b0:594:529a:28d0 with SMTP id
 5614622812f47-594529a2d67mr6618061b6e.9.1798604546616; Tue, 29 Dec 2026
 20:22:26 -0800 (PST)
Date: Tue, 29 Dec 2026 20:22:26 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b348702.be6d0952.1f44bd.0027.GAE@google.com>
Subject: [syzbot] [wireless?] general protection fault in __simple_recursive_removal
 (3)
From: syzbot <syzbot+e702b8d949d476344187@syzkaller.appspotmail.com>
To: benjamin.berg@intel.com, dakr@kernel.org, driver-core@lists.linux.dev, 
	gregkh@linuxfoundation.org, gregory.greenman@intel.com, johan@kernel.org, 
	johannes.berg@intel.com, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, miriam.rachel.korenblit@intel.com, 
	netdev@vger.kernel.org, rafael@kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=1654c0ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7e8d55f22b0423eb
dashboard link: https://syzkaller.appspot.com/bug?extid=e702b8d949d476344187
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/72d3d9c95c08/disk-19ccdec1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/d8c55f8b8711/vmlinux-19ccdec1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/5a3f4dc58f78/bzImage-19ccdec1.xz

The issue was bisected by AI to:

commit 0a3d898ee9a8303d5b3982b97ef0703919c3ea76
Author: Benjamin Berg <benjamin.berg@intel.com>
Date:   Wed Dec 20 02:38:01 2023 +0000

    wifi: mac80211: add/remove driver debugfs entries as appropriate

reasoning:      https://syzkaller.appspot.com/ai_job?id=a31853ba-b09b-48fb-acf1-a17308c8842c

AI-generated root cause summary:
ieee80211_debugfs_remove_netdev() and ieee80211_debugfs_recreate_netdev() in
net/mac80211/debugfs_netdev.c recursively delete sdata->vif.debugfs_dir (which
destroys stations/ and every child sta->debugfs_dir) without clearing or
recreating sta->debugfs_dir on existing sta_info entries belonging to sdata.
When drv_remove_interface() invokes ieee80211_debugfs_recreate_netdev() while
stations remain alive (such as during __ieee80211_suspend() via debugfs
reset_write or ieee80211_reconfig() rollback), sta->debugfs_dir becomes a
dangling pointer to a killed/freed dentry with d_inode == NULL. Later station
teardown in ieee80211_sta_debugfs_remove() passes that stale dentry to
debugfs_remove_recursive() -> __simple_recursive_removal(), crashing on a NULL
inode dereference in inode_lock_nested().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=e702b8d949d476344187

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+e702b8d949d476344187@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 0a3d898ee9a8 ("wifi: mac80211: add/remove driver debugfs entries as appropriate")

netlink: 8 bytes leftover after parsing attributes in process `syz.0.1356'.
Oops: general protection fault, probably for non-canonical address 0xdffffc0000000028: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000140-0x0000000000000147]
CPU: 0 UID: 0 PID: 12439 Comm: syz.0.1356 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:kasan_byte_accessible+0x15/0x30 mm/kasan/generic.c:210
Code: 00 00 0f 1f 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 40 d6 48 b8 00 00 00 00 00 fc ff df 48 c1 ef 03 48 01 c7 <0f> b6 07 3c 07 0f 96 c0 e9 8e e8 81 09 66 66 2e 0f 1f 84 00 00 00
RSP: 0018:ffffc90003527188 EFLAGS: 00010286
RAX: dffffc0000000000 RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: ffffffff81e9646f RDI: dffffc0000000028
RBP: 0000000000000140 R08: 0000000000000001 R09: 0000000000000000
R10: ffff88805c0fd43b R11: 0000000000000000 R12: ffffffff81e9646f
R13: 0000000000000001 R14: 0000000000000002 R15: 0000000000000000
FS:  00007f81934076c0(0000) GS:ffff88812218d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f61c1721368 CR3: 000000002efbe000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 __kasan_check_byte+0x13/0x50 mm/kasan/common.c:587
 kasan_check_byte include/linux/kasan.h:407 [inline]
 lock_acquire kernel/locking/lockdep.c:5915 [inline]
 lock_acquire+0x132/0x380 kernel/locking/lockdep.c:5898
 down_write_nested+0x8f/0x1f0 kernel/locking/rwsem.c:1767
 inode_lock_nested include/linux/fs.h:1076 [inline]
 __simple_recursive_removal+0x7f/0x5c0 fs/libfs.c:581
 debugfs_remove+0x5d/0x80 fs/debugfs/inode.c:792
 ieee80211_sta_debugfs_remove+0x38/0x80 net/mac80211/debugfs_sta.c:1316
 __sta_info_destroy_part1+0x679/0x1920 net/mac80211/sta_info.c:1501
 __sta_info_flush+0x3af/0x720 net/mac80211/sta_info.c:1919
 sta_info_flush net/mac80211/sta_info.h:1010 [inline]
 ieee80211_del_station+0x98/0xc0 net/mac80211/cfg.c:3011
 rdev_del_station net/wireless/rdev-ops.h:230 [inline]
 nl80211_del_station+0x595/0x930 net/wireless/nl80211.c:10294
 genl_family_rcv_msg_doit+0x214/0x300 net/netlink/genetlink.c:1116
 genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
 genl_rcv_msg+0x560/0x800 net/netlink/genetlink.c:1211
 netlink_rcv_skb+0x159/0x420 net/netlink/af_netlink.c:2591
 genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x668/0x950 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x9ac/0x10c0 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 ____sys_sendmsg+0xa13/0xb90 net/socket.c:2711
 ___sys_sendmsg+0x208/0x270 net/socket.c:2768
 __sys_sendmsg+0x168/0x220 net/socket.c:2800
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x780 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f81925a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f8193407028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 00007f8192836098 RCX: 00007f81925a9c99
RDX: 0000000020040080 RSI: 0000200000000080 RDI: 0000000000000005
RBP: 00007f819263e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f8192836130 R14: 00007f8192836098 R15: 00007fffb55a2448
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:kasan_byte_accessible+0x15/0x30 mm/kasan/generic.c:210
Code: 00 00 0f 1f 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 40 d6 48 b8 00 00 00 00 00 fc ff df 48 c1 ef 03 48 01 c7 <0f> b6 07 3c 07 0f 96 c0 e9 8e e8 81 09 66 66 2e 0f 1f 84 00 00 00
RSP: 0018:ffffc90003527188 EFLAGS: 00010286
RAX: dffffc0000000000 RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: ffffffff81e9646f RDI: dffffc0000000028
RBP: 0000000000000140 R08: 0000000000000001 R09: 0000000000000000
R10: ffff88805c0fd43b R11: 0000000000000000 R12: ffffffff81e9646f
R13: 0000000000000001 R14: 0000000000000002 R15: 0000000000000000
FS:  00007f81934076c0(0000) GS:ffff88812218d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fff83a1bf98 CR3: 000000002efbe000 CR4: 00000000003526f0
----------------
Code disassembly (best guess):
   0:	00 00                	add    %al,(%rax)
   2:	0f 1f 00             	nopl   (%rax)
   5:	90                   	nop
   6:	90                   	nop
   7:	90                   	nop
   8:	90                   	nop
   9:	90                   	nop
   a:	90                   	nop
   b:	90                   	nop
   c:	90                   	nop
   d:	90                   	nop
   e:	90                   	nop
   f:	90                   	nop
  10:	90                   	nop
  11:	90                   	nop
  12:	90                   	nop
  13:	90                   	nop
  14:	90                   	nop
  15:	0f 1f 40 d6          	nopl   -0x2a(%rax)
  19:	48 b8 00 00 00 00 00 	movabs $0xdffffc0000000000,%rax
  20:	fc ff df
  23:	48 c1 ef 03          	shr    $0x3,%rdi
  27:	48 01 c7             	add    %rax,%rdi
* 2a:	0f b6 07             	movzbl (%rdi),%eax <-- trapping instruction
  2d:	3c 07                	cmp    $0x7,%al
  2f:	0f 96 c0             	setbe  %al
  32:	e9 8e e8 81 09       	jmp    0x981e8c5
  37:	66                   	data16
  38:	66                   	data16
  39:	2e                   	cs
  3a:	0f                   	.byte 0xf
  3b:	1f                   	(bad)
  3c:	84 00                	test   %al,(%rax)


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
