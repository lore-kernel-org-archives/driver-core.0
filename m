Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129490;
	b=QQEopfj9ocU7XEF5TUWmaC0ZHjmkmJYqGqMltavU7x3PbEPgibXqdve3uVBevVEfNYdE
	 mI8pz8hUBp4mEwo6GyQlo2W9H1C4ZrsLUg7vbeygYpTYjY6Ba2uOMeATbLAgjAnQ/6Y9i
	 f0HxyV8tFNKxaCkD9O/JiSXBVs1tBsNpGhYWvOLANhp7iOra58ghRsdB1XA7M9iuQt7u0
	 XRV2Mr79aUQN/CD5GNSuHaKASb8Zwzjg25sOcl2y+Y3pvZWKq1fZ9JrecJUSOaxWBmajg
	 1p+c+daNpn9pJI+YLR2ACJE/EFpvK9FtOgr2PRZXc6eYEcoVXq8KbVGYUDg4O/PwW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129490;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=fBbvo0QckKKov8R3ga6S1WS+plH3fjRb82gUHzlXZrM=;
	b=kiREVKSa07dh8kGaLvZiWRWNANRDHNCM4hFJAYTibp7c60KRTX8IWOaxT40Kywdas9u2
	 NJaNjc6/RkW1zXBckV//EwdlZ90eIgXxRlAXoIeS5QNnEMCxONoK+BZeIid4vwpBBaC0q
	 5wrUbILcad4MVUkutiSWmgIAi1FaGcYKr5zF9+klY66ZSh+1Dq2OukOWuf+GdMfY2sExq
	 n4EiXc2Itfbhz7CAHnAYJaqkLbRzHrtNWZTEteMHZOel28sedLptfT0YdeCr3X3+EENj/
	 IaYKwQk/suX6//kmObeHTaHR/QNNnMEca101JQddlUQ/M/uJgaK7PDnPbUPqyCjCImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1C2606A31A
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 16:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-5866c498471so242274b6e.1
        for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 08:24:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798129489; x=1798734289;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBbvo0QckKKov8R3ga6S1WS+plH3fjRb82gUHzlXZrM=;
        b=KQ7FX/Xb999ya66FtglDycyUgZ39Br2O/53j91MTlZKYLGk5FPazEN0YzZyHCdtlq8
         Ok/zpO/Kr/aYBUseFqX9lDXvCdDPrOIQ69zB9hi1kU+Gu9LFO7ashZ7f09N8TXBWYt3x
         GSIMtDLtl2k5QJgK4nPHlSWrW+6PTgDwA69o/pfJ6TXFmIZ4bxosq8rBdAMjYY9xC29V
         bsYJiwxw0cBHhBJVcG1s+IWEk+1NyQlJhDCubBmle3v2lkjIchAibfifP+hISRvVrr5K
         T6Mej7XZUwy7XWDHUBUJwCQvf0A30HiGT7NIh7YT0b0Nzkvok8P/tu8AvOxcoGrQVRxt
         J2yA==
X-Forwarded-Encrypted: i=1; AL+hErH7OFEEyAZMI8WOrkZkgPYAnrs8WeNwr1xjNmWNj+001vlWUteM5DN1LcmrPxPGXox8ZHvYB0IICeGkqA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEnwd3ARAIp82R/qJWaeCA3+FwwYfcNp4ZPmLM7/T9K/dpP/I/l
	oEHGFh+NkyDNLXg7AwqoIN9NoheRdZ8BPr1cVhZz3bGN+vtVrkQOkFWahs0mGVS9KLgaj6gzN4O
	GrwynDZ9Cs8frmR2xsF1GOMpdEhcAN5GZHCGQvVlD7Sw4Gw6wjbo2DIM8MeA=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:308:20b0:58d:bb1:e724 with SMTP id
 5614622812f47-58d0bb1eef7mr845469b6e.13.1798129488948; Thu, 24 Dec 2026
 08:24:48 -0800 (PST)
