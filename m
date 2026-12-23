Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046860;
	b=H7elIZnf7GX4iavKp4PM0p2aZZ49Gu8trVnPzQg0j32hEmvCebv0Pwz/WaIO3BEbOtXQ
	 8cLUhe+oFkPWfeB/O2HHmKy1vblplks9r0OpATN8mOHwm0nfeVYAi+4rAJVP7It27AeTx
	 NZIaM3ZcYH1T6rri0ha9/RqHcVM39j1qiOrrWvBkgXP1b/lq0Vmt6Gocv+8eIxMhHdwVn
	 FITFDXVpty6D2MQ1Wjig5rdPMLNChroBmCtnt+QGuvI1CD8s34SxOu3p7kzkd+QtMgu3W
	 bwD04w6wAF9nXGH9SKb40ui6Ul18kat8RUPKYHLb3UgT5xEIFZwCc5grbtn/3YEeeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046860;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cQJ4zzHZD5EJhRSrhOZRNwRKmyOhfbcyGg8/ckXW9nI=;
	b=X8ZFYWWJS+KCAxNWV0v0T0ykXxPseACtejYl6jfzZrHT55wK1eJQoYe6XQf2IcsTceMv
	 6sN1X5JfkcwQUc9zA+3p9P3teDUeaceOq1fFxWs1u5EfRj5cLRxayapygq7T+H5zF3ayn
	 tP5NUURKTC7u/RbHlW+Wp3RmkNdEZuoP+amJYWfkZXnmi+ExHOpwuY8Z6ypiiDnRH+xKs
	 uhbuAQDE9B4LwMunOAFzWJgDd60rIxL18WV9fqpEQXYGADNqn2YnkSqlKGBqvYIpBidjd
	 snIpKnCHVWtZaD1qg+2SJ/U6sj1ztG9arR3zt0cme+l9nyKCQ7zdb1UYc7vyY/1gVMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=L8596QXf;
	arc=none smtp.remote-ip=203.205.221.149
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com [203.205.221.149])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96155606A337
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 17:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96155606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=L8596QXf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046857;
	bh=cQJ4zzHZD5EJhRSrhOZRNwRKmyOhfbcyGg8/ckXW9nI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8596QXfZUO5DBd0XmN3ifHi/4+QLsRV8FJKUK+7nQh8XjA7EJyabfD7wG5Ceuohb
	 TWa+Lha45cD/NUnmq6rGLCY49zQrtpYSbjFLgBoO6eWyqsYjj+7aF9/uQgzGU3to98
	 K8ell6GOjSAnDaBI24wseSDpSUcINtY57BDFhaNI=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 6E385660; Thu, 24 Dec 2026 01:27:35 +0800
