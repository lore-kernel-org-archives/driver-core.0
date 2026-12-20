Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755465;
	b=Yn3qcVkgGGXH+JokWbTqf+eLKFRrxZFL7XqnlsyQW6rHgjijzFhKbgsGjuBxNrGAcsjk
	 dljyQJC7Rm+ORLVd/rIoor+OBkz7Vc0NA/fG47mH/aQd0yl6bCl9yiRNQmUVYFSUy4mua
	 sdgpRys5QmFEcGkMCH7MCSBvpeNiftbpI0O9ZSx38iMNPtMimm5uhFXgfUkWCS0UoNrfG
	 LuQrKbqtkGiVaXP0kl20awUw16y+Dzc4jAeT24qRkUv3NfqshrkQUSDbheY5Ly4x6Kkdf
	 5UQGzkxXIPVMnyYsjE3CkHSE0y+pzlCk/OUEVn6zYvR2qXsL5Ilux8JTLd28cL7gVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+19WgB6BlKUCmRkcNnwVnBEdBXoFUsUYTWryvc3Ijfk=;
	b=IAChI+Xbz6Wyd0DiNnEbL1PbO/lK0OtYm1IZt4+VW2VINTO5kyEniN83FEDaQGEb6C8n
	 f16eYC+xVxSVTFbj6auY7dKQ/qU4joErxwg+AZ5CGBccufil+NAWcWdgcHgSlQcZOHjTW
	 Qm/qHGqDwM2FUYlk2UWMqS7Aj1vgpqeSvQ93rhv/7VtpoxtU4JT1gDoeUwtoPj/F3kaWo
	 x0uhURNnmySOupsln7N1CXXwch2BIHJMJwyAKGqboPP5G2gl65unS+xKrGr0tbj2ne/xU
	 9udPaWFfFFGa/gu5slvzZ+H70TFkrUo1wfZvcCK133GnceyjmGps5mb5FHUGLuGrArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4rOuHEM;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30139606A333
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 08:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30139606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4rOuHEM
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1164903eec.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 00:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797755464; x=1798360264; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+19WgB6BlKUCmRkcNnwVnBEdBXoFUsUYTWryvc3Ijfk=;
        b=N4rOuHEMXAoExl8Djo+qRJgYGx82YwjrNWqqARWMRkSP6BkZi9nCsIMZxXIy6hbn3i
         9Du+PBhO0QYV5odqfVSQBcq0V/0SIqzzO+RUVK32ctalEDRsgxA3V3YYkrHhmfNVJ0Xy
         oAM7SieoOPt4M0Aj3UkJirg9Ge52D8iJViOvatRYO7wRmMT+7x3UrL6v+3PXpqTh1VoI
         sZfbFu8782BwbGVuxHF91BJNwgnlnhH+xYow/Z+KB6Q/P3Xs+s/t53AmL5q6m/8mI/7U
         i9Rp5eUtauRR5RZV4xdpXsSbGiyOMqpT+vZEbXqA1Nh6EqlrTfaoYo+oAgyxy79EqLJ0
         r+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755464; x=1798360264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+19WgB6BlKUCmRkcNnwVnBEdBXoFUsUYTWryvc3Ijfk=;
        b=kvvjYQFcc9/aV3dCs73B9d6NjqxcPU8pGXqeacEQ4rIkTp5ptIb88i5zXAAnGGEuxK
         wLkIo+e7D1w+WFU2kys+lmP/oflPzHqtnxz4CIeKb/2cXwVenHlevBhuCw6xkI2jEe8/
         4bs+HkdcXCkOSz2PlDn8EbscweK51og1UOmZXQwcrvbTGMukOm+KeYMQQRYHJBj0zhr3
         pxwYIZOhkgn3aeLq/3RI6P1qjhGe2g1K8IzG5DbW7rhQeiNyXKAnOml/4TfU8JvjOp2+
         ULqawfIW2IktzuLYz/Ru3c1O4iwwtf1vGs2RlaPlRkE8TH/+UjSNbz3BYHq9Bncgptap
         WY8A==
X-Forwarded-Encrypted: i=1; AL+hErFkRzjPWq5ahle+e5ZDUaWek4JcO6yXl09HSKEpgMF9bN8nzrKFLAARyJjKC1rsM9HEeKdYy1jZ6Jim6A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyskRZe2Q5NJMmlGW0lD5boxvRXsNeMu4/AdOPYnrpiJmUlKSc
	d2R+eDmlZskVBi2BAF7LIKuNloJkRUTodsOQz96mvuiEj6oh0KkAxY/2