Date: Thu, 24 Dec 2026 08:24:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d4750.80a2ead0.1ca5a7.0001.GAE@google.com>
Subject: [syzbot] [net?] INFO: task hung in remove_one (2)
From: syzbot <syzbot+8fb4b0e16d738d3e9dd8@syzkaller.appspotmail.com>
To: dakr@kernel.org, driver-core@lists.linux.dev, gregkh@linuxfoundation.org, 
	johan@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	moshe@nvidia.com, netdev@vger.kernel.org, rafael@kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:.=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D10055723580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3Df305e7acae43a67=
f
dashboard link: https://syzkaller.appspot.com/bug?extid=3D8fb4b0e16d738d3e9=
dd8
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D1405572358000=
0

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/25b949d12bc7/disk-=
902b6b93.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/b66446b753ec/vmlinux-=
902b6b93.xz
kernel image: https://storage.googleapis.com/syzbot-assets/02869c0987ee/bzI=
mage-902b6b93.xz

The issue was bisected by AI to:

commit c90005b5f75ce3ef6170281ac4d77e8b7123995b
Author: Moshe Shemesh <moshe@nvidia.com>
Date:   Thu Jul 28 15:53:50 2022 +0000

    devlink: Hold the instance lock in health callbacks

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D55d9ac61-99ce-43a=
d-8dd4-9495fa791e52

AI-generated root cause summary:
There is an AB-BA deadlock in `netdevsim` between `devlink->lock` and the
debugfs active-user drain wait on the `health/break_health` file. When user=
space
writes to `break_health`, `full_proxy_write()` holds an active debugfs file
reference (`debugfs_file_get()`) across `nsim_dev_health_break_write()`, wh=
ich
calls `devlink_health_report()`; because `dummy_reporter` enables both
`auto_dump` and `auto_recover` by default, `devlink_health_report()` acquir=
es
`devlink->lock` via `devl_lock()` (an uninterruptible mutex). Concurrently,
`nsim_dev_health_exit()` is called under `devlink->lock` (from `cleanup_net=
()`
-> `devlink_pernet_pre_exit()` -> `devlink_reload()` -> `nsim_dev_reload_do=
wn()`
-> `nsim_dev_reload_destroy()`, or from `nsim_drv_remove()`) and calls
`debugfs_remove_recursive(health->ddir)`. `__debugfs_file_removed()` then b=
locks
uninterruptibly in `wait_for_completion(&fsd->active_users_drained)` waitin=
g for
the writer to call `debugfs_file_put()`, while the writer blocks waiting fo=
r
`devlink->lock`. This permanently deadlocks both tasks and stalls
`cleanup_net()` while holding `pernet_ops_rwsem`, `dev->mutex`, `devlink->l=
ock`,
and the debugfs inode lock.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D8fb4b0e16=
d738d3e9dd8

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+8fb4b0e16d738d3e9dd8@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: c90005b5f75c ("devlink: Hold the instance lock in health callbacks")

