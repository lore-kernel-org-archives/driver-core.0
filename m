Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383273;
	b=kjMc6AQLPfFPsYIfkvRw7yJjKRbfoNsEgV1rfEUoWCmciSErpaz/kNHYIY9WbpeJ4lAB
	 WO+rNbdMOuq+xCH07kEuviwz1r+YJxkoXUazOKqT6jF9Tngc3ps971iHINYqR1db501Dc
	 WdRPDoQYbh4Ti2bSM6NKQOdvdyPYsFrXEnn1E0Ws3HE/j81N8MRY3cPUXU5jsDht0uVYH
	 y5fe9N+ezfQLd8nir0gwQsdVmOxZ+CMHrjWyttKsajS5PAk/VmRybfXxE/d/TGsHc7Z/a
	 iZzTIl2cyGRLsqRnj3W5TAaAc/hdxaYeMGJzUcKPT+nPzGUR6P7avvnlIL4YlA07LXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B79TT4ra4RGI5cL8ELuHdK0mjppCc+BlQZtdwp1ZiYU=;
	b=XHzu5TMU2bgZG4fMXqxwKvIMouS6zax+dnmwBo/W/gNis0n11mHlhHaqkdfOuFNebbh9
	 sOAlpJS5SVgPERz8U9+w392PYnDlBSS9SS8OJclPQNsO/EJVPmwbIU5hp0hd69Q8Lq17T
	 ngKIQRouHCLorbV/I71ZZYKHU0C4II0C3ERruYoDK+c9IGfaO+ZY7zhuOrvPoAFf87/cb
	 l4hRQLs/NqOjxXjMQ1VW3xuRQnu7IAXmaCbkPj74mrj/8h0zDQNoSGdi8B5+dBTRMudUG
	 qcw0n9xDQ7TRgEFTca5zBnK2J42dx+rnqjZkAOn3fqA5yC9X7xU7RT2sN5nQAHaLwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUfB7z8z;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CBA606A320
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CBA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUfB7z8z
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95157d59e0cso515737385a.2
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383271; x=1798988071; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B79TT4ra4RGI5cL8ELuHdK0mjppCc+BlQZtdwp1ZiYU=;
        b=bUfB7z8zUAy1G1jTq7xRjGzAzK/HtFEy7Uy4JuVldLlKz/BTm9Mm5bJI2t/mZuznQh
         1aTfeEz7ON1FOSE85ezmCiK4Q6TYBgqcdRlmdAMq3T1tmIavQcrTwvqlVmNPhKi5WPlp
         5GI9iU0w+JiG8TULDst1erOc6rDx70ZAUDhiYaeJ/ZpQhLK+OOWfrgSbpRx4gbhKw3ou
         a5kIkTg+QSsCALRTiHO66MajejzCJIUrVmNIJUPKtwXj/RA662uZFPBAkeNJD97WwQHS
         vYYMz5oRA/Js+Wa3Zvo6n0jGYfpXW7sl/D147ecuNnuR0eCW+D89EioLw7Ruu0rsJ6MC
         Dtaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383271; x=1798988071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B79TT4ra4RGI5cL8ELuHdK0mjppCc+BlQZtdwp1ZiYU=;
        b=EWdiik/QQkAxgPwvILSsBIR0krqSdn011BqPM33MtnSatnzixlKrNaPsNjcsd4XIqq
         OVcWzbdnmR3JZXhuNWMmNKFCPE3rerDjETqiWz0XeYUrVRYaCJciLpuJXsRd4qsi/gs/
         HRGb7Amm50h3v87mTC1VxB0IDT6KY2Hydm0h1ooJ4Vz+TzuncqyMfEj7Y0b7zA9PLL0a
         xqzusetxeMHnwoPo5BXg1BInB5oSPLeGcLatSlgFy3DcoqroJfFInHzUWHzGdCpWMchg
         R5a9N7xCwhIyDkq12lL8On1CEhEv9VKxsug952V2Qhbf5+MpL3FpexjweQZGBJaK7G2v
         +1Jg==
