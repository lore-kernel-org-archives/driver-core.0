Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642353;
	b=Fo7FRndvf9gbxdMRsEqLLk9dNrEVPzMc0I/eQe9xiyggoSIjOqWEpFRhwSpE1eYeChAy
	 VJvmHdUk02L08yze9q4aFAeV0jZ0iwh575TeIetjS/gpT+Udfwl7ze2W9azrsu3guL3ZL
	 OBJ6nMkeF1jH8wzcctqOyoj6BTu54tcNh7/zHcvrR5AudlXP8hCbt3yH3D4Hyu/GWgL1j
	 O4okDJYcShTozul/oN0yxuVBqCFIHoFZrDiUsf0KgHgogKOqBc1vNszRpoz2XmwZ6vJzl
	 25DNxyA1ZWtNpyzk2ojfpQr05MhEk7yMU2ks9BX2z+3B+gHzcSOILKa2+O2WWdLBctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject;
	bh=J9eotcsp1eLrSt/E0NGspus3JR7Feqh3Myyf/UbkeiQ=;
	b=e3vVWi7hPB29j4fnse6Y9+xVXfuF4XqUrE3TPHhRKIcavURnmnf86tiAzdcEfJOpdE9b
	 QVr5VJDbaPfiwivJf3s7CwFkQP0MqQm+hqHVmh5KzqMYCyXJ/W7zFprR4prflLaUdamXs
	 Jlo9JTYBwve7nmoFm1NAeaJWrgSM43kWU+h8H/fbXF/5+vhKn2Rq8WsBUuHg0MQajKetZ
	 hmLZEiUSHJ6aKqWyaVT03k+0S7TblnhvNGrFs7UtLfGOwEVWBiw1+E5+J1rcPIfGYDKiN
	 bKEDj2hGqJ0eJ71kNeW791ITf3tCtYPUZVSPOFIynZd/bjTHZ4kW9g9RvuWL5Wuk/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="IufG/aU+";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C0A606A31F
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 14:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=IufG/aU+
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ac3fbf066so993837eec.0
        for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 06:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798642352; x=1799247152; darn=lists.linux.dev;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9eotcsp1eLrSt/E0NGspus3JR7Feqh3Myyf/UbkeiQ=;
        b=IufG/aU+pIqic9BaoDksEbehUR9z7ciTBgon/HoRvcrm+6POLryH96H1qLOsM/Ohp9
         bFpONy8wGgL2YaBUGceAuZ1R49on6c/jbNyOFt2FmeEz1VrpDLmIGp2UUuEqk1rV2SdS
         IBfWLe0WcldauUYDraeYnK85amoG+tgk2elPx620iwn7UpFeopjO56tqk9u2R9YeJ9Cr
         5pjJYvLWGLPm/yHnPYh/v/m03om+l03vqNEjhRMQbChpl3BP04qVY6ECrqWfNCy4NpG5
         wPwuB1yzuMUGy2xOR0ZKwTXF8vcQDE/N6Jg/hfZR5Newnq7fgL4X22C4R3O8iRWQWhzB
         laOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642352; x=1799247152;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9eotcsp1eLrSt/E0NGspus3JR7Feqh3Myyf/UbkeiQ=;
        b=ncJ/LEFdPJkuJ+Du7X8fNOuL8b+slYNKbrA3r1qnl9XYNfpKqQZJlGC8xdrECcCv3Y
         o4qnpwu3WCSA8B7A1pM0PNc0nw1XktJERFjwW+ZHL8HNoV9WuwVpds4j2eBnsnUEs9eY
         Rd1M8uOxRfZQ6dlPnEFNZJKzVK/0Y8TtnRYt9km4feNVPAvESEuNYYjTi9m12RatTojj
         OQXBcgk3p9xfzrIS0P8qU5pjesfYZqqgn98fe2rcxbvp2nzYF/1Mi84X1xcJ9v6PQf8w
         H7p9UkyG+TuBL0eJt3R5pdqbRMYva7NUFj/iQ3ier+Za71SnAXkcN8Ja4wsvtPhylcFF
         p/Ow==
X-Forwarded-Encrypted: i=1; AL+hErFdOLfjg8/f+l/XG+DzVyTn4xEKZdulXBlyyi2jzULBB5kHw5DHFRwoFGFy9dhfJw/QxWn5KdKFQ/5NFw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGb2DdXh/Mcs0b2vT0vdAJ9C2v+ruJ4uWZyLHMug7HZHMy0+6Lq
	aKyc3CpkXUwXSkEoQMXHcJBGkyG6Zev8b3XPdiap7rKBzM2QblcFs5eq5+g0UhPmUw==