INFO: task kworker/u8:8:5875 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:kworker/u8:8    state:D stack:24456 pid:5875  tgid:5875  ppid:2      t=
ask_flags:0x4208060 flags:0x00080000
Workqueue: netns cleanup_net
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_timeout+0xc0/0x2c0 kernel/time/sleep_timeout.c:75
 do_wait_for_common kernel/sched/completion.c:100 [inline]
 __wait_for_common kernel/sched/completion.c:121 [inline]
 wait_for_common kernel/sched/completion.c:132 [inline]
 wait_for_completion+0x2c5/0x5d0 kernel/sched/completion.c:153
 __debugfs_file_removed fs/debugfs/inode.c:762 [inline]
 remove_one+0x2df/0x3b0 fs/debugfs/inode.c:769
 __simple_recursive_removal+0x215/0x520 fs/libfs.c:598
 debugfs_remove+0x5b/0x70 fs/debugfs/inode.c:792
 nsim_dev_health_exit+0x41/0xc0 drivers/net/netdevsim/health.c:227
 nsim_dev_reload_destroy+0x319/0x4e0 drivers/net/netdevsim/dev.c:1715
 nsim_dev_reload_down+0xdc/0x140 drivers/net/netdevsim/dev.c:963
 devlink_reload+0x1ed/0x7f0 net/devlink/dev.c:500
 devlink_pernet_pre_exit+0x1d9/0x560 net/devlink/core.c:597
 ops_pre_exit_list net/core/net_namespace.c:161 [inline]
 ops_undo_list+0x17d/0x8f0 net/core/net_namespace.c:235
 cleanup_net+0x578/0x810 net/core/net_namespace.c:713
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
INFO: task syz-executor:10372 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor    state:D stack:22280 pid:10372 tgid:10372 ppid:1      t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x7c4/0x15a0 kernel/locking/mutex.c:821
 device_lock include/linux/device.h:1104 [inline]
 device_del+0xa9/0xa10 drivers/base/core.c:3951
 device_unregister+0x21/0xf0 drivers/base/core.c:4030
 nsim_bus_dev_del drivers/net/netdevsim/bus.c:508 [inline]
 del_device_store+0x2b5/0x370 drivers/net/netdevsim/bus.c:255
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fe47a36a4ce
RSP: 002b:00007ffc3a28cdb8 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 0000555584991500 RCX: 00007fe47a36a4ce
RDX: 0000000000000001 RSI: 00007ffc3a28ce40 RDI: 0000000000000005
RBP: 00007fe47a43eabc R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
R13: 00007ffc3a28ce40 R14: 00007ffc3a28d680 R15: 0000000000000003
 </TASK>
INFO: task syz.1.3990:10373 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.1.3990      state:D stack:27736 pid:10373 tgid:10373 ppid:5858   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x7c4/0x15a0 kernel/locking/mutex.c:821
 devlink_health_report+0x305/0xb20 net/devlink/health.c:680
 nsim_dev_health_break_write+0x194/0x240 drivers/net/netdevsim/health.c:162
 full_proxy_write+0x127/0x1f0 fs/debugfs/file.c:389
 vfs_write+0x296/0xba0 fs/read_write.c:670
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2e293a9c99
RSP: 002b:00007ffc71a80988 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f2e29635fa0 RCX: 00007f2e293a9c99
RDX: 0000000000000001 RSI: 0000200000000440 RDI: 0000000000000003
RBP: 00007f2e2943e203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007f2e29635fa0 R15: 00007f2e29635fa0
 </TASK>
INFO: task syz.5.4017:10409 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.5.4017      state:D stack:27464 pid:10409 tgid:10409 ppid:5869   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 rwsem_down_read_slowpath+0x777/0xa30 kernel/locking/rwsem.c:1124
 __down_read_common kernel/locking/rwsem.c:1301 [inline]
 __down_read kernel/locking/rwsem.c:1314 [inline]
 down_read_nested+0x99/0x320 kernel/locking/rwsem.c:1720
 inode_lock_shared_nested include/linux/fs.h:1081 [inline]
 lookup_open+0x232/0x16e0 fs/namei.c:4591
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
RIP: 0033:0x7f50d45a9c99
RSP: 002b:00007fff5ed74c78 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007f50d4835fa0 RCX: 00007f50d45a9c99
RDX: 0000000000000001 RSI: 0000200000000400 RDI: ffffffffffffff9c
RBP: 00007f50d463e203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007f50d4835fa0 R15: 00007f50d4835fa0
 </TASK>