X-QQ-mid: xmsmtpt1798046855tuna0k5ln
Message-ID: <tencent_7D993BFDE6DB5DA4B3F2C40C8E2E85CB6009@qq.com>
X-QQ-XMAILINFO: OUycJhUUya+/27z8336zCWT+HMPY74vUbmFEXRBTTp3xSAEIg/gG/VCcl+NAqY
	 0pmXZG85yDZAHjDo/aR2UkTWBPUwwLVq0Sfd2oexG+yg0z0j75xkiywXznqntSfqf543F3Pky12S
	 fto9lyP3B4yYy641L0omdfk2IXWOTmbec3svG+WU1d+3eBoF3HyxGjXTXQY2HnM2MK1Ebt77xDSO
	 q9qvzvfIJtajkF0wURwwQjFG/u689UqnMPoOjWOkisD2+/xG2FJ37rAMT2Me53j6BwgSkq+PEpkX
	 kGRiDz/FJCKBHGHhhM3EDivGF6UXIhD2t2VDMKZDVeqHcPZJxQ8DnUCkNXxKTkzqdZ6GK7vGhYoa
	 mRqZ6HM/A3pkFa6Mj20djg+trvGwKpbkReLXbug65u630xYh2Xzgg0s9CCuqlRDcbdKWqdGJs4Wa
	 HY91UsPtWocK1xcp548zLHlML2ZohCL3l06w4Q4nT3+VbxJZCnl3uKa+Lx57e4tPCsQtP3k0jVS1
	 TtDscabzjfSVHBo83YBKJXI3fawkvbHW+rQiRQEgJ/mP1txGwQ8hsyL9cBKXFMu0D6yT2YWeHCGS
	 GiwhYaSuup+LKdt9TVnimiXbWZbTr0w0ixkWNpd99v9X+KUjTyi0MDwRf5D6UqpIkd3XPdMaSvmX
	 Y2Biq/4Rve2Jz6vmK/ovJ34XxZDRDwMh5MoB7B5mlpwAYLvQKiffrCKb858WrpkYgzbz11bzRLtw
	 WqDuqSfjmuTdsA0cdSUWVWDFzkmIY3c2jBh+xBHPF2NpaldwwjKenbV+SyUs1UU1kRjUjfj3iAJV
	 +MGt24+/gHi41i8A1e0JVyBB9pkqW1HfR1uoxx/kIbSyLEwlsujcM8XFbyCuEBpSeNbZwXURRHao
	 OhMLjrm8gpb6M+FyNfs7d5OEX4IjNUocKdCnGEsbNnBddmVZFWt2YpxdIIFkwkzNcBsa0hNuLD0y
	 y6nTuwFTetil1I6GknbT+WyJw4b8WeVao1b/68agN2Fquxvn9OIB0EwQ3zMgKi8QfkQfdmYwKVkq
	 HXdeQSUFVXqN1qewQ7DS3F/RhrqfVC+2Eb7F1zlcvjXmtcgKTwhAidfYSeXVQ8gcy8qssaNukZ61
	 idbYqG
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Ruiqi Liu <Pnut@vip.qq.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] driver core: distinguish skipped SYNC_STATE_ONLY links from errors
Date: Thu, 24 Dec 2026 01:27:28 +0800
X-OQ-MSGID: <20261223172728.38575-3-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172728.38575-1-Pnut@vip.qq.com>
References: <20261223172728.38575-1-Pnut@vip.qq.com>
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

device_link_add() intentionally skips creating DL_FLAG_SYNC_STATE_ONLY
links when consumer->links.status is neither DL_DEV_NO_DRIVER nor
DL_DEV_PROBING, because sync_state() links have no effect once the
consumer has already probed.

However, device_link_add() returns NULL both for this intentional skip
and for genuine creation failures (invalid flags, pm_runtime_get_sync()
failure, !device_pm_initialized(supplier), reverse dependencies,
-ENOMEM, and device_register() failure).  As a result,
fw_devlink_create_devlink() cannot tell the two cases apart: when
fw_devlink tries to create proxy SYNC_STATE_ONLY links (0x180,
DL_FLAG_INFERRED | DL_FLAG_SYNC_STATE_ONLY) on an already-bound parent
device (such as an early-bound power-domain controller whose non-device
child nodes reference later suppliers), it logs spurious "Failed to
create device link (0x180)" errors at KERN_ERR and returns -EINVAL.

Factor the implementation into a static helper __device_link_add() that
returns:
- a valid struct device_link * on success,
- NULL only for the intentional SYNC_STATE_ONLY skip (evaluated under
  device_links_write_lock(), avoiding any lockless status race), and
- ERR_PTR(-errno) on creation errors or invalid flags.

Update the "out:" runtime PM cleanup check to IS_ERR_OR_NULL(link).
Keep the exported device_link_add() API and behavior unchanged by
returning NULL on IS_ERR(link).  Update fw_devlink_create_devlink() to
call __device_link_add(), preserving dev_err() and -EINVAL for all
IS_ERR() failures while logging dev_dbg() ("Skipped device link ...")
and returning 0 when the link is intentionally skipped.  Update the
kernel-doc comment on fw_devlink_create_devlink() accordingly.

