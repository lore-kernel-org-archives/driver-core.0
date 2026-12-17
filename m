Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521765;
	b=wLFvvpEdq0WiUaJ+sjOjDb6qVfroUfjhL+BmWNhImNYhDZ5qAwpyuHYGDCxDgVWpa82Z
	 gHw1Lb2bUOK2pwnrOefR7cosfUmrIrcAPtz05HCUd8UWk7oRkILfKy92h0bw5rG67ytoI
	 y6SdwQ0dJXHgZD69Mw3m+M7NZEm7wr1b1mC0bRO0GPFnWhrspDI9x50X9Q0b0AOna/9Mp
	 hz8DoxExjXiV6u7xzWXtHz4/K14NQzgIG/JCNVf5p/DkdVnyWvCIlYW28bvJxXtYFts0R
	 qWZxSt9bmQCM6EbOMa4TexgcGS1KotXtc4Qv1ttdAWoopfqNOHGg2tGgaU5HQRbTG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=Upa4BGGnZsJemok6yB6egX6vM2tfXlR4IgWqH7qlTU4=;
	b=uckqVGKu20oKDyOADQvdHjumNfXl5lSPt5cS4QWEVqUrVm7CpYmd0wDXYjaGvJrFkJOa
	 2Z8zUgknBoLUuMaV10t/18beglD5agyvZ6/+pW5nJvlQYsIIrHpue1A3WSPx6Ov29A5TP
	 S4NkeutAUNiZKr00/CQlsnXToRH2LfmkBdJm+QCZIu20xSB+iBtm6XLYkHgzPhCwtG6Wt
	 DjPGx0le8qfmBZ3bqDbNTmpuPiFKvyN7BZ7Uj1Hs/hojkzP0O8jpdJasUjMJkwEDgJ0ge
	 OJEOMap612fslXhpyNK7EzVBRWCbN8WnVB/dM9w3hHUzIYiaJr4ZOsU5w3gE5Af4y8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtAo87zw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549B1606A31D;
	Thu, 17 Dec 2026 15:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtAo87zw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2151F000DB;
	Thu, 17 Dec 2026 15:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521765;
	bh=Upa4BGGnZsJemok6yB6egX6vM2tfXlR4IgWqH7qlTU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gtAo87zwmYg4UQrtrgyQiM5vDlX+1JwC23EQzUfwVcii3jHsdFCTGVcaJLv3JHQKV
	 r8kvydl0wBsIn4xOLK89ZF+5UKRmj9JoDPYaZ9HqkcDP12PQxB1HhQ3XPtmMhSEBmV
	 K/64pS5w+DcvBMJzDJFoM6Pno4qpZIBnaZGvaKepZQNYrd4fD2fFg7NopuPJIlcv7l
	 Z9hsf2PxQpwrl/juZMOd1EvixHyl1JlC36CsZ76xGRM0RO96Vl6h6ymUTb6UYVUJio
	 Z6Zg32P0tunEMJLKxgNexAI9o8VUXLkW+TEG/TRP3jT0hJeRm43NH82b7vjd7JxWHm
	 Y7iVRLcF6kNag==
From: Leon Romanovsky <leon@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@suse.de>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] driver core: Report deferred probes through sysfs drivers_probe
Date: Thu, 17 Dec 2026 17:35:49 +0200
Message-ID: <20261217-driver-attach-legacy-v1-1-64c90fd93600@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

commit b8c5cec23d5c ("Driver core: udev triggered device-<>driver
binding") introduced the concept of "Systems who want to control the
driver binding with udev" can use the drivers_probe sysfs to trigger a
driver bind based on the kernel's match list.

If attaching the driver is deferred before its probe callback runs,
userspace sees EINVAL and cannot tell it should try again, maybe after
loading other drivers.

Map that deferral to EAGAIN and add missed documentation for the
drivers_probe sysfs. A deferral requested by the probe callback itself
is still not reported.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/ABI/testing/sysfs-bus-drivers-probe | 14 ++++++++++++++
 MAINTAINERS                                       |  1 +
 drivers/base/bus.c                                |  9 +++++++--
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-drivers-probe b/Documentation/ABI/testing/sysfs-bus-drivers-probe
new file mode 100644
index 000000000000..ed8828e55d6b
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-drivers-probe
@@ -0,0 +1,14 @@
+What:		/sys/bus/.../drivers_probe
+Date:		February 2007
+Contact:	driver-core@lists.linux.dev
+Description:
+		(WO) Writing a device name requests driver attachment on this
+		bus, even when drivers_autoprobe is disabled. A successful
+		write does not guarantee that a driver bound. The driver link
+		can appear before probe completes; a bind uevent signals
+		successful binding.
+
+		EAGAIN means attachment was deferred before the driver's probe
+		callback, for example while a supplier or the device itself
+		is not ready. ENODEV means the device was not found. Other
+		attachment errors return EINVAL.
diff --git a/MAINTAINERS b/MAINTAINERS
index 3839407e89f7..0bfbdb6a5f99 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8150,6 +8150,7 @@ M:	Johan Hovold <johan@kernel.org>
 L:	driver-core@lists.linux.dev
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git
+F:	Documentation/ABI/testing/sysfs-bus-drivers-probe
 F:	Documentation/core-api/kobject.rst
 F:	Documentation/driver-api/driver-model/
 F:	drivers/base/
diff --git a/drivers/base/bus.c b/drivers/base/bus.c
index 396097fdb316..ecff32c3704b 100644
--- a/drivers/base/bus.c
+++ b/drivers/base/bus.c
@@ -310,13 +310,18 @@ static ssize_t drivers_probe_store(const struct bus_type *bus,
 				   const char *buf, size_t count)
 {
 	struct device *dev;
-	int err = -EINVAL;
+	int err;
 
 	dev = bus_find_device_by_name(bus, NULL, buf);
 	if (!dev)
 		return -ENODEV;
-	if (bus_rescan_devices_helper(dev, NULL) == 0)
+	err = bus_rescan_devices_helper(dev, NULL);
+	if (!err)
 		err = count;
+	else if (err == -EPROBE_DEFER)
+		err = -EAGAIN;
+	else
+		err = -EINVAL;
 	put_device(dev);
 	return err;
 }

-- 
2.56.1

