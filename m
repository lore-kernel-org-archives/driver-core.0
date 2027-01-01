Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767153;
	b=y26LOKq+c+1Jm2gR63XLEM7xkkLeLa6dNMxfWoauamEP2ddTtJbIWBI+6BxAhXpf06vQ
	 liszkr/5F6r4a/yKIgBEizqdAt/O93GemACY20ZFD0WUl72Y+7j9Cwoj8aOh6fng/x2IC
	 ve2xgyVhE+awW8RI0INcQgR0TVwkyHG8KPuZxUpcL9mvKOcJhEzrnaymuoW0q8CAn6UUu
	 k2VCTDVCKKnKmGHto6DjNtKvGLz4Z4IHAAGMz6qCTBfnrV6UfrY5Z9t9Mb3S+g2Cs4eKP
	 atX2axwd1gdGS2eOrdk7pkK81ugW8tdxGnt1BTzNId2HR6uCbO1c0MUQ2vb5ajFsefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767153;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=o8gUjMgsojn2i1WGfr9XwFV2QQpPtwqRrwgyccXvHBY=;
	b=ARGCpfR/yUouNca3U9p99tBQpHuYqhwrNm/X52+xT2VbBWraYZvw+fIgZuSqjHlEj0wt
	 zZ3jbmvxSu3WqtzedF5F0xs3e19TNavfXJn6wjUAkRWzN1qO/sXiYCoCr1vlztSs78Vm/
	 qoJieSv1NOJjYeNW6LhZc8zkZvpJ/3HFC2LUHwZ23fIPv8UqKxtRwQGfiMnoXnuxaydUr
	 G6d/tYvGzoDcIqibrDbHZKbrP9mfRpVBS8AtGnr1b3a9Vj4/b9imb2KmKdXzitrhBLQtr
	 18l6aU7cvaBHgdL3DQBJTTYP83B6MVex9Nd6VlbGBTvOaVfYDcL6QgtYXMds/s1jzJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885FE606A683
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 01:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885FE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-59542d21b00so3355269b6e.3
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 17:32:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798767152; x=1799371952;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o8gUjMgsojn2i1WGfr9XwFV2QQpPtwqRrwgyccXvHBY=;
        b=jLXExbsf+9rZ5O/hzzT0MXhSo1PLPuapJmy0FHnvjzhjlR5UF1k/mJNolj1QXD7tKZ
         HedBEEo6YDI+D3oair26pumrAulT9hdc4q1IDZsaEvM/tjKIEJzdo48yFfOiS/EbbRr8
         HO+ntDwTOu9ccm22YWhVPyNK0rBPluDcxw+uCGDIEipQRKkG+1Faq97YjvFJpLSYnn9f
         zhCXlyyKQSPBiMcfEUe+GopCS8LOkrpMB43kDOL759SOI7O45hvy9MHp1TipfMsohtGf
         2HnFMs1bX5aumMgD4pxxcyFKdKaWiMDxdCwKMRzKz5JHjW0gvu8d2JzEwOUxhMaDhzID
         RCGw==
X-Forwarded-Encrypted: i=1; AL+hErF7BxZtYcmIGfhBzEGYhN19zEn4CbwkksqdoE5Hkt4wncaSUv5rCjbPErfOfyJec+83OEb9wQ0psnfhLA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFB/AzuvFFtNRriIaXkg0NVj/HXeobpMIqNbu3janZooO0KRj8c
	StF7lxoIUcTMaQBoKMs7Xss9WSWQmdsZT0SEig5MhKsSBlu/s97GC29Pe8UAtsehOLE28JPSI+r
	vpL5lp5W8pkTrVvNrpoiaQPJ+JgIasVAxWZW/TMuSCSCzUn1JuIjkvIB6gSM=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a1b:b0:598:ab90:3d40 with SMTP id
 5614622812f47-598ab903fbfmr4181158b6e.4.1798767152622; Thu, 31 Dec 2026
 17:32:32 -0800 (PST)
Date: Thu, 31 Dec 2026 17:32:32 -0800
In-Reply-To: <6b348702.be6d0952.1f44bd.0027.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b370230.2bb10d91.2b21c9.0297.GAE@google.com>
Subject: Re: [syzbot] [wireless?] general protection fault in
 __simple_recursive_removal (3)
From: syzbot <syzbot+e702b8d949d476344187@syzkaller.appspotmail.com>
To: benjamin.berg@intel.com, dakr@kernel.org, driver-core@lists.linux.dev, 
	gregkh@linuxfoundation.org, gregory.greenman@intel.com, johan@kernel.org, 
	johannes.berg@intel.com, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, miriam.rachel.korenblit@intel.com, 
	netdev@vger.kernel.org, rafael@kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    98540d5e5c12 Merge tag 'exfat-for-7.5-rc1' of git://git.ke..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=16a2e075580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=465b6c0a6f7d237e
dashboard link: https://syzkaller.appspot.com/bug?extid=e702b8d949d476344187
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15646f83580000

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

