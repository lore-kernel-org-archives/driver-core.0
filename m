Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643900;
	b=ENsbmcKbp5ijFp88dGu6LMCG84g+j0wcpGTj5Ql9Z+lvx1Nz4DTLoBDQ4l6QuYN7D5NQ
	 RZ5FgrC0TpXPFeUugeDuWso99bec+gH9a/cQeZnsraKsePgusPUhAv4kzEDWX2zULRO1B
	 OaDjVdIehKACIveqAquOq0Ap3MRrKkVgDfOOGO/AWLY4mHmAlI+OBorLMyl3XsTAIkpx6
	 mXSBB4NVKKkp/jNhd3XKdqUIq1Yf9eF7Aix+X1oGg0cz3GOtrU0ddKUGxnYA2A4hhw3zs
	 HMQUb3GXGWZaq120H/QU2VHFGQkTzx991DVbFmF7h0w7chvlKsnPMkbN6/BHyFAY/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6O/SXQNtWB4+i4s/XsNJt2cPjJYZheUJ0DCrvwaMkWo=;
	b=DHJcQBrVAinv/3HSOjfJIdSAJLZE6QAdXXLFLev/kNSBi5AzhpvB2uz4eGxDWSSdVivi
	 u+1XMm+/1k1zr0E58D5pyZKPhWI8XLt1A1gCX9VInfbau0V9/b8TG7thN0a0dCNVOiUHR
	 NUpnVAPLXSlRyYoAox/qnouqa+RttIc3SSu5YA0qnX/0nvdHhDtp09JLYU1xMgumq5aVO
	 7qwLhU5HY2FfDS7O7/I942I5AcHOQKV1xlRjrDqu43wNLJIRFCkVrxPTm0IenJTij041S
	 ORngNV6BWjYu/7W/n8YoGFvQXyIjg3DiEer9GTcSSkhnI0lBAmKRZkq2uO/K/+2KjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1ZNG0AH;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0D6606A683
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 15:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1ZNG0AH
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95302c86c24so911602785a.0
        for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 07:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643898; x=1799248698; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6O/SXQNtWB4+i4s/XsNJt2cPjJYZheUJ0DCrvwaMkWo=;
        b=x1ZNG0AHEem3+DlZXO2mF2XsIthwwRAksbgbhlCNlUpZbEXbeTWJhwRTrTniIdqlPz
         Tui/Bskq6Ft1v4gIJRvt0ABKdMDxj5xkEtiuJ1hS6hhC+PjP8JyCad6gHOYWo4pGvtgf
         H2caJmgoKTqMOZq10GCTTIaqQ7lc/hQus57lSwx029l0hFVqcxnwebF0ZIGcqEdrei3p
         l8SrxDptfymztrQWzHvHzEPvK6TNfWJcZFJ9/oWnusAAdMrSkGWNI7oIRQsISMYtboIm
         8vyjtSKjlrqprDXkAbTFQN6GWQ/od40V9iUWWHgoplp8/4NdjMYNlBIPfVEOqEiVdAlU
         JYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643898; x=1799248698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6O/SXQNtWB4+i4s/XsNJt2cPjJYZheUJ0DCrvwaMkWo=;
        b=Qid/iqBpWvxYfp8yO2/YQm1HQePGtWsgsWFbzigksRYgci9kpb2LLlQCNf43oirJiW
         groDwU9Is7eZ13mqv/rKsSXFa9GijMzRr9rmj/Lq14S9ZpoxMztg51p6dHdpl7fExYts
         HNGBooOYnNCQPlpc6Z+y9OQEcp9o1r80X8x/7TsQnoacDVAqkT0jQxXBypIYqNqakdCn
         k4r49c5qt8W+hBQuJi1FpNHtwYfLr0wMqyhtSbw4VTRK9J6kTPIYX1RwQQOkXvOeiV/n
         m8rOjryWYgWUva1nnlvJrWZezZrmui4CcnfMpr9w3geaHCg8M7sbmjg4lSkqdb+Ff6yn
         4+qA==