X-Forwarded-Encrypted: i=1; AL+hErEzt7Ffbok6NhE5RWtYOfnJNPq+dJbqrIjvcYNOAZBqP2AJXqJ42KkXrIe68KU3IE1IqG8tPwChA8UhFQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF3RQPH158/B8XbhZIEwELc5GMk2/5Rxgq0s//5I5dJ57HECxfz
	sYZCsMUY97EsiMJWvSAau6764fDlZh6anj03fh088HRQypgf5QpqNa08Td7xN2QfzzBSog==
X-Gm-Gg: AZFdTZdG1b4bQ41huxJs7MlXzgf8B7TOUs9TJoRPYtv9CNLvtyI8D8gPnuYve5lDLGx
	qow/1YQcCXgDsOEi1yGRWI09OMeoa2RzWaVJgk5j+zw/iyEVrtDOoxk6v8l1jh1OmMI6itt0Lmb
	XTGinyEAi+udWc4rnyF8jmaSyAz0MAeVB5e5PQ3RsM7v/fctldTUQnCzLhVRNWCkkTrNJGVY5qK
	xkVpmGwhase3H9tylccuUfkrRhA9vjx/8C5JppBm4Bm1X31avDbXzw8OtphbcV1hB73ns+2gfLM
	qcug/AfvImxP0My5QGCq/tVkIwZyKb0HYmX7oFVLru21DNVBL9jB3PAQ+DymC+XE0SZCCgmAAx0
	bvP4CoOta5fKutYjbxZFXK1Uzbza8+7iXs78U6RJSjNBqEhVf2lg3Gw2q/K/xx6s6sFkP/OLd9c
	uF8ybmXerQPizoKPGz1OdbPt3sqwToXI2shsQp5TvoCJFG67w5ydR+eX9PsVDz7cJBywNPI/HP2
	8hP2/7lWzo9oJgjjG+SzwAtsa6fd+tv/oq0EyPfh1jw9RLx4ZNBLEw7B9DIkf8R6rNetws5wizR
	gMdoE3F7y5BaQGJ/N2QFN74zcEqMt2FQ2JGNJw72hqoVXf5ShByI0Z77uQmHOT/TeKD+V9/3G0j
	UXXJgwJmv1tFgqMjo1ZYb7aQ4wTvaCO5kHeStk2GeUcIRnBE0lh4=
X-Received: by 2002:a05:620a:2990:b0:95c:5f1f:88b4 with SMTP id af79cd13be357-95c5f1f89aemr1370033385a.76.1798383271305;
        Sun, 27 Dec 2026 06:54:31 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:30 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [RFC PATCH 0/4] of: Create the sysfs files of properties on demand
Date: Sun, 27 Dec 2026 09:54:25 -0500
Message-ID: <20261227145429.71634-1-zhangfeionline@gmail.com>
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

This is an RFC: it adds an interface to kernfs and one to sysfs, and I
would like to know whether the direction is acceptable before going
further with it.

Every file in sysfs has a kernfs_node from the moment it is created,
used or not: 136 bytes, its name and its slot in the IDR. Most files
are never used. For the devicetree it is nearly all of them: after
booting Debian 13 with the tree of a phone, none of the 17659 files of
properties had been looked up, and only the directory of the root
node, with 7 of them, had been listed.

This series creates the files of devicetree properties when they are
looked up or when their directory is listed:

Patch 1: kernfs gets lazy directories, whose owner is asked on lookup
and before readdir to create what is missing.
Patch 2: sysfs offers that for private binary files.
Patch 3: the devicetree uses it.
Patch 4: removes the non-lazy variant, which has no user left.

It is on top of "of: Drop the bin_attribute from struct property" [1],
which is on top of "of: Fixes for the sysfs side of the devicetree" [2].
Patch 4 removes the non-lazy functions that [1] adds. They are kept
separate so that [1] can be merged on its own.

[1] https://lore.kernel.org/r/20261227145312.71222-1-zhangfeionline@gmail.com
[2] https://lore.kernel.org/r/20261227145155.70808-1-zhangfeionline@gmail.com

Memory saved, this series together with the one below it, measured as
described there, plus the pages of kernfs_node_cache and
radix_tree_node:

  devicetree                         nodes  properties   below    with this
  OnePlus, SM8850                     5732       38111  3492 KiB   9732 KiB
  Samsung Galaxy S23 Ultra (SM8550)   5340       32538  2912 KiB   8168 KiB
  OnePlus, SM8750                     4101       19823  1708 KiB   4852 KiB
  OnePlus 12R (SM8550)                3591       17351  1488 KiB   4200 KiB
  Google Pixel 9 (Tensor G4)          2320       16891  1460 KiB   4176 KiB
  Google Pixel 8 Pro (Tensor G3)      2255       16341  1408 KiB   3952 KiB

