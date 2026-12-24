Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145993;
	b=vaUXKDzP4110g3qvvHEqnNWrsULM00NnInGWkgZtzWJpsEFIghz61WDkQPc+xK2jOctJ
	 tgKK2naSaNnWrDFUpqdA3dgc4eTlYMlgFl/pcmO/zMxlqM/toTHSTR229iDBWVxJQZrRX
	 5cRqiXXpOWHRmzfKFUHJ3v7MM8/RQpD9p+/mj22pfK/OoKr7GyL7KAZMmGhSx9UsSX+h0
	 23Aihr3bNB2v3L3HBgLqkEP/1BhwPnYJpTLUykZuenMvuVUBsf3fOXfxWEhDOB0gh0lmv
	 rag4EaBjZUn3SmP4OGpita92rWDW0ajf0pC/daakYxAFHSl9TTun8vJkm4bX10YikyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145993;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=KrnXAf7EL6gFXssfeKoAtTspS+dpmbM8XZnuBhARlS0=;
	b=bA8F4/aWlFtsPcrvPE6hTdO3OdDuDfsk1UcM02eXDiYJetjePeDxNc/G40vPa1ra1yBS
	 0HhZ/lYta8NrXthDFvDHc40E5Xt3D+uQoVc71wmdDDAQvfDSJD7fH00b+ylIrWRADJZ1y
	 GwpDkVOEctJ3egH7VEU8c9RT28fVqtsYEQyma9ijEPflqGlhCE5y7L/pnxsoT+XSh2e+V
	 Oupz6E6QETmqCS65I+M6McbdSCrrL9/QnWxyG7JAr7tUX3by42KqXzQzg91qMAGnM6atd
	 0OVY+M6eQQql53xFfqTPtF6yaZ5W2E9sFr3YWtqU1jyIGe+qlYia5l4X3bRgVPuEbKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF58606A31F
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 20:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c55ba309c2so3452891b6e.1
        for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 12:59:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145991; x=1798750791;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KrnXAf7EL6gFXssfeKoAtTspS+dpmbM8XZnuBhARlS0=;
        b=BOP9VxUf0RZUO9CmIxKfnElJiGi75CousKI3XETwFDQaGK9bJyuQhKSPce/wn4EB+S
         PLXY2K06EIHPSkfHZc78xwemhtgiGQiLORQJYKdCBcPElP1jWOBBia6iBKjAuhA80Wfp
         RsKmjrHQAFgT0KJzx2Ig1dbprAMzgwlOD3Kzgw/kaRO7gx+VyJoxbLeNigLSx0bT9lcG
         K5+Sv/XU5J0rx56UrR+FM8Gfn+uc8+45MxkywQdHS0TB+jorYdSwzg/KtaidIJTo9S2e
         AEAyTSiE5JsjeFJ79ryImd0Q5vGenGo0FJlKpzDvC1llWwIZuzhfawmsUPeq6iZZpeua
         rhbw==
X-Forwarded-Encrypted: i=1; AL+hErGZcU99hMbNBOz02bAFdz9oH4nCtBbL3sm6KbIRJiPjZFsmhc7N5kf/PCpZ8tFe1L+xdeKw5eZTOSqAOg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFX/96jdNZEd5CB4i4cSogFMGxHL/1L1s0Wn31oyhzESDMhhKZv
	hG7gsXguiuWiJRBB+PWAXPjks03NUG0EDrfgSSNtjyBzmc5CvUdyoYvoM8Do4ET4z1Ee+4jyIrB
	fFrhenSrWZIZ3l6zDDYWCz7wJ8kFZVT3Yh4qhVh2pEVpdbSaZPyJG4IeiqBo=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:15a4:b0:571:846e:6f06 with SMTP id
 5614622812f47-5899c4bfaa4mr9133242b6e.21.1798145991757; Thu, 24 Dec 2026
 12:59:51 -0800 (PST)
Date: Thu, 24 Dec 2026 12:59:51 -0800
In-Reply-To: <6a5ca0b7.f1649fcc.2a4208.03f3.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d87c7.c821cf8b.1dec71.0007.GAE@google.com>
Subject: Re: [syzbot] [kernfs?] possible deadlock in kernfs_remove_by_name_ns (2)
From: syzbot <syzbot+b50eba6bf6cd3f8ba7d0@syzkaller.appspotmail.com>
To: axboe@kernel.dk, driver-core@lists.linux.dev, edumazet@google.com, 
	gregkh@linuxfoundation.org, kartikey406@gmail.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, tj@kernel.org
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    4fce10a18a46 sctp: clear stale outbound stream state on sh..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/davem/net.git
console output: https://syzkaller.appspot.com/x/log.txt?x=169b9983580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3f83448d85e38917
dashboard link: https://syzkaller.appspot.com/bug?extid=b50eba6bf6cd3f8ba7d0
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13569773580000

