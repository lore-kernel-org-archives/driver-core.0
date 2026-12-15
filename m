Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366456;
	b=Wt8RbmP+5EE2cRI37F09gugax4X2HVoywnRDzasr2Xm/djG1+ZRJLRjstG9QJQ8tIeHW
	 12zWaaa+Zp4T9NOfC4KxyfjnAiXYQigiEj+vnCPt0gU2JtHbdfQOGwY+7wzZcFTj+x/wU
	 WNyb0lAMEAf5Uft/SiSk0AQOHUhmIT3A1wZkmzbK5Zcg2XIt5JYSnGjdl+7Ny0doftkKY
	 hLrZ2AtlcwQhl04yP4qN/N0Xe45wc0ep5vODLfbgDZ7w3uUcx2gOJ8erqNb4JrVqtjtGU
	 6NPoKQXPOKypiv8OTMV7Hpqzr7NcOZPvgHPlXPOdJke5h3fL0120tn6vf8Im153Twug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
	b=AZjQmXjShxtNmkgza1BJhmLscZ0zflHWiop2H1AFwWb/64hTbONs6B9377+Z5gJOuLUu
	 R+8MkQQBY8SBTee74+tUb9MH779I6B1xCGV0g/p4wEv94OnwWzVWkABr2sz/40IYXvUwc
	 fw3uzGRnm4Gk6XfGYHZuQMYTA2n4mKIq7FU7PYPCRsMZsEYnL3TECtPnFfdkzB5Y6yUDr
	 jJKLWuf7vJ6UyqxweuDsbo6OxrHJd+1g/HK0A0ymqWgHDs1j8WrE874JAxEaIpWBBTP5u
	 o0m37RD1pZPxkZmh/pqE+shWVLIILQu3wwlgoXTgithxQBHKXJbjCN/QJxjVP4Xm0QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbNI3GQw;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0A1606A32C
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 20:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbNI3GQw
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386d1859e1cso953237eec.0
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 12:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366455; x=1797971255; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=VbNI3GQweJU+odeqS4Jl+lRQwgOAJVkSBJu5CfdEpZaAK6h2DCkgqZdamvJmXfFALJ
         4BpZKIqzWwH2F/guSzAUtxAw4kTpNAhJqHKhqr/loXUkPo7h5Q/yEzEr/6/1RmSu6+oq
         HmwzSJvhRBm0NZI+WB+Lc2eAUo7oeX5Coq4puJCv2Lfh7dRAOYOorb+xA8rSh/JJlwea
         92sPaTvG6+zU3M5NX5QH0NW2souqqQr1CWCECKP5evGgScSTewn3f8IjuZuOk32plcjd
         I7uIMul1aCoYi/H50bTlrTpI+CDyIFtAbr864p6AiXSJ7bDSFRi1Pd9wTSQwtQpf1Uu1
         TpOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366455; x=1797971255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=RT+kLncQGsW85KofwNgatiTf/p9ItDcPHe+h7bnRYy3+MeYyeqKVtleNSsMNxk+IVe
         sOCWh7JDh2agZOEbAPbne5Y3qOReKv5q3lqAY6gB3MHdynsRVWrJUODZRD+vSFRNW1Pj
         8o8ho4VQu1Uypi5fAKUrywUt0KPwygfYh6ITuBIb61yeo8GzsXlhVM7sg66SzTl4UJGE
         IYVXP6uCKLC/TYdMhRrP5mq4AE6piy92SorEme3vqowDb/w8NMwBEfPVO7U0MyoteFnX
         lu0O2nJCvT3iEYOynN0L+sWSowocu7/qnDnxO5+jx5i+qZdzLpRU9ENxcAhha0xGDtr9
         hiCw==
X-Forwarded-Encrypted: i=1; AL+hErHcaFTmpdX4ySXzgPCsGf8l5rhKMPs5wlxMqY0YcQxEKwUf/D/3lBFeZ7LDiLP7YU08LuKXHkwodhf4gg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjN2wVgOmvu13yZgTj9jOrTb2KfrZdXk8y1kleGmbAUpRa1V/y
	1pQ+4z4SImPK09hpt8SgwxrWHGiUIX09oQRH+On8f/9AMAbIxX49Oyhj
