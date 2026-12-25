Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186477;
	b=iPDOHX+vSF4qsORlEoNBkEn81mUXqdQ4kzZ+F/zemiLSfO+kzdMBodSnhUCS3wr4tkrP
	 +5UEZdnnZ1K0+YDwm75BezlgMiFjsQQlGqkaljtjNDKPBJO0NtQ5KwBFVzyKlf1Nb1hSo
	 /LXAYSF0ZhIq0wgu3mrN214FwnvKjRjoTKJ0evj1SHyDjWgf6fo5mOnHs/L2gss1MVLaf
	 pcTMd8NGjBf/UCoTB3JJ3kOmf2UgeYrH6gkVToCB0QQLF89mKlxF6O7uHWG2Wgq4QqAek
	 d+UG+55tXAB0VcpzBAYvi2MvgGHRfcCIQOxl15UEO+PYDm1uTMoG8QEbGatultVPZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186477;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=vrj0LuhrUwjiibkCPzDRx33H17yjxAlNXAKyUQk6JJ4=;
	b=GTdLVyc/1pXtOXoikyDi1eVvy1HBz/NWLz+hNjsYc5IiIP3iEqG+TCguHm2G9Zx3zptt
	 hwSGTrlAxrB8rZNcmeCgu74FFaHJaJJ1sefoYVRHl7Aui8o/DYX2SlY7Ncem88RUAxz2Y
	 d+XGrtUYOR2sxv3snoH2PA1GfYu+pTEhrcgNLkVW6V3qBwTHMUG+4obNE3M7QXHjqbZMX
	 VVrKg5nQdYD9B3l+UPQdh3cx3m+jSl+C3TGEMp7qbuvmtW8krzDFR0cjOiSaox0H2EZYP
	 86cnOsw7DHssdpWKVNWNxBFIu00/6TvNISBXrBEpbFlCbFxNJ4ChY/xFRJNLMj1RmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00947606A31F
	for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 08:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00947606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-58b2e1bbb7aso957749b6e.1
        for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 00:14:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186476; x=1798791276;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vrj0LuhrUwjiibkCPzDRx33H17yjxAlNXAKyUQk6JJ4=;
        b=EHGvUW1gc0hNYd+ZWI/wyLaS9WN73kMgcUmvJq5rfmGww36DTyvCk1qSZYKqTEW3eI
         uSVH2SFHr5ZnqfKuMrBO+ct8hhRCY20xHpxtI0Zumu/wp9iE+wB8jnArRGxtI8z/6VLf
         JgTGQYAd35jdUk+2SWba0C/WqUsywnuHIL2UzV2eA92E4SGlUIl7YBCuA+uUeNVIMXf4
         rdcZW5578T/jJf0rqQv74WTjogNp1szVpoe6hiBU3MMPObhoe0dlWntOfEyn+4l1L2Pr
         5ebbCqD3DnOjYG+MMTnTYNs/R/uylZPuXH6Os8tMOdUdlsUV974qLFw374YssRd40Zse
         k77Q==
X-Forwarded-Encrypted: i=1; AL+hErGKeWOrAVwKBGIthfIf6Cu3P6E3qx9kItviFlnXq/8eZuDmQ3/vJtOCcSXSMfTrxtRa/q4duLF9IZ/mUQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyTN7NNDyo38rv8q3WXaifeLMzskhA2Mqo790qq+vhcN1866vG
	U++qtlC/6hsjWYjPSgVs8OhephuUZ5P/AVCrsDUcm1EgCFb3cxSg4N8THqlUJPqL8nQWu03l9Rf
	IzYgu+ceasd4Sz0tnU9XZSrhHzZNUBqhlWm8+qZdcgkfhZVdsBniqqKsav0s=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4704:b0:57e:6f22:6430 with SMTP id
 5614622812f47-589a04966a1mr10668281b6e.3.1798186476014; Fri, 25 Dec 2026
 00:14:36 -0800 (PST)