The issue was bisected by AI to:

commit 9280e6edf65662b6aafc8b704ad065b54c08b519
Author: Deepanshu Kartikey <kartikey406@gmail.com>
Date:   Sun Jun 21 23:52:55 2026 +0000

    nbd: don't warn when reclassifying a busy socket lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=5f769fbd-3d8d-4a07-b7ac-a6c7dc248712

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b50eba6bf6cd3f8ba7d0@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

block nbd0: reconnected socket
syz-executor373 (6067): drop_caches: 3
block nbd0: NBD_DISCONNECT
block nbd0: Disconnected due to user request.
block nbd0: shutting down sockets
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor373/6067 is trying to acquire lock:
ffff88801d6e4980 (&root->kernfs_rwsem){++++}-{4:4}, at: kernfs_remove_by_name_ns+0x4e/0x140 fs/kernfs/dir.c:1844

but task is already holding lock:
ffff88801d6e4aa0 (&root->kernfs_supers_rwsem){++++}-{4:4}, at: kernfs_remove_by_name_ns+0x3f/0x140 fs/kernfs/dir.c:1843

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #10 (&root->kernfs_supers_rwsem){++++}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       kernfs_remove_by_name_ns+0x3f/0x140 fs/kernfs/dir.c:1843
       sysfs_slab_add+0x51/0x260 mm/slub.c:9858
       slab_late_init+0x7f/0x120 mm/slub.c:9987
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #9 (slab_mutex){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       kmem_cache_destroy+0x73/0x180 mm/slab_common.c:565
       wg_ratelimiter_uninit+0x94/0xb0 drivers/net/wireguard/ratelimiter.c:218
       wg_destruct+0x223/0x310 drivers/net/wireguard/device.c:262
       netdev_run_todo+0xf1f/0x1140 net/core/dev.c:12188
       default_device_exit_batch+0x691/0x920 net/core/dev.c:13696
       ops_exit_list net/core/net_namespace.c:206 [inline]
       ops_undo_list+0x4d7/0x8f0 net/core/net_namespace.c:253
       cleanup_net+0x578/0x810 net/core/net_namespace.c:713
       process_one_work kernel/workqueue.c:3522 [inline]
       process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
       kthread+0x38c/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #8 (cpu_hotplug_lock){++++}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read include/linux/percpu-rwsem.h:77 [inline]
       cpus_read_lock+0x3d/0x160 kernel/cpu.c:490
       cpus_read_batch_lock kernel/jump_label.c:190 [inline]
       class_cpus_read_batch_lock_constructor kernel/jump_label.c:203 [inline]
       static_key_slow_inc+0x2d/0x70 kernel/jump_label.c:276
       nbd_genl_reconnect_sock_cb+0x6a2/0xbc0 drivers/block/nbd.c:1378
       nbd_genl_foreach_sock+0x265/0x450 drivers/block/nbd.c:2153
       nbd_genl_reconfigure+0xbbb/0x1040 drivers/block/nbd.c:2478
       genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1116
       genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
       genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1211
       netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
       genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
       netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
       netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
       netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
       sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
       __sock_sendmsg net/socket.c:816 [inline]
       __sys_sendto+0x435/0x5c0 net/socket.c:2281
       __do_sys_sendto net/socket.c:2288 [inline]
       __se_sys_sendto net/socket.c:2284 [inline]
       __x64_sys_sendto+0xde/0x100 net/socket.c:2284
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #7 (&nsock->tx_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
       nbd_queue_rq+0x373/0xff0 drivers/block/nbd.c:1207
       __blk_mq_issue_directly block/blk-mq.c:2718 [inline]
       blk_mq_try_issue_directly+0x3f4/0x880 block/blk-mq.c:2778
       blk_mq_submit_bio+0x2122/0x2eb0 block/blk-mq.c:3242
       __submit_bio_noacct_mq block/blk-core.c:755 [inline]
       submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
       bh_submit fs/buffer.c:1162 [inline]
       block_read_full_folio+0x83a/0x8c0 fs/buffer.c:2386
       filemap_read_folio+0x12c/0x3a0 mm/filemap.c:2550
       do_read_cache_folio+0x354/0x590 mm/filemap.c:4191
       read_mapping_folio include/linux/pagemap.h:1012 [inline]
       read_part_sector+0xb6/0x2b0 block/partitions/core.c:724
       adfspart_check_ICS+0xb1/0x960 block/partitions/acorn.c:357
       check_partition block/partitions/core.c:143 [inline]
       blk_add_partitions block/partitions/core.c:591 [inline]
       bdev_disk_changed+0x83a/0x1b40 block/partitions/core.c:695
       blkdev_get_whole+0x355/0x600 block/bdev.c:780
       bdev_open+0x33a/0xe10 block/bdev.c:989
       blkdev_open+0x3a9/0x510 block/fops.c:680
       do_dentry_open+0x80e/0x1360 fs/open.c:1010
       vfs_open_consume+0x4a/0x350 fs/open.c:1141
       do_open fs/namei.c:4973 [inline]
       path_openat+0x1755/0x20e0 fs/namei.c:5138
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (&cmd->lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_queue_rq+0xc1/0xff0 drivers/block/nbd.c:1199
       __blk_mq_issue_directly block/blk-mq.c:2718 [inline]
       blk_mq_try_issue_directly+0x3f4/0x880 block/blk-mq.c:2778
       blk_mq_submit_bio+0x2122/0x2eb0 block/blk-mq.c:3242
       __submit_bio_noacct_mq block/blk-core.c:755 [inline]
       submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
       bh_submit fs/buffer.c:1162 [inline]
       block_read_full_folio+0x83a/0x8c0 fs/buffer.c:2386
       filemap_read_folio+0x12c/0x3a0 mm/filemap.c:2550
       do_read_cache_folio+0x354/0x590 mm/filemap.c:4191
       read_mapping_folio include/linux/pagemap.h:1012 [inline]
       read_part_sector+0xb6/0x2b0 block/partitions/core.c:724
       adfspart_check_ICS+0xb1/0x960 block/partitions/acorn.c:357
       check_partition block/partitions/core.c:143 [inline]
       blk_add_partitions block/partitions/core.c:591 [inline]
       bdev_disk_changed+0x83a/0x1b40 block/partitions/core.c:695
       blkdev_get_whole+0x355/0x600 block/bdev.c:780
       bdev_open+0x33a/0xe10 block/bdev.c:989
       blkdev_open+0x3a9/0x510 block/fops.c:680
       do_dentry_open+0x80e/0x1360 fs/open.c:1010
       vfs_open_consume+0x4a/0x350 fs/open.c:1141
       do_open fs/namei.c:4973 [inline]
       path_openat+0x1755/0x20e0 fs/namei.c:5138
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #5 (set->srcu){.+.+}-{0:0}:
       srcu_lock_sync include/linux/srcu.h:261 [inline]
       __synchronize_srcu+0xca/0x2f0 kernel/rcu/srcutree.c:1686
       elevator_switch+0x1e8/0x7b0 block/elevator.c:576
       elevator_change+0x2fa/0x480 block/elevator.c:681
       elevator_set_default+0x375/0x440 block/elevator.c:754
       blk_register_queue+0x404/0x4f0 block/blk-sysfs.c:992
       __add_disk+0x6b8/0xdb0 block/genhd.c:531
       add_disk_fwnode+0x100/0x3a0 block/genhd.c:600
       add_disk include/linux/blkdev.h:799 [inline]
       nbd_dev_add+0x733/0xb60 drivers/block/nbd.c:2027
       nbd_init+0x168/0x1f0 drivers/block/nbd.c:2744
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #4 (&q->elevator_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       elevator_change+0x1af/0x480 block/elevator.c:679
       elv_iosched_store+0x50e/0x630 block/elevator.c:831
       queue_attr_store+0x207/0x2b0 block/blk-sysfs.c:906
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:672
       ksys_write+0x150/0x270 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #3 (&q->q_usage_counter(io)#49){++++}-{0:0}:
       blk_alloc_queue+0x544/0x690 block/blk-core.c:503
       blk_mq_alloc_queue block/blk-mq.c:4471 [inline]
       __blk_mq_alloc_disk+0x194/0x390 block/blk-mq.c:4518
       nbd_dev_add+0x494/0xb60 drivers/block/nbd.c:1997
       nbd_init+0x168/0x1f0 drivers/block/nbd.c:2744
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #2 (fs_reclaim){+.+.}-{0:0}:
       __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
       fs_reclaim_acquire+0x71/0x100 mm/page_alloc.c:4402
       might_alloc include/linux/sched/mm.h:289 [inline]
       slab_pre_alloc_hook mm/slub.c:4673 [inline]
       slab_alloc_node mm/slub.c:5011 [inline]
       kmem_cache_alloc_noprof+0x5f/0x600 mm/slub.c:5047
       __kernfs_iattrs+0xe1/0x520 fs/kernfs/inode.c:52
       kernfs_iattrs fs/kernfs/inode.c:88 [inline]
       __kernfs_setattr+0x4a/0x400 fs/kernfs/inode.c:101
       kernfs_iop_setattr+0x3c9/0x5e0 fs/kernfs/inode.c:201
       notify_change+0xd76/0x10a0 fs/attr.c:560
       do_truncate+0x1c2/0x250 fs/open.c:68
       handle_truncate fs/namei.c:4410 [inline]
       do_open fs/namei.c:4977 [inline]
       path_openat+0x18f3/0x20e0 fs/namei.c:5138
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&root->kernfs_iattr_rwsem){++++}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       class_rwsem_read_constructor include/linux/rwsem.h:259 [inline]
       kernfs_init_inode+0x125/0x620 fs/kernfs/inode.c:329
       kernfs_get_inode_locked+0x1c9/0x210 fs/kernfs/inode.c:426
       kernfs_fill_super fs/kernfs/mount.c:328 [inline]
       kernfs_get_tree+0x5ff/0xa00 fs/kernfs/mount.c:413
       vfs_get_tree+0x92/0x2a0 fs/super.c:2168
       fc_mount fs/namespace.c:1306 [inline]
       do_new_mount_fc fs/namespace.c:4084 [inline]
       do_new_mount+0x319/0xc10 fs/namespace.c:4160
       do_mount fs/namespace.c:4524 [inline]
       __do_sys_mount fs/namespace.c:4751 [inline]
       __se_sys_mount+0x31d/0x420 fs/namespace.c:4728
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&root->kernfs_rwsem){++++}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       down_write+0x91/0x200 kernel/locking/rwsem.c:1641
       kernfs_remove_by_name_ns+0x4e/0x140 fs/kernfs/dir.c:1844
       nbd_config_put+0x35b/0x7e0 drivers/block/nbd.c:1485
       nbd_genl_disconnect+0x4b7/0x590 drivers/block/nbd.c:2376
       genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1116
       genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
       genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1211
       netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
       genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
       netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
       netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
       netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
       sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
       __sock_sendmsg net/socket.c:816 [inline]
       __sys_sendto+0x435/0x5c0 net/socket.c:2281
       __do_sys_sendto net/socket.c:2288 [inline]
       __se_sys_sendto net/socket.c:2284 [inline]
       __x64_sys_sendto+0xde/0x100 net/socket.c:2284
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &root->kernfs_rwsem --> slab_mutex --> &root->kernfs_supers_rwsem

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&root->kernfs_supers_rwsem);
                               lock(slab_mutex);
                               lock(&root->kernfs_supers_rwsem);
  lock(&root->kernfs_rwsem);

 *** DEADLOCK ***

