Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415602;
	b=caH/H7kRqzpgBEQYEEgPpoNqOSTSmx1ZLiW82L1z50tl9yVzpPwDArwunJ+9cq1dD88+
	 3SaCdJTlD4QNGFlm3Oz9g4KJxCpavUPBkBkcuuC+PGBqH5euYVlmQM93kk0Oi699SfH1E
	 R1E6U0TiXP3DxuphfXDwfZpgIPexcOrgJf8lKlJ5KPjN3TATuch8KzHnEuUxFzPj88+4O
	 zpaiu6YyD4mlfgaTDYZbdLE3aHMKcr3jQgZ7BXaYFaPIyvhbi/s35dN7ZSNlD7dx+ICD6
	 AN7OALHfqCY5s+3loBah8s+NjnuXLlQAQVZ1yQoTgviJhYxlUbE7KdHTfKgiSkEWwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415602;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:X-SMTP-Authentication:X-SMTP-Authentication:
	 From:To:Cc:Subject:Date:Message-ID:Content-Transfer-Encoding;
	bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
	b=aq8RZAzoesfcBWsMfaH7nL1xwJUL4EvgMSX5CkK5o3XviGg0YH/4DexYuxXH/xCPm2WC
	 xt9yNz6D8gRh2QuyzAw47w8AazY5drukV1tqgJtZ1VBtNGDgt7fpVBnGmTZeQwREJmEwI
	 pbEGy2+W7Cnqz65NSUUx1UqhpeMqsOL99i8H3etRw80vJ9dTK45tBMJ/JT0Q1rNTnSWCo
	 mM8esuB8zQQ078oCvlMBz13jcf4HsJc18CXLu5nZ+1K/HR7VZphydwO4oeaZJKPpvjq26
	 jdkJjxTXoVXmq+NM9ZgaGZwTKLiM3Vzhro1AzW2VCw4/c8yRtioGG+NbWdIfyznx+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arista.com;
	spf=pass smtp.mailfrom=arista.com;
	dkim=pass header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=Arista-A header.b=BMezjAGQ;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049B4606A32D
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 20:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=arista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=Arista-A header.b=BMezjAGQ
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f06ff94acfso9659405ad.0
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 12:20:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415601; x=1797020401;
        h=content-transfer-encoding:message-id:date:subject:cc:to:from
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
        b=WR3/Iz1Df/+XZ1TuWPRSF8WwGwXRryiifO7j9cr7p53rmyG4KYOTWozPzsqklL/mSo
         VQ0Z+m/xQNMrXeKZNiu0Gqa/C9q3YllkeI6sM57Z0TNUOuGGGChw82YINTG4waK+whR0
         qroeJzLYaF3mOLFGgMjYtQWa+qf+HiobBOE+djUqmCFwoXNKL73upUsyc6OBTI6JfAG0
         f0KKPbLiE1oeDmeWtSSgL1CRqHdzTILgR342rwtIOgA7j48AcBXnStIZ2yztlVSmaPWp
         g20ZkdbIgO5ULxa+07IZrZqaSzNgVqoLmYGSYTWPdp69/OR8XabPZ/DHGSVB88OksYe6
         GTxw==
X-Forwarded-Encrypted: i=1; AL+hErHJgyY/8kL1gxrqasa5wnyWLHmLCZ4gHQQuMy7dT6zdqALSIOlTODeZiDMfs3gXafizuWUMypGT21k1WA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqezh5H5HTB1/KW8gg3YCwN3jaXahSHvULFwJTu8eCV3YzZMfe
	5Y/kMCpdyde/HpYxL2LClH2to5JEmsBA6Sl2tzPIUQq8ofFGxbTdbS+gN7iKGfziycQqULoECYk
	tpM6p+UoXUUnv0OTnFlpdeoklm6ZXvLuQSg==
X-Gm-Gg: AZFdTZdACPaco8fSzt+n4n4xpy928OcychnsX/Y4SAukEIg/afsVnypvPbIytyvtxkx
	V6URZ7++UnpLDt6PgPbuQCewfDolmWjotdIzHSBbjzNANXVkq1z1FGfv1QYAi9hjXgpuPyDeUAp
	yITfe2fY0hLJp98IRkNnjasM2JPFn1isNAC0+psXmV6mpTJaLpyn1Ok4ob+RjFPd5xf/dLWxJgo
	+SNyOPRhOInsAfIufiWPFIR3FFtOGYDzD55XE1Zb61+fCUNYN3AgO3wwqMgBKCT2J2E8MUj1my/
	0PrC/CgQ4Ghb+HoQlpSdbOnz4Z2FvOqIG0S3m80Qxt/G13lRf7ylGxvvg5kbg87pOUtxi5GeRdN
	uBZXznYpvjfg/citxnol45fT57xNj4yocfw==