INFO: task syz.4.4019:10413 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.4.4019      state:D stack:28040 pid:10413 tgid:10413 ppid:5872   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 rwsem_down_read_slowpath+0x777/0xa30 kernel/locking/rwsem.c:1124
 __down_read_common kernel/locking/rwsem.c:1301 [inline]
 __down_read kernel/locking/rwsem.c:1314 [inline]
 down_read_nested+0x99/0x320 kernel/locking/rwsem.c:1720
 inode_lock_shared_nested include/linux/fs.h:1081 [inline]
 lookup_open+0x232/0x16e0 fs/namei.c:4591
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
RIP: 0033:0x7faf3e5a9c99
RSP: 002b:00007ffdfb361068 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007faf3e835fa0 RCX: 00007faf3e5a9c99
RDX: 0000000000000001 RSI: 0000200000000400 RDI: ffffffffffffff9c
RBP: 00007faf3e63e203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007faf3e835fa0 R15: 00007faf3e835fa0
 </TASK>
INFO: task syz.2.4018:10414 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.2.4018      state:D stack:27856 pid:10414 tgid:10414 ppid:5859   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 rwsem_down_read_slowpath+0x777/0xa30 kernel/locking/rwsem.c:1124
 __down_read_common kernel/locking/rwsem.c:1301 [inline]
 __down_read kernel/locking/rwsem.c:1314 [inline]
 down_read_nested+0x99/0x320 kernel/locking/rwsem.c:1720
 inode_lock_shared_nested include/linux/fs.h:1081 [inline]
 lookup_open+0x232/0x16e0 fs/namei.c:4591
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
RIP: 0033:0x7fc8a89a9c99
RSP: 002b:00007ffce3f64c58 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007fc8a8c35fa0 RCX: 00007fc8a89a9c99
RDX: 0000000000000001 RSI: 0000200000000400 RDI: ffffffffffffff9c
RBP: 00007fc8a8a3e203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007fc8a8c35fa0 R15: 00007fc8a8c35fa0
 </TASK>
INFO: task syz.3.4020:10415 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.3.4020      state:D stack:28040 pid:10415 tgid:10415 ppid:9653   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 rwsem_down_read_slowpath+0x777/0xa30 kernel/locking/rwsem.c:1124
 __down_read_common kernel/locking/rwsem.c:1301 [inline]
 __down_read kernel/locking/rwsem.c:1314 [inline]
 down_read_nested+0x99/0x320 kernel/locking/rwsem.c:1720
 inode_lock_shared_nested include/linux/fs.h:1081 [inline]
 lookup_open+0x232/0x16e0 fs/namei.c:4591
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
RIP: 0033:0x7f923e5a9c99
RSP: 002b:00007ffef77a2c98 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007f923e835fa0 RCX: 00007f923e5a9c99
RDX: 0000000000000001 RSI: 0000200000000400 RDI: ffffffffffffff9c
RBP: 00007f923e63e203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007f923e835fa0 R15: 00007f923e835fa0
 </TASK>
INFO: task syz-executor:10449 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor    state:D stack:22408 pid:10449 tgid:10449 ppid:1      t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x7c4/0x15a0 kernel/locking/mutex.c:821
 del_device_store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd8a756a4ce
RSP: 002b:00007ffc39ac7e58 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055555b2ae500 RCX: 00007fd8a756a4ce
RDX: 0000000000000001 RSI: 00007ffc39ac7ee0 RDI: 0000000000000005
RBP: 00007fd8a763eabc R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
R13: 00007ffc39ac7ee0 R14: 00007ffc39ac8720 R15: 0000000000000003
 </TASK>

Showing all locks held in the system:
locks held by pr/ttyS0/36: 2, on CPU#1:
 #0: ffffffff90233338 (console_srcu){....}-{0:0}, at: rcu_try_lock_acquire =
include/linux/rcupdate.h:314 [inline]
 #0: ffffffff90233338 (console_srcu){....}-{0:0}, at: srcu_read_lock_nmisaf=
e include/linux/srcu.h:538 [inline]
 #0: ffffffff90233338 (console_srcu){....}-{0:0}, at: console_srcu_read_loc=