==================================================================
BUG: KASAN: slab-use-after-free in instrument_atomic_read_write include/linux/instrumented.h:112 [inline]
BUG: KASAN: slab-use-after-free in atomic_long_inc include/linux/atomic/atomic-instrumented.h:3591 [inline]
BUG: KASAN: slab-use-after-free in dget include/linux/dcache.h:549 [inline]
BUG: KASAN: slab-use-after-free in __simple_recursive_removal+0x42/0x5c0 fs/libfs.c:576
Write of size 8 at addr ffff888073926d80 by task syz-executor956/6072

CPU: 0 UID: 0 PID: 6072 Comm: syz-executor956 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x13d/0x4b0 mm/kasan/report.c:482
 kasan_report+0xdf/0x1c0 mm/kasan/report.c:595
 check_region_inline mm/kasan/generic.c:186 [inline]
 kasan_check_range+0x10f/0x1e0 mm/kasan/generic.c:200
 instrument_atomic_read_write include/linux/instrumented.h:112 [inline]
 atomic_long_inc include/linux/atomic/atomic-instrumented.h:3591 [inline]
 dget include/linux/dcache.h:549 [inline]
 __simple_recursive_removal+0x42/0x5c0 fs/libfs.c:576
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
 __sys_sendto+0x49e/0x4f0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xe0/0x1c0 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x780 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f24f0d7e977
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffccbd1abc0 EFLAGS: 00000202 ORIG_RAX: 000000000000002c
RAX: ffffffffffffffda RBX: 000055558ec45400 RCX: 00007f24f0d7e977
RDX: 000000000000001c RSI: 00007ffccbd1d0d0 RDI: 0000000000000003
RBP: 00007ffccbd1cfd0 R08: 00007ffccbd1ac14 R09: 000000000000000c
R10: 0000000000000000 R11: 0000000000000202 R12: 00007f24f0dba1fd
R13: 00007ffccbd1d0d0 R14: 00000000000007d0 R15: 00007f24f0dba1e8
 </TASK>

Allocated by task 6072:
 kasan_save_stack+0x30/0x50 mm/kasan/common.c:57
 kasan_save_track+0x14/0x40 mm/kasan/common.c:79
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x89/0x90 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:258 [inline]
 slab_post_alloc_hook mm/slub.c:4769 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 kmem_cache_alloc_lru_noprof+0x265/0x6a0 mm/slub.c:5126
 __d_alloc+0x2c/0x260 fs/dcache.c:2220
 d_alloc+0x4a/0x200 fs/dcache.c:2326
 lookup_one_qstr_excl+0x171/0x250 fs/namei.c:1842
 __start_dirop fs/namei.c:2984 [inline]
 start_dirop+0x59/0xb0 fs/namei.c:3006
 simple_start_creating+0xf9/0x110 fs/libfs.c:2285
 debugfs_start_creating.part.0+0x7b/0x150 fs/debugfs/inode.c:401
 debugfs_start_creating fs/debugfs/inode.c:375 [inline]
 debugfs_create_dir+0x6c/0x440 fs/debugfs/inode.c:581
 ieee80211_sta_debugfs_add+0x13b/0x950 net/mac80211/debugfs_sta.c:1291
 sta_info_insert_finish net/mac80211/sta_info.c:1083 [inline]
 sta_info_insert_rcu+0x19ab/0x33c0 net/mac80211/sta_info.c:1163
 sta_info_insert+0x16/0xd0 net/mac80211/sta_info.c:1168
 ieee80211_add_station+0x58e/0x980 net/mac80211/cfg.c:2990
 rdev_add_station net/wireless/rdev-ops.h:219 [inline]
 nl80211_new_station+0x15ae/0x24b0 net/wireless/nl80211.c:10219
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
 __sys_sendto+0x49e/0x4f0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xe0/0x1c0 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x780 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 27:
 kasan_save_stack+0x30/0x50 mm/kasan/common.c:57
 kasan_save_track+0x14/0x40 mm/kasan/common.c:79
 kasan_save_free_info+0x3b/0x60 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x73/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:240 [inline]
 slab_free_hook mm/slub.c:2807 [inline]
 slab_free mm/slub.c:6704 [inline]
 kmem_cache_free+0x297/0x6b0 mm/slub.c:6848
 rcu_do_batch kernel/rcu/tree.c:2651 [inline]
 rcu_core+0x5f0/0x1220 kernel/rcu/tree.c:2920
 handle_softirqs+0x216/0xa20 kernel/softirq.c:669
 run_ksoftirqd kernel/softirq.c:1141 [inline]
 run_ksoftirqd+0x38/0x60 kernel/softirq.c:1133
 smpboot_thread_fn+0x41f/0xb90 kernel/smpboot.c:162
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Last potentially related work creation:
 kasan_save_stack+0x30/0x50 mm/kasan/common.c:57
 __kasan_record_aux_stack+0xba/0xd0 mm/kasan/generic.c:561
 __call_rcu_common.constprop.0+0x7b/0x2b0 kernel/rcu/tree.c:3292
 dentry_free+0x167/0x2c0 fs/dcache.c:548
 dentry_kill+0x9d9/0x13a0 fs/dcache.c:1023
 finish_dput fs/dcache.c:1220 [inline]
 dput+0x194/0x3c0 fs/dcache.c:1261
 find_next_child+0x175/0x260 fs/libfs.c:567
 __simple_recursive_removal+0x2b8/0x5c0 fs/libfs.c:584
 debugfs_remove+0x5d/0x80 fs/debugfs/inode.c:792
 ieee80211_debugfs_remove_netdev net/mac80211/debugfs_netdev.c:1029 [inline]
 ieee80211_debugfs_recreate_netdev+0xb5/0x1790 net/mac80211/debugfs_netdev.c:1048
 drv_remove_interface+0x28f/0x610 net/mac80211/driver-ops.c:125
 __ieee80211_suspend+0xbc4/0x1310 net/mac80211/pm.c:169
 reset_write+0x7f/0x2a0 net/mac80211/debugfs.c:392
 short_proxy_write+0x133/0x1a0 fs/debugfs/file.c:384
 vfs_write+0x2aa/0x1040 fs/read_write.c:670
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x780 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888073926cc0
 which belongs to the cache dentry of size 344
