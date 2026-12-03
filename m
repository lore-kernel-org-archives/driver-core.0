Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326902;
	b=fIgCw7UlCzpToQNr+plD2Vns7pwGsDA55GITxOIt2qHbtssIRn4WlbC7mYnmuLD8r0eK
	 ZzS5LvtBJ8rc0XhzY00YRkqstLKXIF/s9l3BQZkAWcm4riBcdxHC5HcuApL6CoMoVK+GG
	 A5o+94J4ZH3S7zFhnh4M4lTAHFVESaDU1QcCLz6l/yiPJu0qT5jpykfsIVmDTp1axeDMD
	 gbcnpIsnYs6SdlmpcB3h+q3WIbE4rBQZ3p2BSrlgMonYOHzRp8HbGmBbfM92X2AwWeQDc
	 7MRTqaDEsIqg7rlqzJCkEFvdTpb5HUU/7C4HXQdgVzVkUaM+CcLpPkFjoxbqPaCRNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rEaMv6kzGhOdr3jZNWaAZ4KiKRUUM4xXQ6ywfB6no1g=;
	b=NoAy9QosmMWXaOVadKxkzRD9271zAMqM9vgGr3ZLacTEM+fFZuxs33c7cmVAF37b1GGe
	 ggiY2gin3M5QG6prdbVnpdckQGjYp0/29jwb51HDX1c0obIar+CQoDq1GHoR5zrHmDLRr
	 9RhGLiBoYuepL39T3ksXEvCvl/YouOMyMSsfDctU20jFlTEy64kKMzjuVPD42nwQI5hbr
	 tg1/tTmj1+1h8JIgY7M3bcv77r0PrDnr2MdTGlTV2Pm3/E0MtOzv6FJ3qBLdd5L5mBgIO
	 fP5wSlFX82kZLfaUnFPRxhEzOwU3if41zjC/PoWQzmX51CaR4I2ql+dyn2W2ny4SZ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Itgpftn7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA76160A382C
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 19:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA76160A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Itgpftn7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so145047eec.1
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 11:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326901; x=1796931701; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rEaMv6kzGhOdr3jZNWaAZ4KiKRUUM4xXQ6ywfB6no1g=;
        b=Itgpftn7yafcuFmcRRDO8nOouH69MXc1UtHCbO2OFc25UaPTdkvV24ihGFwKc2ypDV
         F3ZzIKPgQtlIjDS/HMM8R9dBwsqdAeGjyciCAa46iBxFtmhF/Aap9ZaKwI4JJhuHcSWO
         bbIRITPSR9EUaA4Lte2bWzOkaMgF6qNHOf0eE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326901; x=1796931701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEaMv6kzGhOdr3jZNWaAZ4KiKRUUM4xXQ6ywfB6no1g=;
        b=S/kSbUtnK9/FOL8vh3/AnCA8NWlprOkioKoYBuSfAzxFKyRkiBOTHekTdAm5DCUgOv
         qrL+KPDN+4kaBzfcFkgt5+A+pi57Ek+TY3hXpfmEUcksrqY739LuaMIVSD1cBKbueBzU
         bY6u6elYnvPZfXZKJGVgtuYcC8nIXZHetBmSoJOSBpd57qHp2045rdi25FdQ9EL5weZs
         n8/u0hWtgATppf4fNWSgCuE8n3HvzhDCMVlKfv4UtaHxF1+oEbHvF0Ufg5/htxLfiTFf
         0p4Bu844oMb8vfRbQacWhBydrJdKRPDQKrlr+ua/MRlHBG86QyIVyVsxceaqZICG9XTV
         ronA==
X-Forwarded-Encrypted: i=1; AL+hErETaWJbGL80pYnuRsEcgUd4OSQ7/ZbxmckqHfje9hZ9lkPo7BTuNz8e0t7+On4lLsqQayKu4L41Dxae4g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Hp0CGOMb1oeGdIGrC2UcXGTfaR3iS9ZOtLz7B3ISrMKf/myEo
	IULW/f+iMrw/MN8rPEOjrGSt9vyIddAVD12+0Uo9KgZWkfjd5vrVv7cih4+cq5aOzw==
X-Gm-Gg: AZFdTZf/eYTb2NGDTFbLmEsRXF7R318rsoZUIYrylY46VQW2LWG4p82tyazbYcUDUDJ
	fz+TQo7ErS0L1imMAFD34GbZyh9rsSPSICpcqc5pYwTUCeZnuNs+rpJKuXcpM68kHBU3vfcgnlj
	gnrPqrpUTOEZDKOavlmj6WAZWH4QBvtCEOXqhmHjHRL/5nxEOIydhs3zPlaD1zt1MSETjeLfRlx
	r89UfMSlAzRDBwTCa/3LNeq5m9hVBqhuhLa8X4tRq0aeWC5uh3Uc6S0+cxyW61CPS1Ckg1VW6DI
	jjq1ZdPw/MwIgVW/FvafD30tUngnavZiZAdgwt4YFWsDFks/55xsj1yb/sSfSd9edcZoNaeTNus
	VSGQIWV4gX9I7R1pReZWG9JJOFmCiCpggz7erE7rD3CMcO9TggfL/hLjXPmZ5xDDCXvh4n0cJUe
	qA2GNMIfOSwXj/oMgQtkYwCUjG5BA5k0c4uw9q9kLyRHnIUOPYcxO1tuA7SszDqj5o71a8XHU+X
	SjR3ja3guu9vQiJYLlsD78pCMkotfBoI4x+awiJ20PRfgPUTrWPJg6auuTbrCKx11Hhn3mJOVU7
	yym37fA8bmQlWoEjizi7q1ZAtA+FOKnDJZ/wiSAszlOzE28x4IIQnPv/XvTB2rxS32U=
