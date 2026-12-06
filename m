Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518699;
	b=u2KXe2VdvisOjj6+259rcN+s8vdx2GWM7lTOP+++e80puxF2TrvoqRdcL+3tPFvZDy2D
	 lXNsEEm16dfz3N4p6bOSAvuAXWRNJjekMIM8ExTqGrdPlBzNdEe6oBlwj1wd0ksyMOeK5
	 665KCppoulwidgp889OaZFPmt06yiGE0Dn72FjC3/2ApvlXK4dZqrNpXzLg2qwc4RxfmC
	 S+OovTTXx3d977zysvYcCd18bjlnXXkmzAnp5HDPvKNIoxQgPtcW9I4MCB+hRT9BOhKwq
	 aj0SIqEdYbMrYw9JLwigHglkImgvg+M7weOtNS9/++m4BqtaqjX1ooBlFn1cizcYymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nKAFCVUj25vr4LNM91fNEUof4E8h3KDKn1/TWnlJV3g=;
	b=wZPUww/ehhBPE+oPEPVTlCgH3D1SnSBZC0lOCovPd9vaaoyoMkiuY9grwZqVhV/W3cmb
	 6QlLi+R8Mxd4H9pQHA21P0GvxAwDf4ueB7/QFwsClKU4AVjwmBtOnJoj1kn3TZazGaSaO
	 TeW9hb8Ghg5rXztNkUFSLRigrDWibvQzORFOFLe/N0puZbCRQWXte3JZMcBpzDMOD8SOO
	 m6Nx9/GnG+t8hkSAs5iyFMIYWJR0foAEB4S2Aj2gPifeyicV0p4W17SsvlaEtsCZzxCff
	 ZLYrjXLP0iBHdrBc/FxEd7fOXdtLrPFzgoySoecWfsX5GDK2Ainnzxz1ue2VTVv5LlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhvMsyrV;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B84606A330
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 00:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B84606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhvMsyrV
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2427069c88.1
        for <driver-core@lists.linux.dev>; Sat, 05 Dec 2026 16:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518697; x=1797123497; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKAFCVUj25vr4LNM91fNEUof4E8h3KDKn1/TWnlJV3g=;
        b=qhvMsyrVA4nM+4Q9YJPDa8jFnfXX/hpXlYhe33HyWbOfthe70IOSdUiJxzzTioELKm
         tzkAe4GcXQwY8MU1fA9KS2kdovg6i/izrVTWe3JA0NVDoMtQZ1bvJrqbRc+HKkhShMXH
         i2rn9lGVTTYnGrTsQhf/jBA67Mm4jWJ9uDV7sxjYQfV475o+NCWt21eep1wqtKVwVsEp
         3a7HUk8VrhZqVH6AtEPtEQIEX9tF7T2TzuLXjk4/Qe4Sg3FgF8smRpa0LFwORfi9Ij9I
         xrLbtiCpJDTG/B16QSsro4ZNAeKBbudVp0+5uzHkxZqxvlfGyu/LTk8f6xYf2znYdASY
         muIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518697; x=1797123497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKAFCVUj25vr4LNM91fNEUof4E8h3KDKn1/TWnlJV3g=;
        b=zJAZqZAnOy3bradk0VubX3OTQkiT23Pq9exUqhbKL+hRiAWrFNZSJIDhWlELeDvaqK
         PI+00/nCD/Okx+kR+nr/d/DlNbcmBPtXe02KB1yhRWL1IDhuUKoQxgAXRO/55cQxCuF9
         oqC6cYfL3qgKPyxBROsoT5o24uOaNT04hfaaMMiHMro2nmqbtSDpXYZEU9NuySEfWhDJ
         J3dhNaoo/u+4A2oEOHPAnmOnxLfzIKb5fzdnqaADV3khMIQTWGDbqtMvr6/vJb17xNxk
         t5l6nsXEfMthbPflAVoF6iVbG03zQarS61kHIco7NPnJy7GO62guHdydbIc/pcFpIYPB
         4w8A==
X-Forwarded-Encrypted: i=1; AL+hErEPaLYZV0mNTVr0EgcEqdvLDwoeIklkyK+rEPT2bOGXqsmJMyvJTwD/Bp4ltYps8DUVUSGnPi8+elAlMw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+lAX3sNDO2XY2RhtWOLPWGtX6ChZtOHclTKGzXlC4jjBqjPG2L
	QHV30QGCN2zIMUaLNxnZUZIIpS/smjv/0eDvs+yrMfMfKZSLONWV2MU1