Date: Fri, 25 Dec 2026 00:14:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2e25eb.53970c4d.2a0f3.0024.GAE@google.com>
Subject: [syzbot] [kernfs?] possible deadlock in kernfs_init_inode
From: syzbot <syzbot+db44b1fc3d390a493475@syzkaller.appspotmail.com>
To: axboe@kernel.dk, driver-core@lists.linux.dev, edumazet@google.com, 
	gregkh@linuxfoundation.org, kartikey406@gmail.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, tj@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    1cc7d0da57c1 bnx2x: fix SGE page leak on 4K page systems
git tree:       net
console output: https://syzkaller.appspot.com/x/log.txt?x=1731e365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3f83448d85e38917
dashboard link: https://syzkaller.appspot.com/bug?extid=db44b1fc3d390a493475
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/4061c33624ac/disk-1cc7d0da.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/07dad7fc131b/vmlinux-1cc7d0da.xz
kernel image: https://storage.googleapis.com/syzbot-assets/58fdd2df5b2d/bzImage-1cc7d0da.xz

The issue was bisected by AI to:

commit 9280e6edf65662b6aafc8b704ad065b54c08b519
Author: Deepanshu Kartikey <kartikey406@gmail.com>
Date:   Sun Jun 21 23:52:55 2026 +0000

    nbd: don't warn when reclassifying a busy socket lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=75966c4d-cc78-49f6-9409-07ce38f8e57c

AI-generated root cause summary:
A circular locking dependency exists between kernfs_rwsem, kernfs_iattr_rwsem,
fs_reclaim, block/NBD locks, TCP socket lock (sk_lock-AF_INET6), and CPU hotplug
locks. Specifically, kernfs_iop_lookup() holds root->kernfs_rwsem (read) and
calls kernfs_get_inode_locked() -> kernfs_init_inode(), which acquires
root->kernfs_iattr_rwsem (read), while kernfs_iop_setattr() (and
kernfs_setattr()) hold root->kernfs_iattr_rwsem (write) across
__kernfs_iattrs(), which allocates via kmem_cache_zalloc(..., GFP_KERNEL) and
enters fs_reclaim despite __kernfs_iattrs() already being safe to invoke without
kernfs_iattr_rwsem. This transitively nests fs_reclaim under kernfs_rwsem,
violating kernfs's own documented rule against reclaimable allocations under
kernfs_rwsem and closing a cycle back to kernfs_rwsem through NBD block/freeze
locking, sk_lock-AF_INET6 (TCP_MD5SIG static_branch_inc -> cpus_read_lock), and
CPU hotplug sysfs registration (cpuhp_state_mutex -> kernfs_add_one).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=db44b1fc3d390a493475

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+db44b1fc3d390a493475@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz.4.3754/20759 is trying to acquire lock:
ffff88807e31d210 (&root->kernfs_iattr_rwsem){++++}-{4:4}, at: class_rwsem_read_constructor include/linux/rwsem.h:259 [inline]
ffff88807e31d210 (&root->kernfs_iattr_rwsem){++++}-{4:4}, at: kernfs_init_inode+0x125/0x620 fs/kernfs/inode.c:329

but task is already holding lock:
ffff88807e31d180 (&root->kernfs_rwsem){++++}-{4:4}, at: kernfs_iop_lookup+0x8a/0x360 fs/kernfs/dir.c:1257

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #10 (&root->kernfs_rwsem){++++}-{4:4}:
       down_write+0x91/0x200 kernel/locking/rwsem.c:1641
       kernfs_add_one+0x41/0x4b0 fs/kernfs/dir.c:838
       kernfs_create_dir_ns+0x1a1/0x230 fs/kernfs/dir.c:1139
       internal_create_group+0x440/0x1180 fs/sysfs/group.c:176
       cpuhp_invoke_callback+0x434/0x810 kernel/cpu.c:194
       cpuhp_issue_call+0x3f0/0x750 kernel/cpu.c:-1
       __cpuhp_setup_state_cpuslocked+0x3f4/0x6f0 kernel/cpu.c:2506
       __cpuhp_setup_state+0x3f/0x60 kernel/cpu.c:2535
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #9 (cpuhp_state_mutex){+.+.}-{4:4}:

-> #8 (cpu_hotplug_lock){++++}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read include/linux/percpu-rwsem.h:77 [inline]
       cpus_read_lock+0x3d/0x160 kernel/cpu.c:490
       cpus_read_batch_lock kernel/jump_label.c:190 [inline]
       class_cpus_read_batch_lock_constructor kernel/jump_label.c:203 [inline]
       static_key_slow_inc+0x2d/0x70 kernel/jump_label.c:276
       tcp_md5_do_add+0x1d4/0x390 net/ipv4/tcp_ipv4.c:1451
       tcp_v6_parse_md5_keys+0x550/0x670 net/ipv6/tcp_ipv6.c:-1
       do_tcp_setsockopt+0x123c/0x1f70 net/ipv4/tcp.c:4136
       do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2397
       __sys_setsockopt net/socket.c:2422 [inline]
       __do_sys_setsockopt net/socket.c:2428 [inline]
       __se_sys_setsockopt net/socket.c:2425 [inline]
       __x64_sys_setsockopt+0x154/0x1b0 net/socket.c:2425
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #7 (sk_lock-AF_INET6){+.+.}-{0:0}:
       lock_sock_nested+0x41/0x100 net/core/sock.c:3927
       lock_sock include/net/sock.h:1743 [inline]
       inet_shutdown+0x6a/0x390 net/ipv4/af_inet.c:913
       nbd_mark_nsock_dead+0x2cb/0x550 drivers/block/nbd.c:319
       sock_shutdown+0x15e/0x260 drivers/block/nbd.c:420
       nbd_clear_sock+0x24/0x170 drivers/block/nbd.c:1464
       nbd_config_put+0x477/0x7e0 drivers/block/nbd.c:1493
       nbd_genl_connect+0x19b8/0x1cd0 drivers/block/nbd.c:2320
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
       ____sys_sendmsg+0x49f/0x790 net/socket.c:2711
       ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2768
       __sys_sendmsg net/socket.c:2800 [inline]
       __do_sys_sendmsg net/socket.c:2805 [inline]
       __se_sys_sendmsg net/socket.c:2803 [inline]
       __x64_sys_sendmsg+0x1c4/0x290 net/socket.c:2803
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (&nsock->tx_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
       nbd_queue_rq+0x373/0xff0 drivers/block/nbd.c:1207
       blk_mq_dispatch_rq_list+0xa3c/0x1960 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3522 [inline]
       process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
       kthread+0x38c/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #5 (&cmd->lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_queue_rq+0xc1/0xff0 drivers/block/nbd.c:1199
       blk_mq_dispatch_rq_list+0xa3c/0x1960 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3522 [inline]
       process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
       kthread+0x38c/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #4 (set->srcu){.+.+}-{0:0}:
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

-> #3 (&q->elevator_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       elevator_change+0x1af/0x480 block/elevator.c:679
       elevator_set_none+0xb5/0x140 block/elevator.c:769
       blk_mq_elv_switch_none block/blk-mq.c:5171 [inline]
       __blk_mq_update_nr_hw_queues block/blk-mq.c:5216 [inline]
       blk_mq_update_nr_hw_queues+0x60b/0x1b70 block/blk-mq.c:5284
       nbd_start_device+0x189/0xb30 drivers/block/nbd.c:1531
       nbd_genl_connect+0x167d/0x1cd0 drivers/block/nbd.c:2311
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
       ____sys_sendmsg+0x49f/0x790 net/socket.c:2711
       ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2768
       __sys_sendmsg net/socket.c:2800 [inline]
       __do_sys_sendmsg net/socket.c:2805 [inline]
       __se_sys_sendmsg net/socket.c:2803 [inline]
       __x64_sys_sendmsg+0x1c4/0x290 net/socket.c:2803
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&q->q_usage_counter(io)#49){++++}-{0:0}:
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

-> #1 (fs_reclaim){+.+.}-{0:0}:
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

-> #0 (&root->kernfs_iattr_rwsem){++++}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       class_rwsem_read_constructor include/linux/rwsem.h:259 [inline]
       kernfs_init_inode+0x125/0x620 fs/kernfs/inode.c:329
       kernfs_get_inode_locked+0x1c9/0x210 fs/kernfs/inode.c:426
       kernfs_iop_lookup+0x255/0x360 fs/kernfs/dir.c:1273
       finish_lookup fs/namei.c:1941 [inline]
       lookup_open+0x816/0x16e0 fs/namei.c:4660
       open_last_lookups fs/namei.c:4896 [inline]
       path_openat+0x7a5/0x20e0 fs/namei.c:5135
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &root->kernfs_iattr_rwsem --> cpuhp_state_mutex --> &root->kernfs_rwsem

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&root->kernfs_rwsem);
                               lock(cpuhp_state_mutex);
                               lock(&root->kernfs_rwsem);
  rlock(&root->kernfs_iattr_rwsem);

 *** DEADLOCK ***

