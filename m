Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702187;
	b=38yYzUWMw6x01Cas3GkKxU4QJh3DXPBBpnRg9JGpXrH1xh9kVJBeFsucp4/FLNbvSXQC
	 WwejGVue2JCwvRKMQUUQwlCzqcTcE/bT8X6xf0Vdfc9kFXyt68b6PdFNDbslvXoFGZq88
	 Ds99gOOix7Lqb3t/dmHWOhKV8qy2WzUWZlXt7izHMsS9fTpw9teGOnVzL0r7BGED1maFT
	 /41HUGDA4MOGEDH+u6jhVGtIRdxQ+ZrERdFZuDhYp4UxyhPQ9g/rlLI4BWozWc2kxpgw5
	 rVOkOhbt8HLJjbGVgKdHpWkp7uLD+rUdjSdU81YiKkKxQW9raQ1qKgnyi+xEgV52Vhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DHf93peeHVXGVjh+0ZJuQTTCouo/eiJ3fQ/4sibBFPE=;
	b=YZHboNLj5Yl+sF/dvpYL8QLh/uK0/osYcP+yiBhQT42kE5JHhwfgeU78SrTJADn+Z0j6
	 +2q9N8Q7NDUUnGmuNwLspl1UxFewtWlCxukRwLQT2ZPgYADagrdq381L9GLpUn27g8jFL
	 AeWlX+ealImPi/boF+fU381FVRUNgQurJBVEWdDRsxBqLoYA0Nee/a/OTsrMq01IpVJHn
	 Wyd/4VsEtc5PEBm6GsVlIH09U0tzqNbWIMn+G3FzJAKw36MYjPNmzuM+U8KVCjMW59L6c
	 tiFRjihtYEavA/oCe0nUGuH3HamvWNN6U/pAE7IRhcKwN9o3bcJuovYpDp12sUgJwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTzRKTFX;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031DD606A332
	for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 17:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031DD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTzRKTFX
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5216004eec.0
        for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 09:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702186; x=1798306986; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DHf93peeHVXGVjh+0ZJuQTTCouo/eiJ3fQ/4sibBFPE=;
        b=dTzRKTFXw1ttrpKnNEf9OVf4rnZqIKtQ6x2Xkk/YFU0R+HdTTkBIqLncgjtLmPhVn2
         o8p8BQLZ0ZZh7oF9/f/YSB/b2HrB9fYONzbdKp2K6mD73DTreWQ7NM4NSSUoNEWuBU3Z
         KLeJc3HhEMISkFGlDeD64zqswmdQWNF239I0dM1PV0Qe6Xjbwom/o2vxNU3TCXArREXt
         ZFMrKaTo1Q5Rp0xIzmrRrSJp8SKNzND1AUzxIiGyJgalT01DgVzSid2RspRR223jdsHw
         wO+kRY43LwEQKbhLe4MTdnI2TKa4o8rjNEVhTp0SdDTWfY4Bp4McFdHRojCt5FMtljop
         Hgxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702186; x=1798306986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHf93peeHVXGVjh+0ZJuQTTCouo/eiJ3fQ/4sibBFPE=;
        b=g0C0Xv99igZUQUoJLYRpm31/zsX0c1vX3fa82Hj0dzMHrBGzJHYr3nnx7UpOCGbE70
         Fe0YNj4m9IwyRHqB7wo1BV/LqNVN7CrT+Z/6wTPYPGp/KcIdAG+y48kg67swY/Ywyhxh
         2VRBEaNgiEr4NFrBvo5Lv8Nt0EbUPZnSmWurHBRDnN5XFkZ2PDDzymFZyyqrIok8cpDl
         Q88QOCCGzCmCeA3N6LSUk38R8/ZlIC/kNZh5wMMUON5cKouwxv8GCQzp+xP+lqjwej0N
         SmzP1j5sPDKUQjQwRhsSwkHwQjFZVapdE59POn4h0/HXb1Lp5RRyxEKTAtBRPwmGMpfL
         Uilw==
X-Forwarded-Encrypted: i=1; AL+hErGO2vFF+miOeu/YDbZkWLanCzG3lyvEvdFtK6J7cNZVDP+jF+O7R3MD5+OeVGgfbOerC1a5KfHPtzdr6w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXt0XHjVe1oxm9aA92vUWIn6ZVzUphVaB8rd7xG8uUAvueeYQs
	OQ2QPQdVQwvAxAzTcVLis+w1o7kiWxeiVhKqvIUJhE2xP85uklVPTVXt