X-Gm-Gg: AZFdTZc3VE7GF24BeOeMRG/OIf+XjN4Mobamk6X6fEn516m4630biynlduZnFI5WRhe
	8EwE6uGbCgxuy9jcUvg7fkSv95aJGTmhjtwGnf4MUMq7sXuguqN6o55FQe6bADCnpEF8aO76Nvf
	rGDK0Le7VYawWENp1/xIIkWdGdTSECX/+MLIszscsar/dPWu7y4+WVIH8A2o5C1YRWrE/pZme1d
	rP8PAVg/tBVgbkIrUjQO8i3zwUCSaMOTUh8wG+Jx8tPKXCdrmp7FXj25ZofsKzO0I8TwJKOtuGg
	9RUqxzYX7NcyRJaznxhPLNaxXCQ6FjGhJTbCaFpqqLs4OvevLqU+2Y/zUeXauEpsQciXuRWCx4V
	kASKN/kdgjU1Xc+TsYQSSqU2fG9OniUGFSmMzvx9GoZeyrmCP5k6tRM7TSR71liLNa+f3aVciYB
	nDQgHR/54J9ank+IuboznifPpCBLpl+KPnfjVf3H6sKSy8Ghj69RYP/g/b5RR03Zmlu3X1ZkyVy
	dqiBvaB3xj1bS1dILJodLQgjSNmezbDlBoCg/5p+f5ap+OYN7epk5iYpFSY9bQQn0+c47xDzOWE
	uB7uY3rmulCid5GQY9Mk
X-Received: by 2002:a05:7022:5f0a:b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b5d70e0ffdmr5394301c88.20.1796518697475;
        Sat, 05 Dec 2026 16:58:17 -0800 (PST)
Received: from cachybull ([2a09:bac5:49f8:372d::57f:56])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm19367296c88.12.2026.12.05.16.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:58:16 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mfd: core: Remove software node after unregistering platform device
Date: Sat,  5 Dec 2026 16:57:55 -0800
Message-ID: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
X-Mailer: git-send-email 2.56.1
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

mfd_add_device() attaches cell->swnode before calling
platform_device_add(), but mfd_remove_devices_fn() calls
device_remove_software_node() before platform_device_unregister().

If the child driver propagates dev_fwnode() to a sub-device (for
example, i2c-designware sharing its fwnode with the i2c_adapter
device on Intel LPSS), removing the software node first clears
fwnode->secondary while the sub-device is still registered. When
platform_device_unregister() subsequently tears down the child,
software_node_notify_remove() sees dev_to_swnode() == NULL on the
sub-device and skips cleanup, leaking a swnode reference and
leaving a stale sysfs symlink that triggers a warning on rebind:

sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'

Move device_remove_software_node() after platform_device_unregister()
so the secondary software node link stays intact until the child
driver and any sub-devices have been torn down, while still detaching
cell->swnode synchronously before mfd_remove_devices() returns rather
than deferring to platform_device_release().

With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
acpi_unbind_one() moves the secondary node attached by this device
onto dev->fwnode and clears the shared fn->secondary, so the
subsequent device_remove_software_node() drops the reference taken in
mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
so device_remove_software_node() clears the secondary node directly.

This change strictly depends on "driver core: swnode: only release
owned secondary software nodes"; without it, reordering leaves a
shared ACPI primary node with a dangling fn->secondary
(use-after-free on rebind).

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
---
Danilo offered to take this patch through the driver-core tree on top
of Dmitry's series if Lee is fine with providing an Acked-by [2].

Changes in v2:
- Rebased on top of Dmitry Torokhov's series "driver core: swnode: fix
  release with shared primary fwnode" [1], which tracks secondary
  software node ownership via DEV_FLAG_SWNODE_ADDED and handles
  detaching shared primary fwnodes automatically in set_primary_fwnode().
- Dropped the shared_fwnode / set_secondary_fwnode(dev->parent, NULL)
  workaround from v1, which leaked cell->swnode on non-ACPI shared
  primary fwnodes.
- Documented why the reorder is safe with DEV_FLAG_SWNODE_ADDED and
  its hard dependency on Dmitry's patch 1/3 in the commit message, and
  added an inline comment in mfd_remove_devices_fn().
- Tested on Lenovo IdeaPad Slim 5 16IRL8 (Intel LPSS / i2c-designware,
  ELAN06FA:00 touchpad: 10 intel-lpss + 3 i2c_designware unbind/bind
  cycles) and KUnit (platform-device-swnode, property-entry,
  software-node-links).

v1: https://lore.kernel.org/r/20261204181605.22364-1-cesarcibrian.ai@gmail.com
[1] https://lore.kernel.org/r/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com
[2] https://lore.kernel.org/r/DND6CYGDKSSC.1ZXTPX17DK3GF@kernel.org

 drivers/mfd/mfd-core.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26..c425efce7 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -368,9 +368,6 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	if (level && cell->level > *level)
 		return 0;
 
-	if (cell->swnode)
-		device_remove_software_node(&pdev->dev);
-
 	scoped_guard(mutex, &mfd_of_node_mutex) {
 		list_for_each_entry_safe(of_entry, tmp, &mfd_of_node_list, list)
 			if (of_entry->dev == &pdev->dev) {
@@ -383,6 +380,14 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 					       cell->num_parent_supplies);
 
 	platform_device_unregister(pdev);
+
+	/*
+	 * Sub-devices may share our fwnode; drop the software node only after
+	 * they are gone (device_for_each_child_reverse() holds a ref on dev).
+	 */
+	if (cell->swnode)
+		device_remove_software_node(&pdev->dev);
+
 	return 0;
 }
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
prerequisite-patch-id: ed0efd312ca226c19c3c6916586712f824a1b169
prerequisite-patch-id: 81bc64d09d9fff08f990ad2644078b100f3ee30d
prerequisite-patch-id: 411121a99a0e343557184b4b20615ca0b5ceab02
-- 
2.56.1