X-Gm-Gg: AZFdTZfzTTyx2GhY//JCeZs8O/YQj4B82Wf9hG5kylgwEAz/kA0GkpjGQlh8gUaZUc+
	TLNaAE04vpRsRTAx/b4ik2H8cA9P0x6DJCDGpGgb4+jjzrJ0d/HOsTPkm3Bn65RBd5uH/E/TDGM
	3RsjQXDsF+ZklWFwn/FoRhzoj02tJBWiEbRlWmC7q5Bd7Gg5unytWHnXXHprOWHqyYJVmKT8qsc
	a3YdGOKSXW+NPVRZvOuQsrxXF3HnYsv6oqngNl4tVjojpfqSRgFShzzjf9V6NJSYUxu7VrTg+5j
	sKQ3+rFJEH4yvSE1L8u2zdZ032txpHGcaJDn/SP0Bhi1mQqsEp961/KCa4Mgka1Va8XZn5Sz1ei
	ZDEEO83QDmoN7O9nIk1l96GlSX4pSkjw08V9PZL56l6rtSev/NEeqo3Fqj9RB0CNwsMooXN9hbB
	wWW2KskPe3/SIZTJdOaNmjKEG+A8FVKUwD8OZLUX/e8LUXW7d7RWHn/nfZddZa2UK6OdeFKg6g9
	VSZ7eUTmvNqxXd43xoEJjnxW5ooKY7dp6Rpj9Y5n1bWfFu8rFXLvlg7UmEcRVd7Kt/OIl62UrL7
	rztGBksDCRZFw5pq+Op74+WgRs5278+ziUmT7bt0rVlwsJXjoZ2w4SQTlQ==
X-Received: by 2002:a05:7300:220f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a53f8d351mr891430eec.4.1797366454661;
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
Received: from cachybull ([2806:267:6409:13ca:7981:528e:5d0d:27ba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm7395183eec.13.2026.12.15.12.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] mfd: core: Remove software node after unregistering platform device
Date: Tue, 15 Dec 2026 12:27:13 -0800
Message-ID: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>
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

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Note on dependency and merge path:
This change strictly depends on "driver core: swnode: only release
owned secondary software nodes" from Dmitry Torokhov's series [1];
without it, reordering leaves a shared ACPI primary node with a
dangling fn->secondary (use-after-free on rebind). Danilo offered to
take this patch through the driver-core tree on top of Dmitry's series
if Lee is fine with providing an Acked-by [2].

Changes in v3:
- Moved the dependency note out of the commit message to below '---'
  as requested by Andy and Lee.
- Collected Reviewed-by tags from Andy Shevchenko and Bartosz
  Golaszewski.

Changes in v2:
- Rebased on top of Dmitry Torokhov's series "driver core: swnode: fix
  release with shared primary fwnode" [1], which tracks secondary
  software node ownership via DEV_FLAG_SWNODE_ADDED and handles
  detaching shared primary fwnodes automatically in set_primary_fwnode().
- Dropped the shared_fwnode / set_secondary_fwnode(dev->parent, NULL)
  workaround from v1, which leaked cell->swnode on non-ACPI shared
  primary fwnodes.
- Documented why the reorder is safe with DEV_FLAG_SWNODE_ADDED in the
  commit message and added an inline comment in mfd_remove_devices_fn().
- Tested on Lenovo IdeaPad Slim 5 16IRL8 (Intel LPSS / i2c-designware,
  ELAN06FA:00 touchpad: 10 intel-lpss + 3 i2c_designware unbind/bind
  cycles) and KUnit (platform-device-swnode, property-entry,
  software-node-links).

v2: https://lore.kernel.org/r/20261206005755.27703-1-cesarcibrian.ai@gmail.com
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