X-Received: by 2002:a05:7301:1e92:b0:387:4b48:637c with SMTP id 5a478bee46e88-3874b486628mr1605301eec.8.1796326900999;
        Thu, 03 Dec 2026 11:41:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38744926333sm8139265eec.27.2026.12.03.11.41.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:40 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 4/5] PM: runtime: Update autosuspend helper recommendations in docs
Date: Thu,  3 Dec 2026 11:41:05 -0800
Message-ID: <20261203114105.4.Ide792abd8f6ea7c2a29ea4d3ed23ad58d50218ad@changeid>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203194116.2654103-1-briannorris@chromium.org>
References: <20261203194116.2654103-1-briannorris@chromium.org>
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

Now that pm_runtime_put(), pm_runtime_put_sync(), and the
PM_RUNTIME_ACQUIRE*() guard macros update power.last_busy and respect
the autosuspend delay automatically, their autosuspend-suffixed variants
are largely obsolete.

Update the Autosuspend section of Documentation/power/runtime_pm.rst to
list the deprecated suffixed put/guard variants alongside their
preferred non-suffixed counterparts, while keeping the remaining
exceptions where pm_runtime_suspend() and pm_schedule_suspend() still
ignore the autosuspend delay. Also switch the Section 9 pseudocode
example and the PCI probe guidance in Documentation/power/pci.rst from
pm_runtime_put_autosuspend() to pm_runtime_put().

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 Documentation/power/pci.rst        |  4 +--
 Documentation/power/runtime_pm.rst | 44 ++++++++++++++++++++----------
 2 files changed, 32 insertions(+), 16 deletions(-)

diff --git a/Documentation/power/pci.rst b/Documentation/power/pci.rst
index 38e614d92a4a..a22b835bd1a8 100644
--- a/Documentation/power/pci.rst
+++ b/Documentation/power/pci.rst
@@ -1069,8 +1069,8 @@ to decrement the device's runtime PM usage counter in its probe callback
 function.  If it doesn't do that, the counter will always be different from
 zero for the device and it will never be runtime-suspended.  The simplest
 way to do that is by calling pm_runtime_put_noidle(), but if the driver
-wants to schedule an autosuspend right away, for example, it may call
-pm_runtime_put_autosuspend() instead for this purpose.  Generally, it
+wants to schedule an (auto)suspend right away, for example, it may call
+pm_runtime_put() instead for this purpose.  Generally, it
 just needs to call a function that decrements the devices usage counter
 from its probe routine to make runtime PM work for the device.
 
diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index d29d45b437b4..88fdb0f80a52 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -628,19 +628,35 @@ registration the length should be controlled by user space, using the
 /sys/devices/.../power/autosuspend_delay_ms attribute.
 
 In order to use autosuspend, subsystems or drivers must call
-pm_runtime_use_autosuspend() (preferably before registering the device), and
-thereafter they should use the various \*_autosuspend() helper functions
-instead of the non-autosuspend counterparts::
-
-	Instead of: pm_runtime_suspend    use: pm_runtime_autosuspend;
-	Instead of: pm_schedule_suspend   use: pm_request_autosuspend;
-	Instead of: pm_runtime_put        use: pm_runtime_put_autosuspend;
-	Instead of: pm_runtime_put_sync   use: pm_runtime_put_sync_autosuspend.
-
-Drivers may also continue to use the non-autosuspend helper functions; they
-will behave normally, which means sometimes taking the autosuspend delay into
-account (see pm_runtime_idle()). The autosuspend variants of the functions also
-call pm_runtime_mark_last_busy().
+pm_runtime_use_autosuspend() (preferably before registering the device).
+
+Historically, the runtime PM documentation has also recommended using
+autosuspend-suffixed versions of many helper functions.  These are largely
+obsolete, as they behave nearly identically to their non-suffixed counterparts.
+Avoid using them in new code:
+
+=======================================  ============================================
+Preferred                                Deprecated
+=======================================  ============================================
+pm_runtime_put()                         pm_runtime_put_autosuspend()
+pm_runtime_put_sync()                    pm_runtime_put_sync_autosuspend()
+PM_RUNTIME_ACQUIRE()                     PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
+PM_RUNTIME_ACQUIRE_IF_ENABLED()          PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND()
+``pm_runtime_active`` guard              ``pm_runtime_active_auto`` guard
+``pm_runtime_active_try`` guard          ``pm_runtime_active_auto_try`` guard
+``pm_runtime_active_try_enabled`` guard  ``pm_runtime_active_auto_try_enabled`` guard
+=======================================  ============================================
+
+There are a few exceptions still, where, for example, pm_runtime_suspend()
+ignores the autosuspend delay, so prefer pm_runtime_autosuspend() when using
+autosuspend:
+
+=======================================  ============================================
+Non-autosuspend                          Autosuspend
+=======================================  ============================================
+pm_runtime_suspend()                     pm_runtime_autosuspend()
+pm_schedule_suspend()                    pm_request_autosuspend()
+=======================================  ============================================
 
 Under some circumstances a driver or subsystem may want to prevent a device
 from autosuspending immediately, even though the usage counter is zero and the
@@ -675,7 +691,7 @@ Here is a schematic pseudo-code example:
 	{
 		lock(&foo->private_lock);
 		if (--foo->num_pending_requests == 0)
-			pm_runtime_put_autosuspend(&foo->dev);
+			pm_runtime_put(&foo->dev);
 		else
 			foo_process_next_request(foo);
 		unlock(&foo->private_lock);
-- 
2.56.1.915.g69d5ec7298-goog