locks held by syz.4.3754/20759: 3, on CPU#1:
 #0: ffff888078f7c600 (&type->i_mutex_dir_key#7/1){++++}-{4:4}, at: inode_lock_shared_nested include/linux/fs.h:1081 [inline]
 #0: ffff888078f7c600 (&type->i_mutex_dir_key#7/1){++++}-{4:4}, at: lookup_open+0x232/0x16e0 fs/namei.c:4591
 #1: ffff888076415b00 (DCACHE_PAR_LOOKUP#8){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffff888076415b00 (DCACHE_PAR_LOOKUP#8){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffff888076415b00 (DCACHE_PAR_LOOKUP#8){+.+.}-{0:0}, at: __d_alloc_parallel+0x3e1/0x1740 fs/dcache.c:3040
 #2: ffff88807e31d180 (&root->kernfs_rwsem){++++}-{4:4}, at: kernfs_iop_lookup+0x8a/0x360 fs/kernfs/dir.c:1257

stack backtrace:
CPU: 1 UID: 0 PID: 20759 Comm: syz.4.3754 Not tainted syzkaller #0 PREEMPT(full) 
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
 down_read+0x45/0x320 kernel/locking/rwsem.c:1584
 class_rwsem_read_constructor include/linux/rwsem.h:259 [inline]
 kernfs_init_inode+0x125/0x620 fs/kernfs/inode.c:329
 kernfs_get_inode_locked+0x1c9/0x210 fs/kernfs/inode.c:426
 kernfs_iop_lookup+0x255/0x360 fs/kernfs/dir.c:1273
 finish_lookup fs/namei.c:1941 [inline]
 lookup_open+0x816/0x16e0 fs/namei.c:4660
 open_last_lookups fs/namei.c:4896 [inline]
 path_openat+0x7a5/0x20e0 fs/namei.c:5135
 do_file_open+0x23e/0x4a0 fs/namei.c:5167
 do_sys_openat2+0x115/0x200 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_openat fs/open.c:1523 [inline]
 __se_sys_openat fs/open.c:1518 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1518
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f8eac3a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f8ead27f028 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007f8eac635fa0 RCX: 00007f8eac3a9c99
RDX: 0000000000000000 RSI: 0000200000000580 RDI: 0000000000000006
RBP: 00007f8eac43d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f8eac636038 R14: 00007f8eac635fa0 R15: 00007fffca93b078
 </TASK>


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
