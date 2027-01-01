Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823552;
	b=1q2qokrRdtW2WyZ03d3fb0XvJlFFUkCFrzl9Rxi+ad05ifa+ap46tvqA0VFC8uN4uX0l
	 qSGEqLOTiMcCScyGXLtP4BxiehOc7Bp4mcpsatcMaUBw4twWEzpjPu1DEHrzhDUbaDzmf
	 VF1MXQ1MckUXBPUH4Hvu1lTAiZK06vyjOkMz6wG0l3SvqpTKXwIKncJrOsKdPmbzr3+Ru
	 k8lQmNlbhEaoeFDxAFb8ZpEFybF9lpNbcRsX9zw3DD/T1f2cusVZqzEuw4p7in1mbZGFP
	 Me/mB/h0hNc3zqg6fBdSOR9zSykn1ME3ZmzRFeg1elYrVQvZjhlMBzKBHKCBST6ZqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=090KbYrxdiTkfgylaSo4rrdPgMXjJvKrHNuC6Ff/RIE=;
	b=3gE2RrGJiNbiySCkLoE79ScmwI1PR+7LmsopBAAn6ZWToTltBAvSfsX0LbK+l2DfgRZ6
	 Zuvqw9C7cU7akGrWWfNw+5gddfJi8SIxGqyzy1nVrWSzAIkOFUK4R+xCzpo9xU8/djg8K
	 QwVXe80f2m+/P8Ho0p/4lwKEs3o8+9XoGLmZVIqrUUqZw81OWRHoxkpSilaoNkNqX7kE0
	 o9w9F4VB5jmDjeJ/gy+jjHjUWETcPdcspsCa+OfyEZzdsbXiJ/ej3p+NShvfhJctUv1ho
	 p5w2tMSSabIadJPFgMnwnSkI0/jCL4e21tV9z8FMmovvBygxjp5LkpguukFooOVVAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTNV3eNw;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5994606A31F
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 17:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5994606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTNV3eNw
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5430724b3a.1
        for <driver-core@lists.linux.dev>; Fri, 01 Jan 2027 09:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823551; x=1799428351; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=090KbYrxdiTkfgylaSo4rrdPgMXjJvKrHNuC6Ff/RIE=;
        b=vTNV3eNwvkaez3yL4L2k5LIx87sl3yOas8T6ZFPktsqYM9QAg6lUXYh43gL2B5Oqw2
         41GkQ4lbaiYK9Kc/NbEQgRL3Url5YiaVcdkYmD374hFRtF+E6IEV11QdNRbGDpKBWnVV
         /rbIXiSBQR+Q+IBKqnQH9a+AHbZ1nIE33DvMqqRGQB+GqYpJ2en5W2Jq0/LAxZvsHRqU
         vBTrdPVraNRkNq2VN025OKll2kuI+uzvHzZ2cLnbuKdvnjrIUJmkJdCfVwG1TpyN102o
         RDmKLk3fRtjD0F5qVNSpYS5ZEhljVOCmYmnI9D50qRC6v4jO/NYsSefVcL4rnw3eQVYf
         edpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823551; x=1799428351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=090KbYrxdiTkfgylaSo4rrdPgMXjJvKrHNuC6Ff/RIE=;
        b=cEX+mfX8+THUAdbBBBf/EtWoQWf2w4PNjbri4zT82D+VFxQ65nFmLe0edUOn6HCRr+
         rVuImuL4RaiH2fb40e765QenKpkzD7LdS1wALDFQLYLzNMfhuxfMaDErKDd1c3ck/UeB
         LwhDEVtIEQSR2SROhI2qJOqjftTPDAgFhfY46g6AImkupoQ41BUuhqtw2+b74wsTpGrI
         aGekZ8nN0j/eKkKhGpflJMTi8WRlSkpBruqgUKtgDIh42I0LOmBmFz6HbmDH/vfg7kFV
         IUhgGs6EfAx1kixYIO8pqQoJmqbwqFnNu89VME653kJfVZhOj2XaQmDEO8Xd4HZFWt6l
         9pQw==