X-Received: by 2002:a17:90b:3c06:b0:3ae:521e:767f with SMTP id 98e67ed59e1d1-3b5e066a4acmr2363690a91.36.1796415601115;
        Fri, 04 Dec 2026 12:20:01 -0800 (PST)
Received: from smtp.aristanetworks.com (mx1.aristanetworks.com. [74.123.28.25])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm4343999a91.7.2026.12.04.12.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:20:01 -0800 (PST)
X-Relaying-Domain: arista.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com;
	s=Arista-A; t=1796415600;
	bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
	h=From:To:Cc:Subject:Date:From;
	b=BMezjAGQCbKmsHSpPQ5CUr3wOGOeFb+ufBSmh8dn9z/p9XdICmW8emtIAdrKbKG6m
	 A6WOt8P3CBkz4QIL8OK/xYbY0fTrZEWtXjh4BEWSlpE4kqTosFtAKuHU4hj8lEI8OB
	 ZN8U+jFCwJpIwcjG39AhbZwy7fBjfoO+jDkC7zZku2IUmff2URrM/OQgCJ1cQlcllF
	 Lj/3e9CvFdzc1J6VZ+5VMJD5L9Tw0DgW2yi47XpwhtGmoXQZyJ2/GPzvGQMtlIm4fh
	 L+mxkxb53N+s1Qpt8UyQmAUFkk9AorLseY8IMdY2Rox0RVxoLLsCLNUl1DGvMivxKN
	 zaYzKgrbbQGrQ==
Received: from kevmitch-g-eos-trunk-kernel7-2026-11-23.sjc.aristanetworks.com (dhcp-244-138-19.sjc.aristanetworks.com [10.244.138.19])
	by smtp.aristanetworks.com (Postfix) with ESMTP id 5CE48100523;
	Fri,  4 Dec 2026 20:20:00 +0000 (UTC)
X-SMTP-Authentication: Allow-List-permitted
X-SMTP-Authentication: Allow-List-permitted
From: Kevin Mitchell <kevmitch@arista.com>
To: Tejun Heo <tj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chengming Zhou <zhouchengming@bytedance.com>,
	Kevin Mitchell <kevmitch@arista.com>,
	stable@vger.kernel.org,
	driver-core@lists.linux.dev (open list:KERNFS),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 RESEND] kernfs: fix race to increment for nr_mmapped in kernfs_fop_mmap()
Date: Fri,  4 Dec 2026 12:18:19 -0800
Message-ID: <20261204201816.236782-4-kevmitch@arista.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list

Counts of files to be released (nr_to_release) and mmapped (nr_mmapped)
files were added to kernfs_open_node in commit bdb2fd7fc56e ("kernfs:
Skip kernfs_drain_open_files() more aggressively") to optimize
kernfs_drain_open_files(). A WARN_ON_ONCE sanity check was also added in
kernfs_drain_open_files() to ensure that these counters were brought to
zero once all files had been drained.

Modifications to these counters were protected by kernfs_open_file_mutex
everywhere except for in kernfs_fop_mmap(). This caused a race condition
where some nr_mmapped increments could get overwritten even while the
correct number of kernfs_open_files with mmapped == true were present in
the kernfs_open_node's files list. Consequently, the iteration in
kernfs_drain_open_files() would underflow nr_mmapped and the WARNING
would fire.

To fix this, acquire kernfs_open_file_mutex around nr_mmapped updates in
kernfs_fop_mmap.

The nesting of->mutex -> kernfs_open_file_mutex is safe as
kernfs_open_file_mutex is acquired last avoiding the possible cycles
highlighted in commit f83f3c515654 ("kernfs: fix locking around
kernfs_ops->release() callback").

Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Mitchell <kevmitch@arista.com>
---
Resending rebased on driver-core linus at v7.4-rc3 and no functional changes.
- Link to v3: https://lore.kernel.org/all/20260731190850.235909-2-kevmitch@arista.com

Changes in v3:
- Remove stray linebreak and cc stable.
- Link to v1: https://lore.kernel.org/all/20251119191758.612694-2-kevmitch@arista.com
- Link to v2: https://lore.kernel.org/all/20260731010914.233067-2-kevmitch@arista.com
 fs/kernfs/file.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/kernfs/file.c b/fs/kernfs/file.c
index cca9f83fc..bba59d4e7 100644
--- a/fs/kernfs/file.c
+++ b/fs/kernfs/file.c
@@ -495,8 +495,11 @@ static int kernfs_fop_mmap(struct file *file, struct vm_area_struct *vma)
 
 	rc = 0;
 	if (!of->mmapped) {
-		of->mmapped = true;
+		struct mutex *mutex = kernfs_open_file_mutex_lock(of->kn);
+
 		of_on(of)->nr_mmapped++;
+		mutex_unlock(mutex);
+		of->mmapped = true;
 		of->vm_ops = vma->vm_ops;
 	}
 	vma->vm_ops = &kernfs_vm_ops;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.51.0