Child fwnode_link edges are intentionally left untouched because async
buses (such as SDIO and USB) can register child devices after parent
binding and still rely on those edges.

Testing:
- Physical Cool Pi CM5 GenBook (RK3588), 6-boot controlled HIL on
  Linux 7.3.10-edge with Rockchip patchset + Rocket NPU and lid DT
  overlays (zero test-fixture code deployed):
  * Boot 1 (unpatched) and Boot 2 (Patch 1 only): 3 Failed (0x180)
    errors per boot (2x power-domain@8 -> 2-0042, 1x power-domain@12
    -> spi2.0).
  * Boot 3 (Patches 1+2 with log_buf_len=4M core.dyndbg=+p): 0 Failed
    errors and exact 3-for-3 Skipped device link (0x180) dev_dbg hits
    (2x power-domain@8 -> 2-0042 at 1.520174 s and 1.631861 s;
    1x power-domain@12 -> spi2.0 at 1.620178 s).
  * Boots 4-5 (Patches 1+2, clean warm reboots without dyndbg): 0
    Failed errors, 0 Skipped output, all 3 Rocket NPU cores
    (1179210309) + /dev/accel/accel0 + vdd_npu_s0 (700 mV, users=2)
    healthy, devices_deferred empty, 0 Oops/BUG/panic.
  * Boot 6 (restore stock 7.3.10-edge-rockchip64 without Rocket
    overlay): stock 1x power-domain@12 -> spi2.0 Failed (0x180)
    reappears, confirming reversible causality.
- Offline ARM64 QEMU KUnit (40 independent QEMU boots / 41 archived
  console logs, PROVE_LOCKING + DEBUG_LIST + SLUB_DEBUG_ON, -smp 2,
  local-only fixture NOT included here): 24-run matrix drops all 4
  proxy phases from 1,1,1,1 Failed (0x180) to 0,0,0,0 while keeping
  genuine errors (!device_pm_initialized 0x180, unregistered supplier,
  reverse dependency 0x120/0x124, strict NULL public API); 3 dyndbg
  runs confirm 1 Skipped (0x180) per proxy phase and Failed on no_pm;
  3 PM refcount probe runs confirm balanced 1->1; 6-suite built-in
  drivers/base/test passes 24/0/0 (prod only) and 30/0/0 (with local
  fixture); =m module build + live QEMU init_module load passes 12/0/0
  with byte-identical Module.symvers (no new exported symbols); 5
  mode-mismatch checks, 1 abort/re-register check, and kernel-doc
  -none -Werror all pass.  (SLUB_DEBUG_ON was used, not KASAN.)

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Developed and verified with Antigravity CLI (Gemini Neon) and
  independently reviewed/audited with OpenAI Codex (gpt-6.3-astra)
  plus offline ARM64 QEMU KUnit and physical RK3588 HIL testing.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 drivers/base/core.c | 184 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 109 insertions(+), 75 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 4670353..ec7f2f5 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -744,69 +744,18 @@ postcore_initcall(devlink_class_init);
 #define DL_ADD_VALID_FLAGS (DL_MANAGED_LINK_FLAGS | DL_FLAG_STATELESS | \
 			    DL_FLAG_PM_RUNTIME | DL_FLAG_RPM_ACTIVE)
 