X-Forwarded-Encrypted: i=1; AL+hErEZ2MdIeuOjAyvC589xmsH9o7THEiA7qozz9oW2nt7YNArr0biZmS3H6nCpHMwKRlBbsutaa/a7P6q31Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFg/Q4u4si0lEPoQWLFFGSA5BHQ05R471d/66nznWikHyuJggdp
	mlXBlCLkyEHjNvi29PTiUcPMfKWS3Q/xTNUwcq2LRPfxJMAbvCFHyOjV
X-Gm-Gg: AZFdTZfPkQjLzHnSu5SmEFV2Tqingb3H4kuS5UshYfNel/UzdW6mIceE/BWLcfv3/KT
	C7CHcYBjfY84s11AHI7S16+Jki1eJuJ+ajIxaw7KrtcKzD8Go2InYmqqqtf22L75Y5HnHnvZ5KI
	KNpRrzUK5D1sdbqgOivoR9JjL0+MiEEXHH/RhmmJR6bl9b2pK36SJe/xqgAsfa5pQkaRvBH5aMJ
	Wf4MzafkwaYidjyR5nE0nIDbpMgkBS35eSwMB3Z7nyQPaNqk+ShHO4ooltGUNpcaZqt2UWfPOiz
	fiHW4fuXGZDd7MMPfqsj3lCfvc/GH7wU2IPX8Ftd2AUvRyvFqV54zdbkAnPOvAaWVaYn/AiaTwd
	y4NGQaFwtjFSnEmSeJSkepBAHaiCbP0xmvKbAkwGGnVdtR6fYS0cVCOpdvdqXfjq3pSEcwIba9N
	0uqjXdUcZWgWdoKP9neZxvnIZhyHrT89HQ5FwrXq6DEoi+nxMyHnDI8Pe9v5mvAtPfbP4/mrdWQ
	R3BN7dkaViRRyJAcuLw3w8kkbi1V/ZK6kxspBD4ZoyhCyIXgk8OcpZMjt0/gWse1CEmzD0Az9yQ
	72jnBDc7WUlQWzhx446EVMHkUcihOJl5lfCljwJwYmdGBMPjli0CXjG5foc9DSSkv8rfzpXpQEy
	4xJqwpxMjTKX5pzFy/7Kg1JPHcuOVxHqtouTHVHNI8OxKls34G7U=
X-Received: by 2002:a05:620a:a70c:b0:955:66ef:178a with SMTP id af79cd13be357-9562d088731mr3705409585a.74.1798643898498;
        Wed, 30 Dec 2026 07:18:18 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:18 -0800 (PST)
From: "Pengfei Zhang (Xiaomi)" <zhangfeionline@gmail.com>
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
Subject: [PATCH v2 0/3] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:18:13 -0500
Message-ID: <20261230151816.77175-1-zhangfeionline@gmail.com>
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

Two things stood in the way of removing it. The file of a property
could have another name than the property, which had to be kept for
the removal of the file. And sysfs has no file without an attribute.

Patch 1 creates the files with the names of the properties only, so
that only nodes are renamed, which Rob Herring suggested for v1. A
property whose name is taken has no file then. Patch 2 adds a read-only
binary file to sysfs that is described by a pointer of its owner, with
one read function per kobj_type. Patch 3 uses it for the properties and
drops the bin_attribute.

Why a new kind of file in sysfs for one user: because that user has
tens of thousands of files, where the others have a handful per object,
and a smaller bin_attribute would still be one per file. The changelog
of patch 2 has the alternatives that were looked at.

What changes for user space, from patch 1: a property whose name is
taken in sysfs was "name#1" there and has no file now. That happens
when a property is added to a node which has a child node of that name,
and when a node has two properties of one name. A warning says so, as
one did for the renaming. A child node that is attached to a node with
a property of its name is "name#1", as before. Everything else is the
same: names, modes, sizes and contents of the files, checked for the
17659 files of the fourth tree below, which is the one that the
changelogs quote.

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

The table is the one of v1; v2 allocates the same. The OnePlus 12R was
measured again with v2, three boots: 1492 to 1516 KiB, of which
1216 KiB are from patch 3 and the rest, the copies of the names, from
patch 1.

The trees are built from the sources that the vendors publish, base
tree plus the overlay of the device. The two biggest ones needed
MAX_FDT_SIZE raised to boot under QEMU, which doubles the size of a
tree that it is given. Systems that boot with ACPI have no such files
and gain nothing.

