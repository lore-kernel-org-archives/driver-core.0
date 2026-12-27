Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383195;
	b=adYAJwNEXL1XjwTV7aX75rHAuoCM26LdXS3EAtGyy6mhyP/LVRnjDQgiZrHUJTYqHLb2
	 HPSqwc5ak3D2ZneZf2A4oBdJIWAjGEKnKthlpOa6fFfm0T1Q6uH8dMSR2yeiWM9VMuO7s
	 6iZcUXY2Y6oMlznf0ya7EW7NIyckDYKvtOkDrMOirltAX7KlKQdBpPdEvb4b8IRQeSPpc
	 o3qyevSqw8AXueKOd2Cu5qZ/k/KddTPWz0HGl37MSWsdpz8cZILBf2st99htZlUodwLf5
	 /d/ufUzr3/EXkuy9wyDB8T++4aUD/OAN9K+qUaXURNkAPREuGy4J//uXDrWJAAr2kxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/cG+agvTF8/8Ogyn0l0gxLINCsSVk78VyB3kNfgnyI0=;
	b=mTEeMfIqkTpSSekSo8sjPSjX4kakI13KU+a9b3hn7tYx+ALvnp13U2SkTfmFE0GrttVl
	 rufZoIInBU/RdwYru1lfji/3TCrNCPWmI9RHF2gfjwwXc4Z7fm7TdsFqJOJQidi3W6MBm
	 gLvUDUqexqA0XBF+SuD112DsqnLOeltmphoXYBGM2J7SJIJE2WGItIHcw2ATGgFSRFCwt
	 cdEEvh5hWQLv1wDryHSEqzy+HkgN4giv+BDRPnUP8ltyCM9Yg0LDPmyuctBXDe+VfmF5r
	 Y3Gpz6Zfycjw27tFRMEyRSnEI1owZ8c70kOg9fGLj39eEOuWH06byOwMSlfhMIl2JAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImAq0K7g;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2C2606A31F
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 14:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImAq0K7g
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952863b7614so720614685a.2
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383194; x=1798987994; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/cG+agvTF8/8Ogyn0l0gxLINCsSVk78VyB3kNfgnyI0=;
        b=ImAq0K7gshIEMsvWjxzehcvvycxU8WiWf4GvAGPpPHY4II8tU7PHQ1wM7EssQA6jgg
         II3Jih7NLI3osKDqUauifScsTTXARK+6dkP1MmGHRtvZ4z077krMpHDof6v1hK433yPW
         JRi0Z2R2KOWZ87ZxyEwNwMbSoMvdpFtbDsY0VpgwH17ZqrI5rntcbafU4Xp3N8vU7iOX
         3jHxOxwZZuU5gPAquM5LQa4cbPMoN+I7xHlCpLSlv/ba+Y8bTniHRJGTIpXWjq0Z5t0m
         kUDh1FZh4sXGzmm/zoZsZOwE8P9Fz3cei1C9lgHw9MVUqJc7JoNHj9ra8juZuJtAhI+d
         QGvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383194; x=1798987994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cG+agvTF8/8Ogyn0l0gxLINCsSVk78VyB3kNfgnyI0=;
        b=vhDqMNpppcDbZ7QRx7rpHIcjnfYlBUq9qYtda4BFyZFApUnawXIZL4zv3iwX9eFqsW
         f4alntDxclCGu0yWixEGT8gNfJUIVt5GOc+gE85LM0V7w8RD0cKA19aF1Yu5VW4M3z5V
         IhekvUe614VEoWtPGNw4YbuCm24eAa5Cx4Jhi45P28eAN0aJXFsMD29c1fYrVdxSLqfw
         3fygFpW6tToXUgL4ATckyohQMe4NO8sUcIg+ZJvKu39lbvV6MVY4GYoRVhJcemG9VM3a
         owplb0YTb3+EL/yFZiZrztb0c436N5eYHZE7Xodqq2lJReKi8+bTDNVZpgqWzsIFZSL/
         tBIg==
X-Forwarded-Encrypted: i=1; AL+hErFc/jwqZkYAOR/AhwmqK9u6tql6ZV7cz6CMp5ixqySIqzk2vijzjz0uZgwlvKzXRlPELIRlpISN8fZpDA==@lists.linux.dev
X-Gm-Message-State: AB4q+uET5aW/2sxbd/pQYA1Bvo+DCcEoIwaAXPLZ0Bxj9xgDxAip2FXJ
	d+rm26MLrvLiQjmUr0ypdtWzj936pNuJiJjL4O89xOmAi6IsKFcNkfw5
X-Gm-Gg: AZFdTZcLBQgMb7v0batz7jxzBy8YfzWM2mj95UGcg4mnfD2a2JtMl5OW87yYe0z+pf7
	ZzXdqRTWH6Qh7J3rYYvOK3eCKjvN8YnRCZjJXafGIPcxWhUp7ruzUWyZPnFqYzvGmtTiFOdeZ3v
	7l0BFCsv//ahI2zaC8RN7EU3//fhc07hFWbhbFpk0IvnBvtNfewXNIos/gMWtHHujVt4ylecjsa
	uJQq8+8YjicVrJDEgXSMbmk7nOn7RUAvRcDP+gyoO8vxWZ+BtmxFWEQZJsGgkE0VQL2fMnQlLrN
	9KD/xfzb7Nc32gIlX6AIC4KjHSuMa4xwRYCqINwK4m0UDXvJ6ljwIXjCwudVTWSKVumt/g4qORg
	4MuXwwNKQFJS7EfjrQ/ZuwrRxaPGQ+sR5QiZU85fFgDh5XyWXosoZFBCWUxQbwzTDuHsSm53wCv
	RkvCVhp2gA4/pM8romPwLWsw6d39gupYKHabK+VVzHTe8HROdskxiMfvv8fAPVI4Iua7MSdah9G
	3fL0lrMoVWWv1LR3W4/1piHcCFXiitMHFap8Q0DsUGFvtF4EskuOSCdVIDAnl+hlXW5gblYTIWf
	mb9VFUJHL7WL26ubREQECkvMxQiiT690pOPgBE4PtD6N6DzjqBzlG8G2r+Ia2/GMNnyBfd/962h
	wE0Xrxlis45FH0CCiWpqKdcNb7hc3BdKjs8zt0VaTQMUCBPr98MCs