-/**
- * device_link_add - Create a link between two devices.
- * @consumer: Consumer end of the link.
- * @supplier: Supplier end of the link.
- * @flags: Link flags.
- *
- * Return: On success, a device_link struct will be returned.
- *         On error or invalid flag settings, NULL will be returned.
- *
- * The caller is responsible for the proper synchronization of the link creation
- * with runtime PM.  First, setting the DL_FLAG_PM_RUNTIME flag will cause the
- * runtime PM framework to take the link into account.  Second, if the
- * DL_FLAG_RPM_ACTIVE flag is set in addition to it, the supplier devices will
- * be forced into the active meta state and reference-counted upon the creation
- * of the link.  If DL_FLAG_PM_RUNTIME is not set, DL_FLAG_RPM_ACTIVE will be
- * ignored.
- *
- * If DL_FLAG_STATELESS is set in @flags, the caller of this function is
- * expected to release the link returned by it directly with the help of either
- * device_link_del() or device_link_remove().
- *
- * If that flag is not set, however, the caller of this function is handing the
- * management of the link over to the driver core entirely and its return value
- * can only be used to check whether or not the link is present.  In that case,
- * the DL_FLAG_AUTOREMOVE_CONSUMER and DL_FLAG_AUTOREMOVE_SUPPLIER device link
- * flags can be used to indicate to the driver core when the link can be safely
- * deleted.  Namely, setting one of them in @flags indicates to the driver core
- * that the link is not going to be used (by the given caller of this function)
- * after unbinding the consumer or supplier driver, respectively, from its
- * device, so the link can be deleted at that point.  If none of them is set,
- * the link will be maintained until one of the devices pointed to by it (either
- * the consumer or the supplier) is unregistered.
- *
- * Also, if DL_FLAG_STATELESS, DL_FLAG_AUTOREMOVE_CONSUMER and
- * DL_FLAG_AUTOREMOVE_SUPPLIER are not set in @flags (that is, a persistent
- * managed device link is being added), the DL_FLAG_AUTOPROBE_CONSUMER flag can
- * be used to request the driver core to automatically probe for a consumer
- * driver after successfully binding a driver to the supplier device.
- *
- * The combination of DL_FLAG_STATELESS and one of DL_FLAG_AUTOREMOVE_CONSUMER,
- * DL_FLAG_AUTOREMOVE_SUPPLIER, or DL_FLAG_AUTOPROBE_CONSUMER set in @flags at
- * the same time is invalid and will cause NULL to be returned upfront.
- * However, if a device link between the given @consumer and @supplier pair
- * exists already when this function is called for them, the existing link will
- * be returned regardless of its current type and status (the link's flags may
- * be modified then).  The caller of this function is then expected to treat
- * the link as though it has just been created, so (in particular) if
- * DL_FLAG_STATELESS was passed in @flags, the link needs to be released
- * explicitly when not needed any more (as stated above).
- *
- * A side effect of the link creation is re-ordering of dpm_list and the
- * devices_kset list by moving the consumer device and all devices depending
- * on it to the ends of these lists (that does not happen to devices that have
- * not been registered when this function is called).
+/*
+ * Internal helper for device_link_add().
  *
- * The supplier device is required to be registered when this function is called
- * and NULL will be returned if that is not the case.  The consumer device need
- * not be registered, however.
+ * Returns a valid device_link pointer on success, NULL when a SYNC_STATE_ONLY
+ * link is intentionally skipped because @consumer is no longer unprobed or
+ * probing, or ERR_PTR(-errno) on creation errors or invalid flags.
  */