This is on top of "of: Fixes for the sysfs side of the devicetree" [1],
of which patches 2 to 6 are in dt/linus, and of v2 of its patch 1 [2].
The base is mainline: patch 2 does not apply to v7.4-rc1, which
dt/linus is based on. Patch 2 is for sysfs, patches 1 and 3 are for the
devicetree. Patch 1 does not need the other two. If the new sysfs
interface is acceptable, it may be easiest to take all three through
the devicetree tree with an Ack for patch 2. I will rebase and resend
after v7.5-rc1 if that helps.

An RFC, "of: Create the sysfs files of properties on demand", goes
further and creates the files only when they are looked up. This series
does not depend on it.

[1] https://lore.kernel.org/r/20261227145155.70808-1-zhangfeionline@gmail.com
[2] https://lore.kernel.org/r/20261229165648.82167-1-zhangfeionline@gmail.com

Tested on arm64 under QEMU:
- each patch builds without warnings (W=1) for arm64, also without
  CONFIG_OF_DYNAMIC and without CONFIG_SYSFS, for powerpc
  (pseries_le_defconfig) and for sparc64; checkpatch --strict; sparse
- the OF unittest passes (471 tests) after patch 1 and after patch 3
- a test module (not part of this) changes properties and nodes on
  request; a script compares what user space sees after each step with
  the kernel without the series: the only differences are the files
  "name#1" of properties, which are not there
- after patch 1 and after patch 3: a property is added, updated and
  removed while a child node has its name; the creation of the file of
  a property fails (fail-nth), a child node gets the name and the
  property is removed; a node is attached with two properties of one
  name and either is removed first. The directory of the child node
  stays, the file of the first of the two properties stays until that
  one is removed, and nothing is reported but the taken names and
  the failed creation.
- the same module changing a node in a loop while readers list and read
  it, with KASAN, lockdep, DEBUG_ATOMIC_SLEEP and kmemleak: 5.3 million
  changes in 5 minutes after patch 1, 6.1 million after patch 3, no
  reports
- failslab: every allocation in turn failed (fail-nth) while a property
  is added, updated and removed, also with the name taken; then 10 % of
  all allocations of readers failed at random. Only -ENOMEM comes back,
  no oops, no leak, and afterwards the tree in sysfs is complete.

Changes in v2:
- new patch 1: the files of properties are not renamed (Rob Herring).
  A property whose name is taken has no file.
- patch 2: the lockdep class of the files is in struct
  sysfs_priv_bin_ops, so that users do not share one; the kernel-doc
  of @read described the arguments wrongly. Both from the Sashiko
  review [3]. sysfs_remove_priv_bin_file() returns nothing.
- patch 3: the file is removed by the name of the property; the search
  for the name it was created with, OF_SAFE_NAME_TRIES and the
  __GFP_NOFAIL allocation are gone
- tested again

v1: https://lore.kernel.org/r/20261227145312.71222-1-zhangfeionline@gmail.com
[3] https://lore.kernel.org/r/sashiko-outbox-289622@kernel.org

Pengfei Zhang (Xiaomi) (3):
  of: Do not rename the sysfs files of properties
  sysfs: add private binary files
  of: Drop the bin_attribute from struct property

 drivers/of/kobj.c       |  48 +++++++++---------
 fs/sysfs/file.c         | 107 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/of.h      |   3 --
 include/linux/sysfs.h   |  38 ++++++++++++++
 5 files changed, 165 insertions(+), 32 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: c51fe04776d0f37bfc12ceeca43ce6da52b6748b
prerequisite-patch-id: cfc2630693833d1c794d9b07cd2a4eb389faa89d
prerequisite-patch-id: 5df4a3b5026a9cb9e14cd940b9443a8ab5a54f43
prerequisite-patch-id: 9429236fad3685406fdf44346f74bf1e76dc91c8
prerequisite-patch-id: 90d3d333ac77dfa5a71e9f1a81da72031d7ba2cb
prerequisite-patch-id: 4990847871e38b4bb44d01da1b80ba50b5bf1e6a
-- 
2.47.3

