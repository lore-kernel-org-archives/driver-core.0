Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635590;
	b=nX14+/HyWq8fl+APXh9ZBxefEEkPuQ5y2zOZIJFXVPJi62t3OUXzg2GIxDc1zzyB3qX6
	 Q8Yu68fO37sv206u4G3QhAjgrJMHxdugkGJ4FKGc657JZu67JSC7Vq/9lUvLSwRgorRrz
	 y1D2yntCrMxcDNjrqaPZwC6heh6O3bco6CsSI4lBIVb6iXGklyDHnpmyEVgObOtFkus6Y
	 FbCX5QxQq1XTmaRKiWpSBnwlDB3e8sUF0OVy31oUF2elVF8bbiJG+xfm8zldElapJcqfe
	 9YZsb6Y/HlU3W4HlDzNa2E/483Ljps/DTUNo+HvAZXlX7mIBU4YoFu/yzT7zHJZ0EfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635590;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=fvPhYD3teNH4hpc83WkSbE4CtyVpk16Wxz8B//JE2eU=;
	b=CaJUshyJHsb8EXYzt9lKWXvJYhB2g6OHpuH2bQjvZL6XQxv0t/nuHMXvZUBpx18GQqRI
	 MZUpmUt4UfBkwZtJz9vRH5fuGgWAp80EqlSznQa6DuaCFqfm7CZylcNd2zMdTy7njy9Au
	 8pxXvZ5qg1K/gC+4LqFs0FGlTrabxLchDBhqJKArGyA+GP8bwQpovEyqb7fDlEpmLpCv7
	 MpT4nDIPIa4XiWYzisgruPJvi45L0rJnMLZV1gJM3hBxUh2vtZSkhOtw14GISqg5j1Udq
	 2zPAim6NMBW7v//uWGRMDOOVZcevHJH1f53q044fgPRqZuTS+hxQU1pnTtw8aL4NEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=X6tRM+wI;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23652606A31F
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 12:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23652606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=X6tRM+wI
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c0594ac;
	Wed, 30 Dec 2026 20:59:37 +0800 (GMT+08:00)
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
Subject: [PATCH v3 2/2] arm_mpam: Fix per-CPU memory leak on probe failure and disable
Date: Wed, 30 Dec 2026 20:59:19 +0800
Message-ID: <20261230125919.1743252-3-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2c708dee903a1kunm76f7e5ec9e7af
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGEwaVh8eGUJDGUlLThpIHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=X6tRM+wIOdkAi/HWdqDd9fkJZJ0N80De5g8IEK+UBDIDK+M9ZDQgSzfpJTNArh32q1gbbbn3iYPte9H5NnP1TxAad9uDMraASdHhfhYHgpq4qhheiAqiUTMOqvwsOv6Tst/nLCdJR4ZNXiDUQQ8zNpphYYTiCcdFjLS04nxCygA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=fvPhYD3teNH4hpc83WkSbE4CtyVpk16Wxz8B//JE2eU=;
	h=date:mime-version:subject:message-id:from;

__setup_ppi() allocates msc->error_dev_id with alloc_percpu(), but
neither probe failure nor mpam_msc_destroy() frees it. If probe fails
after mpam_msc_setup_error_irq(), or if MPAM hits a runtime error and
mpam_disable() tears down all MSCs while keeping the platform driver
bound, the per-CPU allocation is leaked.

Allocate msc->error_dev_id with devm_alloc_percpu() so early probe
failures release it automatically, and call devm_free_percpu() in
mpam_msc_destroy() after mpam_unregister_irqs() has released any
per-CPU error interrupt so runtime disable frees the memory immediately
as well.

Fixes: 49aa621c4dca ("arm_mpam: Register and enable IRQs")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v3:
  - Call devm_free_percpu() in mpam_msc_destroy() to cover
    mpam_disable() as well (Ben Horgan).
  - Drop Cc: stable and move tool note out of the commit description
    (Ben Horgan).
  - Drop v1/v2 Reviewed-by tags due to the added mpam_msc_destroy()
    cleanup.

 drivers/resctrl/mpam_devices.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 02ae535be692..75b14fa8a866 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2356,7 +2356,7 @@ static int __setup_ppi(struct mpam_msc *msc)
 {
 	int cpu;
 
-	msc->error_dev_id = alloc_percpu(struct mpam_msc *);
+	msc->error_dev_id = devm_alloc_percpu(&msc->pdev->dev, struct mpam_msc *);
 	if (!msc->error_dev_id)
 		return -ENOMEM;
 
@@ -2426,6 +2426,10 @@ static void mpam_msc_destroy(struct mpam_msc *msc)
 	list_del_rcu(&msc->all_msc_list);
 	synchronize_srcu(&mpam_srcu);
 	mpam_pcc_chan_put(msc->pcc_chan);
+	if (msc->error_dev_id) {
+		devm_free_percpu(&pdev->dev, msc->error_dev_id);
+		msc->error_dev_id = NULL;
+	}
 	platform_set_drvdata(pdev, NULL);
 
 	add_to_garbage(msc);
-- 
2.43.0