The buggy address is located 192 bytes inside of
 freed 344-byte region [ffff888073926cc0, ffff888073926e18)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x73926
head: order:1 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
memcg:ffff888031e01101
flags: 0xfff00000000040(head|node=0|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 00fff00000000040 ffff88801dbdf280 dead000000000100 dead000000000122
raw: 0000000000000000 0000000200140014 00000000f5000000 ffff888031e01101
head: 00fff00000000040 ffff88801dbdf280 dead000000000100 dead000000000122
head: 0000000000000000 0000000200140014 00000000f5000000 ffff888031e01101
head: 00fff00000000001 ffffffffffffff81 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000002
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 1, migratetype Reclaimable, gfp_mask 0xd20d0(__GFP_RECLAIMABLE|__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5730, tgid 5730 (syz-executor), ts 90731215932
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0xfd/0x120 mm/page_alloc.c:1893
 prep_new_page mm/page_alloc.c:1901 [inline]
 get_page_from_freelist+0xf24/0x31b0 mm/page_alloc.c:4030
 __alloc_frozen_pages_noprof+0x2b0/0x3070 mm/page_alloc.c:5577
 alloc_slab_page mm/slub.c:3432 [inline]
 allocate_slab mm/slub.c:3547 [inline]
 new_slab+0xb1/0x6d0 mm/slub.c:3598
 refill_objects+0x109/0x440 mm/slub.c:7632
 refill_sheaf mm/slub.c:2962 [inline]
 __pcs_replace_empty_main+0x365/0x640 mm/slub.c:4871
 alloc_from_pcs mm/slub.c:4947 [inline]
 slab_alloc_node mm/slub.c:5081 [inline]
 kmem_cache_alloc_lru_noprof+0x4bb/0x6a0 mm/slub.c:5126
 __d_alloc+0x2c/0x260 fs/dcache.c:2220
 d_alloc_pseudo+0x1c/0xc0 fs/dcache.c:2431
 alloc_path_pseudo fs/file_table.c:407 [inline]
 alloc_file_pseudo+0x118/0x290 fs/file_table.c:423
 sock_alloc_file+0x50/0x210 net/socket.c:557
 sock_map_fd net/socket.c:587 [inline]
 __sys_socket+0x1c0/0x260 net/socket.c:1828
 __do_sys_socket net/socket.c:1833 [inline]
 __se_sys_socket net/socket.c:1831 [inline]
 __x64_sys_socket+0x72/0xb0 net/socket.c:1831
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x780 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
page last free pid 1 tgid 1 ts 20967587778 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1435 [inline]
 free_pages_prepare+0x586/0xe00 mm/page_alloc.c:1480
 __free_contig_range_common+0x14f/0x250 mm/page_alloc.c:7230
 debug_vm_pgtable_free_huge_page mm/debug_vm_pgtable.c:980 [inline]
 destroy_args+0xa8/0x770 mm/debug_vm_pgtable.c:993
 debug_vm_pgtable+0x1d69/0x3490 mm/debug_vm_pgtable.c:1368
 do_one_initcall+0xac/0x560 init/main.c:1422
 do_initcall_level init/main.c:1484 [inline]
 do_initcalls init/main.c:1500 [inline]
 do_basic_setup init/main.c:1520 [inline]
 kernel_init_freeable+0x733/0x7f0 init/main.c:1738
 kernel_init+0x21/0x1e0 init/main.c:1628
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Memory state around the buggy address:
 ffff888073926c80: fc fc fc fc fc fc fc fc fa fb fb fb fb fb fb fb
 ffff888073926d00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff888073926d80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^
 ffff888073926e00: fb fb fb fc fc fc fc fc fc fc fc 00 00 00 00 00
 ffff888073926e80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
==================================================================
