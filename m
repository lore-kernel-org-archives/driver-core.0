Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706690;
	b=Q0mJxdBZ7YbUh2f8xSjjbgaJYdmxYztz+moNIM64EVhnCXWNmfhkKggiziVZHE3Fegum
	 8vhH9zip4yYDNnr7fQjpvjovhgBetVC5fbF3MxXq1kNfQsBqGQ+QFG64SViTndGjwF4uf
	 PB62gjtLKUQ0xiiQr67etU/Q07fDt0BEYHdxzjRkwoRMKL6GqKDIjTA+DDnOACirPQJVT
	 RpJJNctx0cyyf500oO2/zIlKpLPVqgdVvQWL4R3+xLkkxVPQJ4gianDTQWOl8OVzSqnFT
	 3/N9VmLRC777RAwVgwqw36KJP0sybKtjvtCjLk4Ivs1RYehKQEk6N5o4mcL3MorcboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u4P1uFyP0yVOUbY4n15CtDlrgMmqWkHmAniLY/NsqRw=;
	b=uECHu+jSxgDCU2sY2pPdaNNSDcz9aaGBff7TLyzN3JninRXlLdxskFX2ZLkJwBot69js
	 AB4n3B1Dl6U+gaG2EGmzU+UdTwFPoDnSs3agU2bbf8PFUow9w6PL52tMea1Go4BMkVa9Y
	 RC1rZtu4RSRPk/mtlTjrh34lv5iPg7V7h+kLrwpwUDFM9KUAZWp0yCQ5anhSTirfSNWMb
	 bVZtlhzHfpBB47DMSPir31ecF+L+MPNJdcm09fdBVPfQk303aUpJQQSfERZe+AwKSrdXb
	 2EUHW0qAtC9ifyTIkpCTJldScUJuX7yMMjSQs8BLe27G23YA17ULx0+JmHyLRuIumoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tcSOa+d/";
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558B9606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 08:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcSOa+d/
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so2068383eec.1
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 00:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706689; x=1799311489; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4P1uFyP0yVOUbY4n15CtDlrgMmqWkHmAniLY/NsqRw=;
        b=tcSOa+d/9gG+xDR9HV16wBbQUEe17LZ/UvYz7/Lxq0t9yMFQkHw+Ib0kJkT0y9BPSZ
         kM6GHAyFcHd5sUg+64mX/AUcCLpxcH+DswBM6j7evUTjOyfQIy39RkVcjtEBR4sP1Ywh
         qsmxOKDLYYm5fUeOyDdcCnIfH5rbl16B/YnV1ozRFh1EaKI3nF4eYGjyXUGZRjpHF71p
         XeBhIfPgnc6lWLUXq7qm6VlhO2ZFNj2KLDSz+YTIGhIvBWXQm6Rfjasif773DiqKtXTA
         jclsrDQm3rDS6fijv/ETYMP041UN/nXPGYQlNDq5XBqpvHX5nQLrv+b9A4kUzV1+aF0k
         gNdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706689; x=1799311489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4P1uFyP0yVOUbY4n15CtDlrgMmqWkHmAniLY/NsqRw=;
        b=zoIOmlXUV02vE7fex3XVdyW6/O3ezOQbVCWNOiu5eMu3nS8gcJKiZ3XyQ14kzdW4ep
         BaTAHY8vLoWF9kQCEcM2f1jOMuvYMgszxyHdEFAxdYVUSxchx0L0Xze5hEZmJlGmuwtc
         avV6Z2fhVgpijiqyl3nkbt/g7KB3zHL6mnDBY41kbnnuZAzu5Jg+aD3rjST/4Ezj8386
         ohHKPmlcZsIadG3+FmG407K36FfzBhcNIpOpTzYxfRfgJfI8VgEv6pXJZmoPZ3K+v2dv
         1nIUg5WjE2u9TKdh2IG+r756foj93GijK30dHXmEMXnP+szIfnDt4B7+EXppGS2/ImBu
         iQNA==
X-Gm-Message-State: AB4q+uGAURxYNLlROjs4zbQIaAwgxDGnS3kSG0dKmtz+l8gV1tSw6edx
	FAJzKvvDXtDYfj3r8y4Cpo1MOAd8I03DSgeJ8v83UOSMbjcSnPJkvsw+