X-Gm-Gg: AZFdTZffzRUnAmQ5vxTuSky5K5M4Jgegv+p+BEJebGndPkLTOOZzNXR3F4vyA1YY2SV
	soY5z+99ovJz63k7aJSjbWQ0RksX2EbCHn4pf5yvRzAa7Q6zgtocz3abA5LBw7lqPE2bWWYadMk
	ze+AVI8Am6WgSvg3d2Dx/T1j+QBzVGpWOgE/MONB6y7QRv6g00hqZNTGkQqm/auFVtPh2YF7/og
	FehiNLo3XW13xLnYNelIltGbttoPMcAevolrq0NGlZjJyI8CQp18M5oTzcPf6WmUeU3fHAvvWlX
	diUtFOhndaJHPjvgv71XRVTYy243CfVkyZ7eWAZ2NVeGGExIGjjVhYOduFxkFhrUdOodF3U0hGb
	eZabcDkE12KhvIrIozO/1zOD1dDHgfLDHuawal+jKIVD3Udr0TZUTDPieJwCMkdKLeVyXLWk1Rx
	i6MJ3OYo6oKsxEYWdNsSP6GwSFUBpSpOHXMgLkt0AZw4exyx3hfd/jc28dgiWfIEFiyH6QVjUxz
	s8LsKG+FSwJYiiFjBOqe9lo2pePe6zT8TEbTw0SpptqIP0nBH16F7JXRuXiVKG9sIv9ncTERcj9
	CS23yDa5HUo/2OU0Htyozy8FJf+J0UpaGgoZ8qn2VeyfrcCNESJTePJuaHfY+SQ=
X-Received: by 2002:a05:7300:cd9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-38a9cfc4f57mr2602381eec.24.1797702185930;
        Sat, 19 Dec 2026 09:43:05 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm7458332eec.23.2026.12.19.09.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:43:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sat, 19 Dec 2026 17:42:43 +0000
Message-ID: <20261219174243.288845-1-vineet789thakran@gmail.com>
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

A device that already has a driver was chosen explicitly, not matched by
autoprobing, so it must be bound whatever drivers_autoprobe says. Do not
test dev->driver in device_initial_probe() for that: it is read without
the device lock, and a concurrent manual bind through sysfs can set it
and clear it again on a failed probe before __device_attach() takes the
lock, which would autoprobe a device on a bus with drivers_autoprobe 0.

Always call __device_attach() instead, and let it apply drivers_autoprobe
under the device lock, in the branch that looks for a driver. A device
that already has a driver is only bound with device_bind_driver(), and a
device without one still honours drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (sashiko review):
     - v1 tested dev->driver in device_initial_probe() without the device
       lock. A manual bind through sysfs can set dev->driver and clear it
       again on a failed probe before __device_attach() takes the lock, and
       __device_attach() would then autoprobe the device although the bus has
       drivers_autoprobe == 0 (it is also an unlocked read of a WRITE_ONCE()
       field). __device_attach() now gets the drivers_autoprobe value and
       applies it under the device lock, in the branch that scans the drivers.
    
    v1: https://lore.kernel.org/r/20261219171711.234455-1-vineet789thakran@gmail.com
    
    Testing, QEMU arm64, KASAN, lockdep, next-20261211 base:
    
    A. The race the review describes
       There is no way to hit it on stock code, the window is a few
       microseconds. So a TEST-ONLY patch (not part of this series) widens it:
       bus_probe_device() sleeps 2 s for one platform device, and a test
       platform driver has a probe that sleeps 5 s and fails with -ENODEV.
       The test writes 0 to /sys/bus/platform/drivers_autoprobe, waits for the
       device, and does "echo ptest > drivers/ptest/bind". The manual probe
       holds the device lock and has dev->driver set when the delayed
       device_initial_probe() runs, then fails and clears it. The number of
       probe calls is counted, 1 is correct.
       - base (no fix):   1 probe
       - v1:              2 probes in 3 runs out of 3, the second one is an
                          autoprobe with drivers_autoprobe == 0
       - v2:              1 probe in 3 runs out of 3
    
    B. The syzbot case, same test as in v1 (raw-gadget CDC MBIM emulation,
       drivers_autoprobe written while the data interface is claimed but not
       registered), on v2: 3 runs out of 3 without KASAN/lockdep/WARNING,
       1-1:1.1 is linked to cdc_mbim and listed by the driver, the
       disconnect is clean. Control run (autoprobe left at 1) unchanged, and
       with drivers_autoprobe = 0 before the device is connected nothing is
       bound and nothing crashes, as before.
    
    Not covered: KCSAN (not run, the unlocked read is gone by construction),
    other buses, real USB hardware.

 drivers/base/dd.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..268d947890fe1 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1099,7 +1099,7 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 	put_device(dev);
 }
 
-static int __device_attach(struct device *dev, bool allow_async)
+static int __device_attach(struct device *dev, bool allow_async, bool autoprobe)
 {
 	int ret = 0;
 	bool async = false;
@@ -1119,7 +1119,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 			device_set_driver(dev, NULL);
 			ret = 0;
 		}
-	} else {
+	} else if (autoprobe) {
 		struct device_attach_data data = {
 			.dev = dev,
 			.check_async = allow_async,
@@ -1175,23 +1175,23 @@ static int __device_attach(struct device *dev, bool allow_async)
  */
 int device_attach(struct device *dev)
 {
-	return __device_attach(dev, false);
+	return __device_attach(dev, false, true);
 }
 EXPORT_SYMBOL_GPL(device_attach);
 
 void device_initial_probe(struct device *dev)
 {
 	struct subsys_private *sp = bus_to_subsys(dev->bus);
+	bool autoprobe;
 	int ret;
 
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, true);
-		if (ret == 2)
-			__device_attach(dev, false);
-	}
+	autoprobe = sp->drivers_autoprobe;
+	ret = __device_attach(dev, true, autoprobe);
+	if (ret == 2)
+		__device_attach(dev, false, autoprobe);
 
 	subsys_put(sp);
 }
-- 
2.43.0

