Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768665;
	b=hynhznb9xklUn5A12eTw14Aa+E/Ko0YsDtutJuDv+7vDKOwPvVnMgy6uriqrqAfWcfo+
	 BgRhkoaZj4uLPYlDVOGQQii76tk/78F2G5GSSR6eCLL9cgiwQ/HezKqmRz2x2simzzo96
	 k9Y+W+vNjuymvvNz1kFm+/vZKXqH7uHgKTO23yp23JWvWvBycL1u0IKCnyMg9x9agihiH
	 YZjvtOaHdRMxfsYU7taRGBSoVr98PPoJXbcUGdFgiTHLN9+FFivc0jmH5+Sz8p72G/90d
	 aPkKzX1GiVE5n92qls0aoug/Y9CamWuDKUlTJ6Tb8bArtwG9iytn6fqykPBtjI+4Mpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768665;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=utt9bYBSmZj0yUmymN+rgrQNoSlQj+rEGfSuQ6gSGzo=;
	b=XqDrbpFFqSuxrXIfq7G1sa8pVhWJU77hnExbJpYTrUYUvhe4/p4KovQWmqWlQR9cYRi5
	 iwWUsQtS8TvmCGBUw4vyOKtRaywURXKvV2Fcpd7YwWh5OkZK326ahXBIJTI2Ik84HhZTS
	 SPdvVV9ZW2pwNr2nsQ3oQsvT2dtgKnGjE5p7GG7Cf/3V+cKvnroc9yuIEzb6L3T2bTze7
	 XsEbfkkhY7pIT+utWqOFUmI8Q+sWW6MuuEbZX/CFLbX5CC19Xy4Qo6X2udxKqv1zelxnO
	 +IIe8vg4GqyAVDNmvkiDBJJqPjjBdgKNKyW553guf7lEBV0XpL5rqGvIGFKRBrrkoEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s0bCYWuV;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CC7606A68C
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 22:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CC7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s0bCYWuV
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=QHwnZcKb8LluBCyOJBDrQchLBDrvQq0ZTUkkGk2shGo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796768663; v=1; x=1797373463;
 b=s0bCYWuVdPyhxyzjnZxw9PICifq/UD+umfxUC3J4mmOPB/vdJgAuui0+K5yeAbp1j/1YGnF/
 1p2ONz7wBJkU6ufQywu4w0kJsQ2vvAyNLwyXonsL3wVSC/vGdHtwHGs2NxbZReLqsuaiqPo2VsO
 etFUIxyrZAIFUhaZDXizwc2Q=
X-Envelope-To: driver-core@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id df341fcf120ff439;
	Tue, 08 Dec 2026 22:24:23 +0000
X-Mizu-Trace-ID: df341fcf120ff439
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 3/3] seq_file: start with a 4K buffer regardless of PAGE_SIZE
Date: Tue,  8 Dec 2026 14:23:34 -0800
Message-ID: <20261208222408.67218-4-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208222408.67218-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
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

The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
init_on_alloc, all of it gets zeroed.  Most seq files are far smaller:
on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
status and cgroup files, yet nearly all of them had a 64K buffer.

Start with 4K, as kernels with 4K pages already do.  sysfs still gets
PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
A record that doesn't fit grows the buffer by doubling, running ->show()
again for each step, and a read() of a multi-record file returns about
4K at a time.  Both already happen with 4K pages, where nothing changes.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 fs/seq_file.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/seq_file.c b/fs/seq_file.c
index f4acbb8f9f2d35..d3fd283fc43043 100644
--- a/fs/seq_file.c
+++ b/fs/seq_file.c
@@ -18,6 +18,7 @@
 #include <linux/cred.h>
 #include <linux/mm.h>
 #include <linux/printk.h>
+#include <linux/sizes.h>
 #include <linux/string_helpers.h>
 #include <linux/uio.h>
 
@@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
 static char *seq_alloc_first_buf(struct seq_file *m)
 {
 	if (!m->size)
-		m->size = PAGE_SIZE;
+		m->size = SZ_4K;
 	m->buf = seq_buf_alloc(m->size);
 	return m->buf;
 }
-- 
2.53.1-Meta