X-Forwarded-Encrypted: i=1; AL+hErHZgCRkBGl1ZreFM9yHtoO6j81ppK6pygKYvTpWeoZATY5MHS/Z2PBPk81r2sq5bUyRvUkqFr/BLypETw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2n1ztBDISZpzIzEQQ7xaMFkMTzjYk3hfK8XhuqL4jK3+TaQje
	ALBb8sCBCgreiK7l3t8K7JC/dBzwwVUrAiFSpIyiiqlgDmkYxQheWmsL
X-Gm-Gg: AZFdTZfJ0GTR13IfTwmOJMZojzxNDvc9u6icx3tSgv6fjg9TmWkZmAYdxR8ygXzhBtD
	CFAH36DpzXjpOxWQhXuGpLFIWrsmE2Tk+uWpA6gq/9NJXJtIM+VEpeNVRSsq3jgFpOSzf8ONqCF
	/U3FgQnwdAvbtz+KNNa0xwdmXvp7TCTo9KG0pu9wiGA5Z1IEugdgG4J1MgYojp1eRlV+zE92FX+
	iQ5fdoGlb04UH09IlXuzwL+L4qXzu34uy99HA+hDoBP4fQ65Jnu66PZ/2cISFz6S+RJL3FE6Gks
	Ut3XkxOHOiVKaP35XZWGSg+0Y4XKxYLsxLZOpP930cmlQBD2d+kNOJ/A4SKAaGrlhu2+JNEZrYh
	hObijGrCPtIboRTsCMuZQfn5GQz+wMMSQJJAoTvo6x3tCOOJFKoLHUtDSTUvdKWmLBaieZP9scm
	MKD1wRQiZOWxPY+0xh7E3OUNiD8ncL8AkM07BArrwyp16AMLdb0aPFXBVIyrS5d3RNdMu8Cbv7w
	uyDV2Cdw5cq3c9lRDwR/fHrQn4nbo45+iZ6xid376J+ncldGaC1lejvNoS4QA6NOBIoD1LORGyP
	0ZgxydoAo2y21mUsiZCLehvK6C0xeb6ialv/j6qHwNLXjbWMMpXu4ZfXLiT81eGc/Kt564Yv2Ga
	eRln07A==
X-Received: by 2002:a05:6a00:a21b:b0:8f2:313b:75f8 with SMTP id d2e1a72fcca58-8f274dc313bmr18768611b3a.16.1798823551089;
        Fri, 01 Jan 2027 09:12:31 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm28705190b3a.12.2027.01.01.09.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:30 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	sst@poczta.fm,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: [PATCH v4 2/2] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Fri,  1 Jan 2027 17:12:07 +0000
Message-ID: <20270101171207.1082417-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101171207.1082417-1-vineet789thakran@gmail.com>
References: <20270101171207.1082417-1-vineet789thakran@gmail.com>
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

Always call __device_attach() instead, and let device_initial_probe()
pass the new DEVICE_ATTACH_BOUND_ONLY flag when drivers_autoprobe is 0.
__device_attach() then skips only the branch that looks for a driver, and
does so under the device lock. A device that already has a driver is
bound with device_bind_driver(), and a device without one still honours
drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/base/dd.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 435b30f117a51..f790b07195554 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1100,6 +1100,7 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 }
 
 #define DEVICE_ATTACH_ASYNC		BIT(0)
+#define DEVICE_ATTACH_BOUND_ONLY	BIT(1)
 
 static int __device_attach(struct device *dev, u32 flags)
 {
@@ -1121,7 +1122,7 @@ static int __device_attach(struct device *dev, u32 flags)
 			device_set_driver(dev, NULL);
 			ret = 0;
 		}
-	} else {
+	} else if (!(flags & DEVICE_ATTACH_BOUND_ONLY)) {
 		struct device_attach_data data = {
 			.dev = dev,
 			.check_async = flags & DEVICE_ATTACH_ASYNC,
@@ -1184,16 +1185,18 @@ EXPORT_SYMBOL_GPL(device_attach);
 void device_initial_probe(struct device *dev)
 {
 	struct subsys_private *sp = bus_to_subsys(dev->bus);
+	u32 flags = DEVICE_ATTACH_ASYNC;
 	int ret;
 
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, DEVICE_ATTACH_ASYNC);
-		if (ret == 2)
-			__device_attach(dev, 0);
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