k+0x30/0x60 kernel/printk/printk.c:291
 #1: ffffffff9c4dd178 (&port_lock_key){-.-.}-{3:3}, at: __uart_port_lock_ir=
qsave include/linux/serial_core.h:613 [inline]
 #1: ffffffff9c4dd178 (&port_lock_key){-.-.}-{3:3}, at: univ8250_console_de=
vice_lock+0x67/0xc0 drivers/tty/serial/8250/8250_core.c:413
locks held by khungtaskd/37: 1, on CPU#0:
 #0: ffffffff90359ae0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #0: ffffffff90359ae0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #0: ffffffff90359ae0 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks=
+0x2e/0x180 kernel/locking/lockdep.c:6870
locks held by kworker/1:3/5367: 1, on CPU#1:
 #0: ffffffff90359ae0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #0: ffffffff90359ae0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #0: ffffffff90359ae0 (rcu_read_lock){....}-{1:3}, at: process_one_work ker=
nel/workqueue.c:3487 [inline]
 #0: ffffffff90359ae0 (rcu_read_lock){....}-{1:3}, at: process_scheduled_wo=
rks+0x99a/0x16c0 kernel/workqueue.c:3606
locks held by getty/5392: 2, last CPU#0:
 #0: ffff8880317070a0 (&tty->ldisc_sem){++++}-{0:0}, at: tty_ldisc_ref_wait=
+0x25/0x70 drivers/tty/tty_ldisc.c:243
 #1: ffffc9000320b2e8 (&ldata->atomic_read_lock){+.+.}-{4:4}, at: n_tty_rea=
d+0x45a/0x1360 drivers/tty/n_tty.c:2211
locks held by kworker/u8:8/5875: 6, last CPU#0:
 #0: ffff88801cade148 ((wq_completion)netns){+.+.}-{0:0}, at: rcu_lock_acqu=
ire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801cade148 ((wq_completion)netns){+.+.}-{0:0}, at: rcu_read_lock=
 include/linux/rcupdate.h:849 [inline]
 #0: ffff88801cade148 ((wq_completion)netns){+.+.}-{0:0}, at: process_one_w=
ork kernel/workqueue.c:3487 [inline]
 #0: ffff88801cade148 ((wq_completion)netns){+.+.}-{0:0}, at: process_sched=
uled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000369fc40 (net_cleanup_work){+.+.}-{0:0}, at: rcu_lock_acquire =
include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000369fc40 (net_cleanup_work){+.+.}-{0:0}, at: rcu_read_lock inc=
lude/linux/rcupdate.h:849 [inline]
 #1: ffffc9000369fc40 (net_cleanup_work){+.+.}-{0:0}, at: process_one_work =
kernel/workqueue.c:3487 [inline]
 #1: ffffc9000369fc40 (net_cleanup_work){+.+.}-{0:0}, at: process_scheduled=
_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff918b3308 (pernet_ops_rwsem){++++}-{4:4}, at: cleanup_net+0xf5/=
0x810 net/core/net_namespace.c:684
 #3: ffff88807b633128 (&dev->mutex){....}-{4:4}, at: device_lock include/li=
nux/device.h:1104 [inline]
 #3: ffff88807b633128 (&dev->mutex){....}-{4:4}, at: devl_dev_lock net/devl=
ink/devl_internal.h:124 [inline]
 #3: ffff88807b633128 (&dev->mutex){....}-{4:4}, at: devlink_pernet_pre_exi=
t+0x122/0x560 net/devlink/core.c:594
 #4: ffff88807ef50258 (&devlink->lock_key#7){+.+.}-{4:4}, at: devl_lock net=
/devlink/core.c:327 [inline]
 #4: ffff88807ef50258 (&devlink->lock_key#7){+.+.}-{4:4}, at: devl_dev_lock=
 net/devlink/devl_internal.h:125 [inline]
 #4: ffff88807ef50258 (&devlink->lock_key#7){+.+.}-{4:4}, at: devlink_perne=