What I would like comments on:

- Files that were created are not removed again when they are no longer
  used. A system on which something walks all of
  /sys/firmware/devicetree ends up where it is today. As far as its
  sources tell, Android does not: the recursive restorecon of /sys in
  ueventd skips directories without an entry in file_contexts.

- sysfs serializes the callbacks and the reports of changes with one
  global mutex, which is held over GFP_KERNEL allocations. That is
  enough for the devicetree. It would not do for attribute groups, of
  which the test system looked up 109 of 10208 files after boot, and
  which are the bigger gain if this direction is right.

- One change that user space can see: a property that is added at run
  time to a node which has a child node of the same name used to get
  the file "name#1" and has no file now; a message says so. dtc warns
  about such trees (node_name_vs_property_name). Details in patch 3.

- SELinux: when a directory is given a label of its own, the files
  that are created in it afterwards take their label from it, as new
  kernfs_nodes do. So if only the directory of a node is relabelled,
  its property files that were not used before follow it, where they
  kept their label so far. If that matters, kernfs could create the
  files of a lazy directory before it sets a security label on it. The
  files are created with kernel credentials so that the label does not
  depend on who looks first. With the Debian policy, in permissive
  mode, the labels in the tree of a phone are otherwise the same with
  and without the series. Other policies were not tested.

Tested on arm64 under QEMU, with KASAN, lockdep, DEBUG_ATOMIC_SLEEP and
kmemleak where it applies:
- each patch builds without warnings (W=1) for arm64, powerpc and
  sparc64; checkpatch --strict; sparse; the OF unittest passes
- names, modes, sizes and contents of the 17659 files of a phone tree
  are the same as without the series
- a test module (not part of this) changing a node in a loop while
  readers list and read it: 61 million changes in 5 minutes, no reports
- lookups racing with the addition of a property, 3000 rounds: the
  file is always found. Listings racing with updates: 0 and 1 of 20000
  listings in two runs miss the property that is being updated, against
  3000 without the series.
- failslab: every allocation in turn failed (fail-nth) in open, stat,
  read and getdents of files that did not exist yet, and while
  properties and nodes are changed; then 10 % of all allocations of
  readers at random. Only -ENOMEM comes back, the next try works, no
  leak, and afterwards the tree in sysfs is complete.

Pengfei Zhang (4):
  kernfs: add lazy directories
  sysfs: add lazy private binary files
  of: Create the sysfs files of properties on demand
  sysfs: remove the non-lazy private binary files

 drivers/of/kobj.c           | 178 +++++++++++++++++++++++++-----------
 drivers/of/of_private.h     |   3 -
 fs/kernfs/dir.c             |  89 +++++++++++++++++-
 fs/kernfs/kernfs-internal.h |   6 --
 fs/sysfs/dir.c              |   2 +
 fs/sysfs/file.c             | 119 ++++++++++++++++--------
 fs/sysfs/mount.c            |   3 +-
 fs/sysfs/sysfs.h            |   2 +
 include/linux/kernfs.h      |  10 ++
 include/linux/sysfs.h       |  38 +++++---
 10 files changed, 336 insertions(+), 114 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 9874e45f9ce0114c0d8247f52a99c5dbdb77b9e7
prerequisite-patch-id: c51fe04776d0f37bfc12ceeca43ce6da52b6748b
prerequisite-patch-id: cfc2630693833d1c794d9b07cd2a4eb389faa89d
prerequisite-patch-id: 5df4a3b5026a9cb9e14cd940b9443a8ab5a54f43
prerequisite-patch-id: 9429236fad3685406fdf44346f74bf1e76dc91c8
prerequisite-patch-id: 90d3d333ac77dfa5a71e9f1a81da72031d7ba2cb
prerequisite-patch-id: 4b28c2a2d35edd96bebf1411a8a939f3068d41ab
prerequisite-patch-id: 8b229de3313095592e6c4e16527b27f5002fdfb2
-- 
2.47.3

