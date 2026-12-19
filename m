Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700655;
	b=JwE/L93JX923Vwvg6xgRQyhh8d3VjexmTxW0oUFmZp6ShZEbxsqbBTNe2fVPoZhOdV1U
	 whVLpiUuN/rSvWRdUKfaXVs+sGnl91GG9KkwSLzbIwwvLxsXOczL8mif7Ua9Yens+J4Xu
	 0sA5jYg0SELu4GJbvsZQ0zat0Qng7dS4Suy4L22ObCCB2+Jm1Xf8EGKX+d/1BQ8Xxe7IM
	 hbNH1wQb0cQ7us7Eoug4HqXhHbexsptS2ukgU23Nzc4bpjB8hlPgzfmxHdMjHh5LMyH4E
	 0Vt99WT92SFLhVXTEOQCQzWZhXxWC/x5/bKVAU8/UvrWhemg10LTbqjAv43H/LjAa0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
	b=TorQZZFCbY3sccwf1PO3v6rJQDibeA5EsANkKHletZPe6SHNAmyK9DvKDoD8tt/2XXCP
	 HHfCPfB6rmKCzWQChaN3tqP94mw/DIBunLTEHe+AjxGcaSe40/5Io7Z3kiRQWA9eCSfqC
	 y9HM3OWHonndA436qorHSOIQHUbIeRhZwv6QpaSGpp5tXzVeiXSAU+a1EabLOtcvc5X+g
	 piIDdhrhO2tjcoc36KU80e4gmq5jPczz5sNeUQe4VKyUDAPLbZ5PrFA3iRdGUiDimd/wq
	 Jk9s3tvEwLctUYAqXWKN7+ET3Jm42HQJ/Bl3WFw77hflV22ZwTWiq8IZg0HgYCRKwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRIO8DSM;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5567E606A333
	for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 17:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5567E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRIO8DSM
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so4556585c88.0
        for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 09:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700654; x=1798305454; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
        b=eRIO8DSMz6H5WdexFl2xZKW3Hu/tSExjueQeewGkQHX/mq+WUkvtwrXUI6oH3Urgaf
         Q9h8mTAvQVtBq8jJMeYCroXWVu8oYVRsLwwqMizKi2rcyMpAlrMw2CK+IdpiACLZhUFs
         36rknJATVW4KApLkH6LudpCYvIiuiYFURirhqqTy64vtfe4fGjhpphfcTRCh+82a0dCf
         r8Eiyri/fGC4q1e1+kVnFGdZ6+6obpU1hoR81l7FGDssDNvp8f9j0W8jzVw52lPMz2hp
         IIu4A9CGp+jYMTNOWeAc22euKod9XIku1zgrSffcp860FpnIdEjtlYU3jspVeUIiyBTP
         EVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700654; x=1798305454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
        b=x7SeLD8nnWFUINWmphET3vahsZmOq13AaYfVlHBIQ3YGg502SbSLHZUDPJQo+aeUo4
         92XzBHVjJuTQ/c3ztsrFf4Qyr/MRw3kvAlWk/7cabBMzn3Z0h1JUdc2EGF2cltH/JShq
         lkWSd/Wk5RnjLkvaUXLLzRCwScu8HN8NchskxBZipNMv/DG0ZW0/kf/BseGeJ0IlxZYZ
         FISDrRMlWbYEjuA7WPWJC6/7ocWwYwzE5ER0roZ3PbmL6RdYIyDfUuvJszLI+l2Fa1Wn
         QuyZJOhUUZvdIWS1RehSrf028j3ZQiX8co/DSkT5jpNNdduabIed0+L5wj+USyUuCqKj
         dxgQ==
X-Forwarded-Encrypted: i=1; AL+hErGRAyd6bA2cW1mkA8mLWvydakURauotTP0rLlucc6geyHSLOOh3ptqLl/vn+bj5rN8mhHjbzG6sGC0gdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVCerAHAU60FGyEhQmt/Arc1SO4l77m7Fh7AResmG4JxhfI0W+
	/CpiLHXBOPrxJCaS3ilNs9Uc+x8yY+/PZhDG6ioCtI+eldXiq4GbaIB7
X-Gm-Gg: AZFdTZf3n1xM8Ha1D6NDMG8uZssZ8G2p9MDOPo1WCRRjqTbyi42oOgR3FmMpQrmzOnO
	Xd0Mx2kKUyOJvXkL98X3DhNxSw/rQWlCGwlhkhMeWdAY9UDG/seEkb1x14sANEZlBNouj1Are7+
	6YZTmEfOV6sW+GHPvaBFN8HV91lT3jBFQQwXRHyBYxADVzu43d9Sx8tSfwJvVtbK/CQCt86/3rZ
	VDlsuMr+MFdXmDmIbZdIcNA2sljWioMvNsPPg9YbUZ2AoXdzAmbybRt21ARILuo62xSxNz6a53u
	+egeoUrX+OWtHtiP7n3a4em/shRsBOkUYXa36GjYwfFZi68/BY22llbGgQ6hRktQy44VwpOeRIR
	YOfbJutAp65V4j6dlkL2XfpoVQVb9KJ+/XCWpY5igTBXY9RJUEYJIQxfW2obGQHESwE2QPHfdbe
	54f/QIzwNeMF0P0D4EJOJnSoaCSsfUr7BIu3nZi8xgPmpknfh9jwZBnLu9f8vQjPDFgegdyoUHd
	KF/zZ1qEKNWI4MPhum8iCOhoY1JjcluYPwf584fQKBekll2x1MaC7P92V/RUX5xiYa8P/Mo6F/T
	mX4xKQzGCGkyd0r+3hRTZOjTTcU3P1z+7jif5o4J74FN6etCOEkndY5CVFIBaA==