X-Gm-Gg: AZFdTZdeVtly6eTZvAO6OsuCSkhhgwb6p5PK+T0UQ8pZPqnml90QeDGvCkDqeEp/Yc/
	de4JD/Z9NTDLqIrq14cMNi1EbGBkvsf9ieXmjRpbBNk8oGm6O8pAb2s7iFdTLkgekFCobK39wGz
	ZuoYdNHMNLDzFEerLikKmpSc7AJspFv3cjnagN89zg1KXPp7SXu4R3hf3j3VSQYvGwJWT01qHHS
	9djnZwklVbf8BIpristWZ/jxJInV8RDEQeyLKuQDn8tdUQwfbS2g72Vim9mCGQWCvorT+JFkzGd
	vrmCUOTQmtmvXdIxSuQRLIt68mthWGWgNf1aR5t+cj++XLIahuAMJi9bNr0Dvzm3dlnFCsokJbp
	55pUxKSlt/Kvp12Ii2BhXpwZLCNKEE/EC9DDs0zYBat/2zqUvquQgt7bdhU39g0tC5XPmeVgFZH
	zOI4sD8HGlO+P5kdEuZKZNxZbg+UlDhlms8LoNR/NHMz9ifDBZd3P6GJf49QiMcvqwM5d7oEXA8
	DjlnxVgw4btniA74MCcitb2XI5zejN5OQtYeLe3oNANwCOMchQWueBSzzY8g+OeKCOLjH6GGE/B
	kW4x5x6lf5XPQukpXm0Sa+7619mrkHGXrdYs9YuS6vr75i82Jjy5QbwyHflKchQm
X-Received: by 2002:a05:7300:546:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38a9a111bb2mr5605957eec.17.1797755464034;
        Sun, 20 Dec 2026 00:31:04 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm14116111eec.7.2026.12.20.00.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:31:03 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v3] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sun, 20 Dec 2026 08:30:29 +0000
Message-ID: <20261220083029.57763-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

usb_driver_claim_interface() can be called on an interface that has not
been registered yet. cdc_ncm does this for the data interface from the
probe of the control interface. In that case it only sets dev->driver
and leaves the bind to the later device_add() of that interface.

device_add() ends in device_initial_probe(), which does nothing at all
when drivers_autoprobe of the bus is 0. device_bind_driver() is then
never called for the claimed interface: it has dev->driver set, but it
is not on the klist of the driver and has no sysfs links. When the
device is disconnected, cdc_ncm_unbind() releases the interface with
usb_driver_release_interface(), klist_remove() is called for a
knode_driver that was never added, and klist_put() dereferences the
NULL n_klist.

Only root can write drivers_autoprobe, so this needs a privileged user
who changes it while such a device is being probed. It is a crash, not
a way to gain privileges, and syzbot reaches it with an emulated device.

A device that already has a driver was chosen explicitly, not matched by
autoprobing, so it must be bound whatever drivers_autoprobe says. Do not
test dev->driver in device_initial_probe() for that: it is read without
the device lock, and a concurrent manual bind through sysfs can set it
and clear it again on a failed probe before __device_attach() takes the
lock, which would autoprobe a device on a bus with drivers_autoprobe 0.