t_pre_exit+0x138/0x560 net/devlink/core.c:594
 #5: ffff88807320d950 (&sb->s_type->i_mutex_key#8/2){+.+.}-{4:4}, at: inode=
_lock_nested include/linux/fs.h:1076 [inline]
 #5: ffff88807320d950 (&sb->s_type->i_mutex_key#8/2){+.+.}-{4:4}, at: __sim=
ple_recursive_removal+0x19a/0x520 fs/libfs.c:594
locks held by kworker/1:5/6140: 2, on CPU#1:
 #0: ffff888053c95948 ((wq_completion)wg-crypt-wg0#2){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888053c95948 ((wq_completion)wg-crypt-wg0#2){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888053c95948 ((wq_completion)wg-crypt-wg0#2){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888053c95948 ((wq_completion)wg-crypt-wg0#2){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90003b6fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90003b6fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90003b6fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc90003b6fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
locks held by syz-executor/10372: 5, last CPU#0:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88807f41c880 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
 #4: ffff88807b633128 (&dev->mutex){....}-{4:4}, at: device_lock include/li=
nux/device.h:1104 [inline]
 #4: ffff88807b633128 (&dev->mutex){....}-{4:4}, at: device_del+0xa9/0xa10 =
drivers/base/core.c:3951
locks held by syz.1.3990/10373: 2, last CPU#1:
 #0: ffff88801da50478 (sb_writers#8){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88801da50478 (sb_writers#8){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88807ef50258 (&devlink->lock_key#7){+.+.}-{4:4}, at: devlink_healt=
h_report+0x305/0xb20 net/devlink/health.c:680
locks held by syz.5.4017/10409: 2, last CPU#1:
 #0: ffff88801da50478 (sb_writers#8){.+.+}-{0:0}, at: mnt_want_write+0x41/0=
x90 fs/namespace.c:534
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: inode=
_lock_shared_nested include/linux/fs.h:1081 [inline]
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: looku=
p_open+0x232/0x16e0 fs/namei.c:4591
locks held by syz.4.4019/10413: 2, last CPU#1:
 #0: ffff88801da50478 (sb_writers#8){.+.+}-{0:0}, at: mnt_want_write+0x41/0=
x90 fs/namespace.c:534
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: inode=
_lock_shared_nested include/linux/fs.h:1081 [inline]
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: looku=
p_open+0x232/0x16e0 fs/namei.c:4591
locks held by syz.2.4018/10414: 2, last CPU#0:
 #0: ffff88801da50478 (sb_writers#8){.+.+}-{0:0}, at: mnt_want_write+0x41/0=
x90 fs/namespace.c:534
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: inode=
_lock_shared_nested include/linux/fs.h:1081 [inline]
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: looku=
p_open+0x232/0x16e0 fs/namei.c:4591
locks held by syz.3.4020/10415: 2, last CPU#0:
 #0: ffff88801da50478 (sb_writers#8){.+.+}-{0:0}, at: mnt_want_write+0x41/0=
x90 fs/namespace.c:534
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: inode=
_lock_shared_nested include/linux/fs.h:1081 [inline]
 #1: ffff88807320d950 (&sb->s_type->i_mutex_key#3/1){++++}-{4:4}, at: looku=
p_open+0x232/0x16e0 fs/namei.c:4591
locks held by syz-executor/10449: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88807fdb5480 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10471: 4, last CPU#0:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88805b419c80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10473: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88805b40ac80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10474: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff888053c35c80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10476: 4, last CPU#0:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88807a692480 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10555: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff888053cc6880 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10574: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff888056eb4080 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10598: 4, last CPU#0:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88805ce9d480 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10599: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88805a764c80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10601: 4, last CPU#0:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88807a807c80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10604: 4, last CPU#0:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88805d4a2c80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10675: 4, last CPU#0:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff8880561dac80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10695: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff8880525a1880 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10717: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff888054a5d080 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10720: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88802dbd1480 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10724: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88805a76b880 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245
locks held by syz-executor/10728: 4, last CPU#1:
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2800 [inline]
 #0: ffff88807feb6478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0=
 fs/read_write.c:668
 #1: ffff88805c90d880 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0=