X-Received: by 2002:a05:701b:4650:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c1506b7f0bmr2215897c88.21.1797700654218;
        Sat, 19 Dec 2026 09:17:34 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm7471928c88.12.2026.12.19.09.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:17:33 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sat, 19 Dec 2026 17:17:11 +0000
Message-ID: <20261219171711.234455-1-vineet789thakran@gmail.com>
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
never called for the claimed interface, which is left half bound: it has
dev->driver set, but it is not on the klist of the driver, and it has
none of the sysfs links of a bound device.

When the device is disconnected, cdc_ncm_unbind() releases the data
interface with usb_driver_release_interface(), which calls
device_release_driver(). That calls klist_remove() for a knode_driver
that was never added, and klist_put() dereferences the NULL n_klist.

Writing drivers_autoprobe needs root, and the window is only the time
between the probe of the control interface and the device_add() of the
data interface, but syzbot found it with a reproducer.

A device that already has a driver was not matched by autoprobing, its
driver was chosen explicitly. Run __device_attach() for it whatever
drivers_autoprobe says. With dev->driver set, __device_attach() only
calls device_bind_driver() and does not probe any other driver, so
devices without a driver still honour drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Reproduced and tested in QEMU (arm64, KASAN, lockdep), next-20261211
    base, dummy_hcd + raw-gadget. The device is a raw-gadget emulation of the
    CDC MBIM device from the syzbot reproducer (same descriptors, bound by
    cdc_mbim, which uses cdc_ncm_bind_common()/cdc_ncm_unbind()). The emulator
    holds its reply to GET_NTB_PARAMETERS for 4 s, i.e. while the host is inside
    cdc_ncm_bind_common() with the data interface claimed but not registered, and
    the test writes 0 to /sys/bus/usb/drivers_autoprobe in that window. The syzbot
    reproducer wins the same race with 4 looping processes; this only makes the
    window deterministic, no kernel code is modified. After the bind, the device
    is disconnected.
    
    1. The bug exists (unpatched kernel):
       - 3 runs out of 3: "KASAN: null-ptr-deref in range [0x58-0x5f]" in
         klist_put(), same call chain as syzbot:
           klist_put <- klist_remove <- device_release_driver_internal <-
           device_release_driver <- usb_driver_release_interface <-
           cdc_ncm_unbind <- cdc_mbim_unbind <- usbnet_disconnect <-
           usb_unbind_interface <- ... <- hub_event
       - state after the bind, before the disconnect:
           1-1:1.0 driver -> cdc_mbim
           1-1:1.1 driver link: NONE   (dev->driver is set, see the oops)
           /sys/bus/usb/drivers/cdc_mbim lists only 1-1:1.0
       - control run, same test but drivers_autoprobe left at 1: no oops, 1-1:1.1
         linked to cdc_mbim, the driver lists 1-1:1.0 and 1-1:1.1.
    
    2. Root cause (confirmed by the state above and the code):
       usb_driver_claim_interface() sets dev->driver of the not yet registered
       data interface and defers the bind to device_add(); device_add() ->
       bus_probe_device() -> device_initial_probe() skips __device_attach() when
       drivers_autoprobe is 0, so device_bind_driver() (klist_add_tail() and the
       sysfs links) never runs, and the unbind later removes a node that was never
       added. The conditional skip was added by b8c5cec23d5c in bus_attach_device().
    
    3. The bug is fixed (patched kernel):
       - 3 runs out of 3: no oops, no KASAN/lockdep/WARNING; 1-1:1.1 is linked to
         cdc_mbim and listed by the driver, even though drivers_autoprobe is 0 when
         its device_add() runs; the disconnect unbinds cleanly.
       - control run (autoprobe left at 1): unchanged and clean.
       - with drivers_autoprobe set to 0 before the device is connected nothing is
         bound and nothing crashes, as before. In that case the generic USB driver
         does not even select a configuration, so this does not exercise the
         interface path, it only shows the plain autoprobe=0 behaviour is the same.
    
    Not covered: other buses (only usb_driver_claim_interface() is known to set
    dev->driver before device_add()), real USB hardware (everything ran on the
    emulated dummy_hcd controller with a software-emulated device).

 drivers/base/dd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..561e34effd626 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1187,7 +1187,7 @@ void device_initial_probe(struct device *dev)
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
+	if (sp->drivers_autoprobe || dev->driver) {
 		ret = __device_attach(dev, true);
 		if (ret == 2)
 			__device_attach(dev, false);
-- 
2.43.0

