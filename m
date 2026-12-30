Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635586;
	b=teuRDJh753eTKC/7q812khVVcAn0Qz6Tg2X6SXf3ZVhUfhBmPeRuKquOkvEWpl9zHfSc
	 lHGrj/KDXoP7rPLR1ubJhKpL75qOqwbW5jSaSjzfevtWaLLpwez0T6Mb9HOvIchGeaWeE
	 T4VK4/yTfkRqutTUprtU28MR88zBGCRFi/dBnqJ4Dl5c9NwKWEJNyXAwN5+ZUkaJlASRv
	 o2pvGmu8401k2p0gTG2SEDC5k44/Bv3dyeJByBzgqmgIkGjYZ+30M7XucLKOQkF9WmR8f
	 dn5SJMusIcWw92AyEMIW9Jl+p1npu3htjJSq8CQZedwoT43Uw7IKZWJdKCdplaUNdIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635586;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=tllywFSQzEcRUZtwvihukwFqpJrXzJRt2SEQoTPPFrc=;
	b=eI5FkkTLRqRIpl+7ycCSAPqWp7A37o8TwRqlC5uuVhqICYpCBZfBtID1/WmqpTNfAIkh
	 pBEUnl9bf0zB9FUJHCdzi6y0elyMXmF9N2sawVcV+tZn9q0WBwt3QO0TDPQ4UEvxeBjwh
	 WfeIsgLVPy15VRvU3/lue3ORnwuI7XAnNDc388gMqAnOnFPphtfESb6qylgH01y8JFwNu
	 x/DRXgNFa0STFzyahIryHfdVF5AxraGw1pVCLj3AX+NiGNEK1oITAPzm+1Yu//Pzly0xN
	 Ud8tQrh13PJIsvXJ99jFxbHqLV2sXgp3ChZ6SngFI5PBwC9jaLwcng6X149BcEtGHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LbZsYhiN;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5017606A31F
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 12:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5017606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LbZsYhiN
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c0588f0;
	Wed, 30 Dec 2026 20:59:29 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	andriy.shevchenko@linux.intel.com
Cc: johan@kernel.org,
	corbet@lwn.net,
	ruanjinjie@huawei.com,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v3 1/2] Revert "devres: Remove unused devm_free_percpu()"
Date: Wed, 30 Dec 2026 20:59:18 +0800
Message-ID: <20261230125919.1743252-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2c708c23903a1kunm76f7e5ec9e795
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHkJLVk4ZGRhDGUwZSkIdTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LbZsYhiNLF8tNqptL5iJ/Ez1RbQZckoMIQANHLkbEV5k11Iem98rZ/WXzBRpKUGOYPjLkh/lOP7CwZBTX2KWypQk5ek4PMHQtj71toWRZc4EtDm5yfR23fyBWr9uZnQPRqmk/0rnLDAAu6S+Lb7FA6DZS90IR1fn0DnPZgARFBQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=tllywFSQzEcRUZtwvihukwFqpJrXzJRt2SEQoTPPFrc=;
	h=date:mime-version:subject:message-id:from;

This reverts commit 4d24145a7833c14a6521dfab57c5f10076a0110f, placing
the declaration in include/linux/device/devres.h alongside
__devm_alloc_percpu().

The arm_mpam driver needs to allocate its per-CPU error IRQ dev_id with
devm_alloc_percpu() so early probe failures clean it up automatically,
while also freeing that allocation explicitly when MPAM disables itself
at runtime without unbinding the platform driver (matching its existing
devm_free_irq() and devm_kfree() teardown). Restore devm_free_percpu()
for this user.

Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 .../driver-api/driver-model/devres.rst        |  1 +
 drivers/base/devres.c                         | 25 +++++++++++++++++++
 include/linux/device/devres.h                 |  1 +
 3 files changed, 27 insertions(+)

diff --git a/Documentation/driver-api/driver-model/devres.rst b/Documentation/driver-api/driver-model/devres.rst
index 4f0b90e7e138..2249965af6de 100644
--- a/Documentation/driver-api/driver-model/devres.rst
+++ b/Documentation/driver-api/driver-model/devres.rst
@@ -384,6 +384,7 @@ NET
 
 PER-CPU MEM
   devm_alloc_percpu()
+  devm_free_percpu()
 
 PCI
   devm_pci_alloc_host_bridge()  : managed PCI host bridge allocation
diff --git a/drivers/base/devres.c b/drivers/base/devres.c
index 9d9842fc5a19..18f334a36502 100644
--- a/drivers/base/devres.c
+++ b/drivers/base/devres.c
@@ -1311,6 +1311,13 @@ static void devm_percpu_release(struct device *dev, void *pdata)
 	free_percpu(p);
 }
 
+static int devm_percpu_match(struct device *dev, void *data, void *p)
+{
+	struct devres *devr = container_of(data, struct devres, data);
+
+	return *(void **)devr->data == p;
+}
+
 /**
  * __devm_alloc_percpu - Resource-managed alloc_percpu
  * @dev: Device to allocate per-cpu memory for
@@ -1346,3 +1353,21 @@ void __percpu *__devm_alloc_percpu(struct device *dev, size_t size,
 	return pcpu;
 }
 EXPORT_SYMBOL_GPL(__devm_alloc_percpu);
+
+/**
+ * devm_free_percpu - Resource-managed free_percpu
+ * @dev: Device this memory belongs to
+ * @pdata: Per-cpu memory to free
+ *
+ * Free memory allocated with devm_alloc_percpu().
+ */
+void devm_free_percpu(struct device *dev, void __percpu *pdata)
+{
+	/*
+	 * Use devres_release() to prevent memory leakage as
+	 * devm_free_pages() does.
+	 */
+	WARN_ON(devres_release(dev, devm_percpu_release, devm_percpu_match,
+			       (void *)(__force unsigned long)pdata));
+}
+EXPORT_SYMBOL_GPL(devm_free_percpu);
diff --git a/include/linux/device/devres.h b/include/linux/device/devres.h
index a17077e07590..c5cf705f7528 100644
--- a/include/linux/device/devres.h
+++ b/include/linux/device/devres.h
@@ -210,6 +210,7 @@ devm_kasprintf(struct device *dev, gfp_t gfp, const char *fmt, ...);
 	((typeof(type) __percpu *)__devm_alloc_percpu((dev), sizeof(type), __alignof__(type)))
 
 void __percpu *__devm_alloc_percpu(struct device *dev, size_t size, size_t align);
+void devm_free_percpu(struct device *dev, void __percpu *pdata);
 
 unsigned long devm_get_free_pages(struct device *dev, gfp_t gfp_mask, unsigned int order);
 void devm_free_pages(struct device *dev, unsigned long addr);
-- 
2.43.0