Always call __device_attach() instead. Give it a flags argument in place
of the allow_async boolean, and let device_initial_probe() pass
DEVICE_ATTACH_BOUND_ONLY when drivers_autoprobe is 0. __device_attach()
then skips only the branch that looks for a driver, and does so under the
device lock. A device that already has a driver is bound with
device_bind_driver(), and a device without one still honours
drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v3 (Greg KH):
     - No more boolean parameters. __device_attach() now takes a flags
       argument, DEVICE_ATTACH_ASYNC replaces allow_async and
       DEVICE_ATTACH_BOUND_ONLY replaces the new autoprobe bool. Callers read
       as device_attach() -> __device_attach(dev, 0), and device_initial_probe()
       sets DEVICE_ATTACH_BOUND_ONLY when drivers_autoprobe is 0. The logic is
       the same as v2: the check is still made under the device lock, in the
       branch that looks for a driver.
     - Dropped Cc: stable. The commit message now says that only root can
       change drivers_autoprobe, so this is a crash in a privileged corner
       case and not a security issue. The Fixes tag is kept.
    
    Changes in v2 (sashiko review):
     - v1 tested dev->driver in device_initial_probe() without the device
       lock. A manual bind through sysfs can set dev->driver and clear it
       again on a failed probe before __device_attach() takes the lock, and
       __device_attach() would then autoprobe the device although the bus has
       drivers_autoprobe == 0 (it is also an unlocked read of a WRITE_ONCE()
       field). __device_attach() applies drivers_autoprobe under the device
       lock, in the branch that scans the drivers.
    
    v2: https://lore.kernel.org/r/20261219174243.288845-1-vineet789thakran@gmail.com
    v1: https://lore.kernel.org/r/20261219171711.234455-1-vineet789thakran@gmail.com
    
    Testing, QEMU arm64, KASAN, lockdep, next-20261211 base, v3 applied.
    Everything ran on dummy_hcd with a software emulated device, no real
    hardware, no other bus than USB and platform.
    
    A. The syzbot case (raw-gadget CDC MBIM emulation, drivers_autoprobe
       written to 0 while the data interface is claimed but not registered):
       - v3, 3 runs out of 3: no KASAN, no lockdep, no WARNING, no oops.
         1-1:1.1 has a driver link to cdc_mbim and is listed by the driver,
         "cdc_mbim bound devices: 1-1:1.0 1-1:1.1", and the disconnect is
         clean.
       - base (no fix), same test, 3 runs out of 3: KASAN null-ptr-deref in
         cdc_ncm_unbind() on disconnect, 1-1:1.1 has no driver link.
       - control, drivers_autoprobe left at 1, on v3: bound and clean, same as
         before the patch.
       - drivers_autoprobe = 0 before the device is connected, on v3: no
         interface is bound (driver link NONE) and nothing crashes, same as
         before the patch.
    
    B. The race that the sashiko review of v1 describes. There is no way to hit
       it on stock code, the window is a few microseconds. So a TEST-ONLY
       patch (not part of this series) widens it: bus_probe_device() sleeps
       2 s for one platform device, and a test platform driver has a probe
       that sleeps 5 s and fails with -ENODEV. The test writes 0 to
       /sys/bus/platform/drivers_autoprobe, waits for the device, and does
       "echo ptest > drivers/ptest/bind". The manual probe holds the device
       lock and has dev->driver set when the delayed device_initial_probe()
       runs, then fails and clears it. The number of probe calls is counted,
       1 is correct.
       - base (no fix):   1 probe
       - v1:              2 probes, 3 runs out of 3, the second one is an
                          autoprobe with drivers_autoprobe == 0
       - v3:              1 probe, 3 runs out of 3
    
    The v3 runs use the same scripts and the same test-only patch as the
    base, v1 and v2 runs, only the kernel under test changed. The base and v1
    numbers above are from the earlier runs of these scripts.
    
    Not covered: KCSAN, other buses, real USB hardware.

 drivers/base/dd.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..94f8636b2512c 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1099,7 +1099,10 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 	put_device(dev);
 }
 
-static int __device_attach(struct device *dev, bool allow_async)
+#define DEVICE_ATTACH_ASYNC		BIT(0)
+#define DEVICE_ATTACH_BOUND_ONLY	BIT(1)
+
+static int __device_attach(struct device *dev, unsigned int flags)
 {
 	int ret = 0;
 	bool async = false;
@@ -1119,10 +1122,10 @@ static int __device_attach(struct device *dev, bool allow_async)
 			device_set_driver(dev, NULL);
 			ret = 0;
 		}
-	} else {
+	} else if (!(flags & DEVICE_ATTACH_BOUND_ONLY)) {
 		struct device_attach_data data = {
 			.dev = dev,
-			.check_async = allow_async,
+			.check_async = flags & DEVICE_ATTACH_ASYNC,
 			.want_async = false,
 		};
 
@@ -1131,7 +1134,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 
 		ret = bus_for_each_drv(dev->bus, NULL, &data,
 					__device_attach_driver);
-		if (!ret && allow_async && data.have_async) {
+		if (!ret && (flags & DEVICE_ATTACH_ASYNC) && data.have_async) {
 			/*
 			 * If we could not find appropriate driver
 			 * synchronously and we are allowed to do
@@ -1175,23 +1178,25 @@ static int __device_attach(struct device *dev, bool allow_async)
  */
 int device_attach(struct device *dev)
 {
-	return __device_attach(dev, false);
+	return __device_attach(dev, 0);
 }
 EXPORT_SYMBOL_GPL(device_attach);
 
 void device_initial_probe(struct device *dev)
 {
 	struct subsys_private *sp = bus_to_subsys(dev->bus);
+	unsigned int flags = DEVICE_ATTACH_ASYNC;
 	int ret;
 
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, true);
-		if (ret == 2)
-			__device_attach(dev, false);
-	}
+	if (!sp->drivers_autoprobe)
+		flags |= DEVICE_ATTACH_BOUND_ONLY;
+
+	ret = __device_attach(dev, flags);
+	if (ret == 2)
+		__device_attach(dev, flags & ~DEVICE_ATTACH_ASYNC);
 
 	subsys_put(sp);
 }
-- 
2.43.0