locks held by syz-executor373/6067: 4, on CPU#0:
 #0: ffffffff91909728 (cb_lock){++++}-{4:4}, at: genl_rcv+0x19/0x40 net/netlink/genetlink.c:1219
 #1: ffffffff91909560 (genl_mutex){+.+.}-{4:4}, at: genl_lock net/netlink/genetlink.c:35 [inline]
 #1: ffffffff91909560 (genl_mutex){+.+.}-{4:4}, at: genl_op_lock net/netlink/genetlink.c:60 [inline]
 #1: ffffffff91909560 (genl_mutex){+.+.}-{4:4}, at: genl_rcv_msg+0x10b/0x7a0 net/netlink/genetlink.c:1210
 #2: ffff888028542a60 (&nbd->config_lock){+.+.}-{4:4}, at: refcount_dec_and_mutex_lock+0x30/0xa0 lib/refcount.c:127
 #3: ffff88801d6e4aa0 (&root->kernfs_supers_rwsem){++++}-{4:4}, at: kernfs_remove_by_name_ns+0x3f/0x140 fs/kernfs/dir.c:1843

stack backtrace:
CPU: 0 UID: 0 PID: 6067 Comm: syz-executor373 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 down_write+0x91/0x200 kernel/locking/rwsem.c:1641
 kernfs_remove_by_name_ns+0x4e/0x140 fs/kernfs/dir.c:1844
 nbd_config_put+0x35b/0x7e0 drivers/block/nbd.c:1485
 nbd_genl_disconnect+0x4b7/0x590 drivers/block/nbd.c:2376
 genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1116
 genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
 genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1211
 netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
 genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ff36fd8e45e
Code: 08 0f 85 f5 e2 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007ffd521082e8 EFLAGS: 00000246 ORIG_RAX: 000000000000002c
RAX: ffffffffffffffda RBX: 0000555590e8d400 RCX: 00007ff36fd8e45e
RDX: 000000000000001c RSI: 00007ffd52108420 RDI: 0000000000000003
RBP: 0000000000000005 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000004
R13: 0000000000000006 R14: 00007ff36fdde056 R15: 00007ffd52108418
 </TASK>
nbd0: detected capacity change from 0 to 2048
ldm_validate_partition_table(): Disk read failed.
Dev nbd0: unable to read RDB block 0
 nbd0: unable to read partition table
block nbd0: reconnected socket
syz-executor373 (6067): drop_caches: 3
block nbd0: NBD_DISCONNECT
block nbd0: Disconnected due to user request.
block nbd0: shutting down sockets