X-Gm-Gg: AZFdTZc4BkcaDoqMGy/OykOPTRcLkAnMtNNsVdKXtZTCjaPddzdFBbBkXN3BbidmRUJ
	xwQhonm90khjpt5pTuaU4aZcefmou8C9RYbnHSnOXCvOlgudbJOORPyRsnJpzQvSjMcebxBozKD
	IKSdObFAh3lPCiFnDJnQ9mIqloZN+OQ0//7Cf+OK1iml8t99vTbdFKbmCvls84EyjyUqLULd2AX
	vGBsfrGjKRC7WM7xFCLOLmb0B7MUgddLk37tr9+qgST/PDuySN2lYuiUs3ecfa4lnu7PBolaCe9
	AwsR7CNXRt7lqlCNXYEwcSNcigDDlQyaAMyXpPf8xzZfVE27o856qSWj7r0fI5ycGKieesE8was
	+opkZBU4wSH2ZkEER/g2hwEx2gM+2Ha7ZvyZ9V+I9FPYQDk1x4PX5W+CTcSXHSt8NHo5NSKUtu6
	l76o2VO/mnDLcK3KnvxgL+lEexI4wFyr9sSFJsmRAra863VqvgoHTaS2AEldYve/537g3zqRF2d
	/TUUuA8KHNyRmnn9J03ZTsNQn6IHPZQp2K3LvVkJSD4J3DOGqrG/3qB8yvmiTKF46c0uvKZjlGS
	c1AnQEet+FdEiolS16YQTXhm4GYd8h4=
X-Received: by 2002:a05:701a:cc44:20b0:1c4:52cd:f665 with SMTP id a92af1059eb24-1c9b78e6684mr35013194c88.2.1798642351391;
        Wed, 30 Dec 2026 06:52:31 -0800 (PST)
Received: from 20-uevent-helper-rewrite.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm96792830c88.15.2026.12.30.06.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:52:31 -0800 (PST)
Message-ID: <6b351aaf.c1436019.35ea36.0e9e@mx.google.com>
Date: Wed, 30 Dec 2026 06:52:31 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Andrew Morton" <akpm@linux-foundation.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>,
 "Johan Hovold" <johan@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Subject: [BUG] kobject: uevent helper can execute with a mixed pathname
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list

Hello,

We have identified a race in the uevent helper path with
CONFIG_UEVENT_HELPER enabled. Changing the helper path while a uevent is
handled can execute the helper with a mixed pathname.

init_uevent_argv() stores the global uevent_helper array itself as
argv[0], and kobject_uevent_env() passes it as the helper path,
without copying it or holding a lock. uevent_helper_store() copies
a new path into that same array, and the kernel.hotplug handler
rewrites it in place as well. The helper thread only copies the
path later, when it execs, so a rewrite overlapping that copy can
produce a path from both the old and the new settings.

  T1: uevent trigger                    T2: write uevent_helper
    |                                       |
    |-- init_uevent_argv()                  |
    |   argv[0] = uevent_helper             |
    |   helper thread:                      |
    |   copied_path[first] =                |
    |     uevent_helper[first]              |
    |                                       |
    |                                       |-- uevent_helper_store():
    |                                       |   uevent_helper[...] =
    |                                       |     new bytes, in place
    |                                       |
    |-- helper thread:                      |
    |   copied_path[rest] =                 |
    |     uevent_helper[rest]               |

The copied path can mix old and new bytes.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, 1,262 of 81,193 helper executions used a mixed pathname in 60
seconds. With the writes and triggers serialized, none of 2,892 executions
used a mixed pathname.

[   52.952573][ T5047] BUG: KCSAN: data-race in kobject_uevent_env / uevent_helper_store
[   52.952581][ T5047] 
[   52.952584][ T5047] read to 0xffffffff8b4f9a50 of 1 bytes by task 5048 on cpu 1:
[   52.952589][ T5047]  kobject_uevent_env+0x4a9/0x8a0
[   52.952596][ T5047]  kobject_synth_uevent+0x403/0x810
[   52.952601][ T5047]  uevent_store+0x30/0xa0
[   52.952608][ T5047]  dev_attr_store+0x54/0x80
[   52.952614][ T5047]  sysfs_kf_write+0x14f/0x190
[   52.952621][ T5047]  kernfs_fop_write_iter+0x2dd/0x3e0
[   52.952628][ T5047]  vfs_write+0x775/0x800
[   52.952634][ T5047]  ksys_write+0xe9/0x1b0
[   52.952641][ T5047]  __x64_sys_write+0x4a/0x60
[   52.952647][ T5047]  x64_sys_call+0x1565/0x2660
[   52.952654][ T5047]  do_syscall_64+0x171/0x590
[   52.952661][ T5047]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   52.952667][ T5047] 
[   52.952669][ T5047] write to 0xffffffff8b4f9a50 of 57 bytes by task 5047 on cpu 3:
[   52.952674][ T5047]  uevent_helper_store+0x61/0xf0
[   52.952680][ T5047]  kobj_attr_store+0x54/0x80
[   52.952685][ T5047]  sysfs_kf_write+0x14f/0x190
[   52.952691][ T5047]  kernfs_fop_write_iter+0x2dd/0x3e0
[   52.952697][ T5047]  vfs_write+0x775/0x800
[   52.952703][ T5047]  ksys_write+0xe9/0x1b0
[   52.952709][ T5047]  __x64_sys_write+0x4a/0x60
[   52.952715][ T5047]  x64_sys_call+0x1565/0x2660
[   52.952721][ T5047]  do_syscall_64+0x171/0x590
[   52.952728][ T5047]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   52.952733][ T5047] 
[   52.952734][ T5047] Reported by Kernel Concurrency Sanitizer on:
[   52.952739][ T5047] CPU: 3 UID: 0 PID: 5047 Comm: uevent-helper-r Not tainted 7.4.0 #1 PREEMPT(full) 
[   52.952747][ T5047] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding in the uevent helper?

Thank you,
Rahul Priolkar