-struct device_link *device_link_add(struct device *consumer,
-				    struct device *supplier, u32 flags)
+static struct device_link *__device_link_add(struct device *consumer,
+					     struct device *supplier, u32 flags)
 {
 	struct device_link *link;
+	int ret;
 
 	if (!consumer || !supplier || consumer == supplier ||
 	    flags & ~DL_ADD_VALID_FLAGS ||
@@ -814,19 +763,20 @@ struct device_link *device_link_add(struct device *consumer,
 	    (flags & DL_FLAG_AUTOPROBE_CONSUMER &&
 	     flags & (DL_FLAG_AUTOREMOVE_CONSUMER |
 		      DL_FLAG_AUTOREMOVE_SUPPLIER)))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	if (!(flags & DL_FLAG_STATELESS))
 		flags |= DL_FLAG_MANAGED;
 
 	if (flags & DL_FLAG_SYNC_STATE_ONLY &&
 	    !device_link_flag_is_sync_state_only(flags))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	if (flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) {
-		if (pm_runtime_get_sync(supplier) < 0) {
+		ret = pm_runtime_get_sync(supplier);
+		if (ret < 0) {
 			pm_runtime_put_noidle(supplier);
-			return NULL;
+			return ERR_PTR(ret);
 		}
 	}
 
@@ -836,20 +786,21 @@ struct device_link *device_link_add(struct device *consumer,
 	/*
 	 * If the supplier has not been fully registered yet or there is a
 	 * reverse (non-SYNC_STATE_ONLY) dependency between the consumer and
-	 * the supplier already in the graph, return NULL. If the link is a
+	 * the supplier already in the graph, return an error. If the link is a
 	 * SYNC_STATE_ONLY link, we don't check for reverse dependencies
 	 * because it only affects sync_state() callbacks.
 	 */
 	if (!device_pm_initialized(supplier)
 	    || (!(flags & DL_FLAG_SYNC_STATE_ONLY) &&
 		  device_is_dependent(consumer, supplier))) {
-		link = NULL;
+		link = ERR_PTR(-EINVAL);
 		goto out;
 	}
 
 	/*
 	 * SYNC_STATE_ONLY links are useless once a consumer device has probed.
-	 * So, only create it if the consumer hasn't probed yet.
+	 * So, only create it if the consumer hasn't probed yet, and return NULL
+	 * to distinguish this intentional skip from creation errors.
 	 */
 	if (flags & DL_FLAG_SYNC_STATE_ONLY &&
 	    consumer->links.status != DL_DEV_NO_DRIVER &&
@@ -924,8 +875,10 @@ struct device_link *device_link_add(struct device *consumer,
 	}
 
 	link = kzalloc_obj(*link);
-	if (!link)
+	if (!link) {
+		link = ERR_PTR(-ENOMEM);
 		goto out;
+	}
 
 	refcount_set(&link->rpm_active, 1);
 
@@ -943,9 +896,10 @@ struct device_link *device_link_add(struct device *consumer,
 	dev_set_name(&link->link_dev, "%s:%s--%s:%s",
 		     dev_bus_name(supplier), dev_name(supplier),
 		     dev_bus_name(consumer), dev_name(consumer));
-	if (device_register(&link->link_dev)) {
+	ret = device_register(&link->link_dev);
+	if (ret) {
 		put_device(&link->link_dev);
-		link = NULL;
+		link = ERR_PTR(ret);
 		goto out;
 	}
 
@@ -996,11 +950,80 @@ out:
 	device_pm_unlock();
 	device_links_write_unlock();
 
-	if ((flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) && !link)
+	if ((flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) &&
+	    IS_ERR_OR_NULL(link))
 		pm_runtime_put(supplier);
 
 	return link;
 }
+
+/**
+ * device_link_add - Create a link between two devices.
+ * @consumer: Consumer end of the link.
+ * @supplier: Supplier end of the link.
+ * @flags: Link flags.
+ *
+ * Return: On success, a device_link struct will be returned.
+ *         On error or invalid flag settings, NULL will be returned.
+ *
+ * The caller is responsible for the proper synchronization of the link creation
+ * with runtime PM.  First, setting the DL_FLAG_PM_RUNTIME flag will cause the
+ * runtime PM framework to take the link into account.  Second, if the
+ * DL_FLAG_RPM_ACTIVE flag is set in addition to it, the supplier devices will
+ * be forced into the active meta state and reference-counted upon the creation
+ * of the link.  If DL_FLAG_PM_RUNTIME is not set, DL_FLAG_RPM_ACTIVE will be
+ * ignored.
+ *
+ * If DL_FLAG_STATELESS is set in @flags, the caller of this function is
+ * expected to release the link returned by it directly with the help of either
+ * device_link_del() or device_link_remove().
+ *
+ * If that flag is not set, however, the caller of this function is handing the
+ * management of the link over to the driver core entirely and its return value
+ * can only be used to check whether or not the link is present.  In that case,
+ * the DL_FLAG_AUTOREMOVE_CONSUMER and DL_FLAG_AUTOREMOVE_SUPPLIER device link
+ * flags can be used to indicate to the driver core when the link can be safely
+ * deleted.  Namely, setting one of them in @flags indicates to the driver core
+ * that the link is not going to be used (by the given caller of this function)
+ * after unbinding the consumer or supplier driver, respectively, from its
+ * device, so the link can be deleted at that point.  If none of them is set,
+ * the link will be maintained until one of the devices pointed to by it (either
+ * the consumer or the supplier) is unregistered.
+ *
+ * Also, if DL_FLAG_STATELESS, DL_FLAG_AUTOREMOVE_CONSUMER and
+ * DL_FLAG_AUTOREMOVE_SUPPLIER are not set in @flags (that is, a persistent
+ * managed device link is being added), the DL_FLAG_AUTOPROBE_CONSUMER flag can
+ * be used to request the driver core to automatically probe for a consumer
+ * driver after successfully binding a driver to the supplier device.
+ *
+ * The combination of DL_FLAG_STATELESS and one of DL_FLAG_AUTOREMOVE_CONSUMER,
+ * DL_FLAG_AUTOREMOVE_SUPPLIER, or DL_FLAG_AUTOPROBE_CONSUMER set in @flags at
+ * the same time is invalid and will cause NULL to be returned upfront.
+ * However, if a device link between the given @consumer and @supplier pair
+ * exists already when this function is called for them, the existing link will
+ * be returned regardless of its current type and status (the link's flags may
+ * be modified then).  The caller of this function is then expected to treat
+ * the link as though it has just been created, so (in particular) if
+ * DL_FLAG_STATELESS was passed in @flags, the link needs to be released
+ * explicitly when not needed any more (as stated above).
+ *
+ * A side effect of the link creation is re-ordering of dpm_list and the
+ * devices_kset list by moving the consumer device and all devices depending
+ * on it to the ends of these lists (that does not happen to devices that have
+ * not been registered when this function is called).
+ *
+ * The supplier device is required to be registered when this function is called
+ * and NULL will be returned if that is not the case.  The consumer device need
+ * not be registered, however.
+ */
+struct device_link *device_link_add(struct device *consumer,
+				    struct device *supplier, u32 flags)
+{
+	struct device_link *link;
+
+	link = __device_link_add(consumer, supplier, flags);
+	return IS_ERR(link) ? NULL : link;
+}
 EXPORT_SYMBOL_GPL(device_link_add);
 
 static void __device_link_del(struct kref *kref)
@@ -2168,7 +2191,8 @@ out:
  * device link from the consumer to a missing supplier.
  *
  * Returns,
- * 0 on successfully creating a device link
+ * 0 on successfully creating a device link, or when a SYNC_STATE_ONLY device
+ *   link is intentionally skipped because @con has already probed
  * -EINVAL if the device link cannot be created as expected
  * -EAGAIN if the device link cannot be created right now, but it may be
  *  possible to do that in the future
@@ -2240,10 +2264,20 @@ static int fw_devlink_create_devlink(struct device *con,
 			goto out;
 		}
 
-		if (con != sup_dev && !device_link_add(con, sup_dev, flags)) {
-			dev_err(con, "Failed to create device link (0x%x) with supplier %s for %pfwf\n",
-				flags, dev_name(sup_dev), link->consumer);
-			ret = -EINVAL;
+		if (con != sup_dev) {
+			struct device_link *dev_link;
+
+			dev_link = __device_link_add(con, sup_dev, flags);
+			if (IS_ERR(dev_link)) {
+				dev_err(con, "Failed to create device link (0x%x) with supplier %s for %pfwf\n",
+					flags, dev_name(sup_dev),
+					link->consumer);
+				ret = -EINVAL;
+			} else if (!dev_link) {
+				dev_dbg(con, "Skipped device link (0x%x) with supplier %s for %pfwf\n",
+					flags, dev_name(sup_dev),
+					link->consumer);
+			}
 		}
 
 		goto out;
-- 
2.47.0