X-Gm-Gg: AZFdTZecs8fjJ0OE2ihbafAz4yhQKjYTGBQdFDLn9u0anwZiFqiwGmaPAXEJ0ZBM2ps
	rlr7w0JuX9eCbnAPi5+d6/X850WNwLLhdAhno7ruEMoZFUZ/5CPxsZ2P8GwhdQc9BzwbzY6ohL8
	D7W6fs3H9sG1fnd/9sYLTRizZqNTiCWw5isgBJk73oujz7SeqxItbp77WioMExZcY/bc6yQprPj
	RtoUnUJoZSvICx4fjfsX+mLKmeUdJAx3qf84NXzGwIbnNFmHPsldjPhOdg9E7/lUmBMH7tiXNHp
	Anf9d0mIQn1eOQykgibVob3oVdCF/2mhebJPUYP9rz91133LRA5le5MyCZPN0ZQOidNQHnnfqmb
	1mrIi0rj61XDvPKDbtiaEJP8ZCCP9HPnNLm6qXypS7ZaSPGgkvVin5+EIR0PMZT23NJ2VF67ewh
	+X231dD158XzkWruWN9CQ+zVy1OY92gI+XVOVSsrEO9XBaW1aCAlFQ50FWRinYwOK7Pz9+p96pg
	WNF/7WiiTNNIwbUEN+ZbiknNkCbKFV9TMI2GyOvief6pVga1YLj2AJc3jKiNXFUOWbSmf+vIPfO
	ZxJOSZhO+9OaVxuTyeoIzHSgY/xz5MCyAFi/ZYe9YqOSpGS12+KjvEtW0w==
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38b27918350mr43292491eec.30.1798706689385;
        Thu, 31 Dec 2026 00:44:49 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm69113425eec.22.2026.12.31.00.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:44:49 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: [PATCH 2/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Thu, 31 Dec 2026 14:14:23 +0530
Message-ID: <20261231084423.35096-3-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231084423.35096-1-ankitkhushwaha.linux@gmail.com>
References: <20261231084423.35096-1-ankitkhushwaha.linux@gmail.com>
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

device_cache_fw_images() iterates over dpm_list by
dpm_for_each_dev(), and its callback dev_cache_fw_image() schedules
__async_dev_cache_fw_image() using async_schedule_domain() ->
async_schedule_node_domain().

However async_schedule_node_domain() falls back to executing
the callback synchronously when its GFP_ATOMIC async_entry
allocation fails or pending entries exceed MAX_WORK (32768).

callback trace -
	device_cache_fw_images()
	dpm_for_each_dev() -> lock dpm_list_mtx
	dev_cache_fw_image()
	__async_dev_cache_fw_image()
	cache_firmware()
	request_firmware()
	_request_firmware()
	firmware_fallback_sysfs()
	fw_load_from_user_helper() -> acquires umhelper_sem
	fw_load_sysfs_fallback()
	device_add()
	device_pm_add() -> again tries to lock dpm_list_mtx

Since the current thread already holds dpm_list_mtx, this results
in a recursive locking deadlock.

Fix this by collecting the fw_cache_entries for each device
matching resource first then schedule firmware caching after
dpm_list_mtx mutex is released.

Fixes: 37276a51f803 ("firmware: introduce device_cache/uncache_fw_images")
Reported-by: syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?id=c9af8e2acaca3ba57cd9dacb08ad55cc0a317f5e
Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/base/firmware_loader/main.c | 52 +++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/drivers/base/firmware_loader/main.c b/drivers/base/firmware_loader/main.c
index 7b4fc4587492..f11a14e9f4ec 100644
--- a/drivers/base/firmware_loader/main.c
+++ b/drivers/base/firmware_loader/main.c
@@ -43,6 +43,7 @@
 #include "../base.h"
 #include "firmware.h"
 #include "fallback.h"
+#include "../power/power.h"

 MODULE_AUTHOR("Manuel Estrada Sainz");
 MODULE_DESCRIPTION("Multi purpose firmware loading support");
@@ -1502,7 +1503,7 @@ static int devm_name_match(struct device *dev, void *res,
  *
  * So use it without `dpm_list_mtx` mutex held.
  */
-static void dev_cache_fw_image(struct device *dev, void *data)
+static void __maybe_unused dev_cache_fw_image(struct device *dev, void *data)
 {
 	LIST_HEAD(todo);
 	struct fw_cache_entry *fce;
@@ -1533,6 +1534,53 @@ static void dev_cache_fw_image(struct device *dev, void *data)
 	}
 }

+static void dev_collect_fw_cache_entries(struct fw_cache_entry *fce)
+{
+	struct device *dev;
+
+	device_pm_lock();
+	list_for_each_entry(dev, &dpm_list, power.entry)
+		devres_for_each_res(dev, fw_name_devm_release, devm_name_match,
+				    &fw_cache, dev_create_fw_entry, &fce->list);
+	device_pm_unlock();
+}
+
+static void schedule_fw_cache_entries(struct fw_cache_entry *fc)
+{
+	struct fw_cache_entry *fce;
+	struct fw_cache_entry *fce_next;
+	struct firmware_cache *fwc = &fw_cache;
+
+	list_for_each_entry_safe(fce, fce_next, &fc->list, list) {
+		list_del(&fce->list);
+
+		spin_lock(&fwc->name_lock);
+		/* only one cache entry for one firmware */
+		if (!__fw_entry_found(fce->name)) {
+			list_add(&fce->list, &fwc->fw_names);
+		} else {
+			free_fw_cache_entry(fce);
+			fce = NULL;
+		}
+		spin_unlock(&fwc->name_lock);
+
+		if (fce)
+			async_schedule_domain(__async_dev_cache_fw_image,
+					      (void *)fce, &fw_cache_domain);
+	}
+}
+
+static void cache_fw_image_for_each_dev(void)
+{
+	struct fw_cache_entry fc;
+
+	INIT_LIST_HEAD(&fc.list);
+
+	dev_collect_fw_cache_entries(&fc);
+
+	schedule_fw_cache_entries(&fc);
+}
+
 static void __device_uncache_fw_images(void)
 {
 	struct firmware_cache *fwc = &fw_cache;
@@ -1579,7 +1627,7 @@ static void device_cache_fw_images(void)
 	fwc->state = FW_LOADER_START_CACHE;
 	mutex_unlock(&fw_lock);

-	dpm_for_each_dev(NULL, dev_cache_fw_image);
+	cache_fw_image_for_each_dev();

 	/* wait for completion of caching firmware for all devices */
 	async_synchronize_full_domain(&fw_cache_domain);
--
2.56.1