X-Received: by 2002:a05:620a:28c7:b0:93e:dc30:6acc with SMTP id af79cd13be357-95629264375mr2980025585a.11.1798383193983;
        Sun, 27 Dec 2026 06:53:13 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-962d9807ae0sm134881685a.7.2026.12.27.06.53.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:53:13 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 0/2] of: Drop the bin_attribute from struct property
Date: Sun, 27 Dec 2026 09:53:10 -0500
Message-ID: <20261227145312.71222-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

struct property embeds a struct bin_attribute for the file that the
property has in /sys/firmware/devicetree. That is 72 of the 112 bytes
of a property on 64-bit, for every property of every node, in memory
that is allocated at boot and never freed. The attribute says nothing
that the property does not say itself: name, length, value.

What stood in the way of removing it is that sysfs has no file without
an attribute. Patch 1 adds one: a read-only binary file that is
described by a pointer of its owner, with one read function per
kobj_type. Patch 2 uses it for the properties and drops the
bin_attribute, and the copy of the name of the file that was kept to
remove it.

Why a new kind of file in sysfs for one user: because that user has
tens of thousands of files, where the others have a handful per object,
and a smaller bin_attribute would still be one per file. The changelog
of patch 1 has the alternatives that were looked at.

Nothing changes for user space: names, modes, sizes and contents of the
files are the same. Checked for the 17659 files of the fourth tree
below, which is the one that the changelogs quote.

Memory saved, measured on arm64 (QEMU virt, defconfig without modules,
Debian 13) with the devicetree of a device hung below the one of the
machine. It is what is reserved at boot for the unflattened tree plus
the pages of the kmalloc-8 to kmalloc-64 caches, where the names of the
files were, with and without the series; the same difference for a boot
without the tree of the device is subtracted. Properties are counted as
the kernel has them, with the name that it adds to every node:

  devicetree                         nodes  properties     saved
  OnePlus, SM8850                     5732       38111  3492 KiB
  Samsung Galaxy S23 Ultra (SM8550)   5340       32538  2912 KiB
  OnePlus, SM8750                     4101       19823  1708 KiB
  OnePlus 12R (SM8550)                3591       17351  1488 KiB
  Google Pixel 9 (Tensor G4)          2320       16891  1460 KiB
  Google Pixel 8 Pro (Tensor G3)      2255       16341  1408 KiB

The trees are built from the sources that the vendors publish, base
tree plus the overlay of the device. The two biggest ones needed
MAX_FDT_SIZE raised to boot under QEMU, which doubles the size of a
tree that it is given. Systems that boot with ACPI have no such files
and gain nothing.

This depends on "of: Fixes for the sysfs side of the devicetree" [1].
Patch 1 is for sysfs and patch 2 for the devicetree. If the new sysfs
interface is acceptable, it may be easiest to take both through the
devicetree tree with an Ack for patch 1. I will rebase and resend after
v7.5-rc1 if that helps.

An RFC posted at the same time, "of: Create the sysfs files of
properties on demand", goes further and creates the files only when
they are looked up. This series does not depend on it.

[1] https://lore.kernel.org/r/20261227145155.70808-1-zhangfeionline@gmail.com

Tested on arm64 under QEMU:
- each patch builds without warnings (W=1) for arm64, also without
  CONFIG_OF_DYNAMIC and without CONFIG_SYSFS, for powerpc
  (pseries_le_defconfig) and for sparc64; checkpatch --strict; sparse
- the OF unittest passes (471 tests)
- a test module (not part of this) changes properties and nodes on
  request; a script compares what user space sees after each step with
  the kernel without the series: no difference
- the same module changing a node in a loop while readers list and read
  it, with KASAN, lockdep, DEBUG_ATOMIC_SLEEP and kmemleak: 4.6 million
  changes in 5 minutes, no reports
- failslab: every allocation in turn failed (fail-nth) while a property
  is added, updated and removed, also with the name taken; then 10 % of
  all allocations of readers failed at random. Only -ENOMEM comes back,
  no oops, no leak, and afterwards the tree in sysfs is complete.

Pengfei Zhang (2):
  sysfs: add private binary files
  of: Drop the bin_attribute from struct property

 drivers/of/kobj.c       |  54 +++++++++++--------
 fs/sysfs/file.c         | 112 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/of.h      |   3 --
 include/linux/sysfs.h   |  36 +++++++++++++
 5 files changed, 175 insertions(+), 31 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 9874e45f9ce0114c0d8247f52a99c5dbdb77b9e7
prerequisite-patch-id: c51fe04776d0f37bfc12ceeca43ce6da52b6748b
prerequisite-patch-id: cfc2630693833d1c794d9b07cd2a4eb389faa89d
prerequisite-patch-id: 5df4a3b5026a9cb9e14cd940b9443a8ab5a54f43
prerequisite-patch-id: 9429236fad3685406fdf44346f74bf1e76dc91c8
prerequisite-patch-id: 90d3d333ac77dfa5a71e9f1a81da72031d7ba2cb
-- 
2.47.3