x1e0/0x610 fs/kernfs/file.c:343
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_get_active_of=
 fs/kernfs/file.c:74 [inline]
 #2: ffff8880251113c8 (kn->active#57){.+.+}-{0:0}, at: kernfs_fop_write_ite=
r+0x22f/0x610 fs/kernfs/file.c:344
 #3: ffffffff911121c0 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: del_device_=
store+0xd6/0x370 drivers/net/netdevsim/bus.c:245

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 37 Comm: khungtaskd Not tainted syzkaller #0 PREEMPT(ful=
l)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 nmi_cpu_backtrace+0x274/0x2d0 lib/nmi_backtrace.c:123
 nmi_trigger_cpumask_backtrace+0x17d/0x390 lib/nmi_backtrace.c:66
 trigger_all_cpu_backtrace include/linux/nmi.h:164 [inline]
 __sys_info lib/sys_info.c:158 [inline]
 sys_info+0x13a/0x180 lib/sys_info.c:166
 check_hung_uninterruptible_tasks kernel/hung_task.c:374 [inline]
 watchdog+0x1073/0x10f0 kernel/hung_task.c:595
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Sending NMI from CPU 0 to CPUs: 1
NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 36 Comm: pr/ttyS0 Not tainted syzkaller #0 PREEMPT(full)=
=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
RIP: 0010:io_serial_in+0x77/0xc0 drivers/tty/serial/8250/8250_port.c:425
Code: e8 fe ea 23 fc 44 89 f9 d3 e3 49 83 c6 40 4c 89 f0 48 c1 e8 03 42 80 =
3c 20 00 74 08 4c 89 f7 e8 8f 01 af fc 41 03 1e 89 da ec <0f> b6 c0 5b 41 5=
c 41 5e 41 5f e9 45 97 69 fb cc 44 89 f9 80 e1 07
RSP: 0018:ffffc90000ac78b8 EFLAGS: 00000002
RAX: 1ffffffff389ba00 RBX: 00000000000003fd RCX: 0000000000000000
RDX: 00000000000003fd RSI: 0000000000000000 RDI: 0000000000000020
RBP: dffffc0000000000 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: ffffffff85a6a940 R12: dffffc0000000000
R13: 0000000000000000 R14: ffffffff9c4dd1a0 R15: 0000000000000000
FS:  0000000000000000(0000) GS:ffff888123236000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000556e3f73e660 CR3: 0000000010148000 CR4: 0000000000350ef0
Call Trace:
 <TASK>
 serial_in drivers/tty/serial/8250/8250.h:134 [inline]
 serial_lsr_in drivers/tty/serial/8250/8250.h:156 [inline]
 wait_for_lsr+0x184/0x2f0 drivers/tty/serial/8250/8250_port.c:2036
 serial8250_fifo_wait_for_lsr_thre drivers/tty/serial/8250/8250_port.c:3294=
 [inline]
 __serial8250_console_fifo_write+0xcd/0x3e0 drivers/tty/serial/8250/8250_po=
rt.c:3369
 serial8250_console_fifo_write drivers/tty/serial/8250/8250_port.c:3402 [in=
line]
 __serial8250_console_write drivers/tty/serial/8250/8250_port.c:3456 [inlin=
e]
 serial8250_console_write+0xa7e/0x1200 drivers/tty/serial/8250/8250_port.c:=
3520
 nbcon_emit_next_record+0xef5/0x1a90 kernel/printk/nbcon.c:-1
 nbcon_emit_one kernel/printk/nbcon.c:1157 [inline]
 nbcon_kthread_func+0x6d9/0x8d0 kernel/printk/nbcon.c:1271
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
