Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890517;
	b=be+ErrxS9SEjHiDQ11usMR2lCMLylQhfzgIDblaf+GZd5u71whEInlGBDszTd4FQLUbX
	 rtwPW2HqmYeAn/mtwd2Ap2QfgNPP9s6xS2SpyF7tnflNEx205jqC8SPrkNvnjWZnS1ivV
	 eDD1hwQ6yoc9j1qd3DBv7rjBQ9mxbOSDpd+HXDR3G7QzEQoeJ5DgStSC29/GhADTFs6r8
	 oVnYLb3HjKEj9QFWMge71I6vnDRhRfVIhOrjXI28pVJ+mPkTY9lGklf8kxYuGnQepemnL
	 rtsppVA8h1CfOcRqdscPJJELJaPrsy+f1mJjCmvcHPVSfZTP/9vs0Yt5g4NtuJAFyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6kt9KAdVZLoVlC/HLzAwNpComBtVlU8YctptdLfE7lQ=;
	b=kP3bdFkDZ0fTm0W2IxX90OdNYH493u88x6uexAqjWsNqVcTBIy3MVIl0OJ2H+HwbmHK0
	 LLslW2hhEYEJWeuq0JTc9TQA0EwCfNkZhJHOUIR/V3/+VUwthbz7G5E1IGObEoJmoLcs3
	 z90EGWON+c5s4hU66VrVh3qouaof4mxX+TQZ5PWxKS/pkj1O/EnoYx14lr2UXNdU70sO2
	 vT61VnML7/BV0UfdBSi3KmzrMV9PNWFF5Zqmkv5B5ap+BMNA2Ypnf/N/X9ajsLhgYPk0w
	 PToBfLgHA2+5GmC/WEZ7Um+e8F2rerqB8h4ou/9nYuh4DhOhzDnenaiy8ksje/M94kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JS2hpp/a";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0B8606A31C
	for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 18:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0B8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS2hpp/a
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so82295825e9.2
        for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 10:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890516; x=1796495316; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6kt9KAdVZLoVlC/HLzAwNpComBtVlU8YctptdLfE7lQ=;
        b=JS2hpp/aNyOdZgOZBXSQncPnfwlRqsAO96uWemd/R67s+/zPAi+KApHKhFfpHwpRh8
         fL0+/hxLs26Q1CzAgPm1RKj6xMQvD26W6JcoZXmducYpl598QbMzZQCGZCd9eFbiFbAZ
         JjWVnJk9ZA3rMGu+TScbyf6cW7DcUEpDY1xYBCnduZ7Mo2647OCJzqIpNRzWmyiLCuQd
         ozfo4VyS4zzC46pyNZyzoWbM7pPAk/K1XAvp+bQx0xoCaNfTjfJf3/TxwNz652CMX6wu
         gXAbxKVBVryFQTO8L/NKRqaTLxLfa/veAEHJNi2g8l7TjrxwF3plrLFZZonhvl4JK8Ld
         wexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890516; x=1796495316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6kt9KAdVZLoVlC/HLzAwNpComBtVlU8YctptdLfE7lQ=;
        b=xsIKMKpMsA4fgtujdHTqagLsMD6vLCetMe5XU2jyGGayJNsQ4RSgZPXf3/6Vac/Z8b
         w15AO3Z5hpWtdBOcZSqUs8BF2VD/2Rbtq75U2+NgOoOPS7EHXJMUGzGoWqB+U+0rTF29
         p9+DrPAP6XnactohXBclbjqysheWI2DN43Nx3scILCv8p3tQ7sv1tT12gCWLCwoGGFmc
         hHXh7/i2u6mt6b2XoWSWxH6UHpfdAdSTTfsMKjx3FOJlPrqlVbsBKTexiOuwAVHDYEC+
         VKjuzZIsF25MiNlFojCcuwRm5sbYtz+qfhtG+z/v5vmbNx3jqS1/jjtXd1FZHGt4Hd11
         iM9Q==
X-Forwarded-Encrypted: i=1; AL+hErFqSo8swgVqaSYpIEzbrRp/DwxHmM9boxFMpk+YDaIou4eqvhdd8cx4NZ3O8uj5cWcJJX6oJucXRe6ElA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8B4esmHBJXdI/nLbwPq/2JKSy5dbj/kktzV492TUgwvMcM9GMP
	+y6iSutGDfCVWq55H+1Xd3RRhKVJzj0eoNigi3hI/ZbR2d97Q/wgvJ/7MwEqhVYfHD0+Pg==
X-Gm-Gg: AZFdTZeASJXhkAhtJCPojvnzzcPg46OzwKfo/P1ospuYwAI8fcSis7zrejk8/+QlL5d
	PWxz2I1xuYtLwbcBP9VSB+IBkG6mL09EKLpr8+ZPLmfJeXOC/3ZNpr7BPgnbBxe3+e64FUKRiFj
	qcUyPiSfsh8idJ6ThjgRd9M+BJwAfC2UD4SsJPMQDC118yc+1uxivLB8YGr2xr/Cb6OW8/bBSdc
	iAIki6GKp7uuptHnI/cUfImmvFZ9i7Y7o1YKSLA2dpUo6hAnQbVX5S6wa8ijuGOaMXIgWhJnUHl
	XEZp92dOGpYE/8EpJnowg9uYYG1UPXd5TxKHpfeixQtZUflyZ8q7JPX7w3Ni+tGj+ss2p4oXF+Y
	hXZqQEwel0REieUSkz0xFMEGBSPwbg7IeeNBbvTCx6qZo65IgWwYJOdRMv0IVgQ49jYcihHmeux
	AVt2g+OBX5jvvTK3adyRPkI50rTTyUjMg2q9P+pKbdOO1UPRWCemmG3pCYPWH4rcGmIR/IEuzMO
	PQ95J9XVBKBM0dTwzilsvKTfSiAD+Kg1YbS7C5q1ixt+S9KlwpI9lW2VykO2W9RV6NHwDOnQ1mI
	TQ5eeulhRstg5SWjFt1qQKaozz+X2KPUKg==
X-Received: by 2002:a05:600c:a51:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bb88828173mr568625205e9.33.1795890515644;
        Sat, 28 Nov 2026 10:28:35 -0800 (PST)
Received: from thinkpad.lan ([2a06:c701:4778:ae00:9af6:835e:8c3a:6716])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm827034005e9.3.2026.11.28.10.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:28:35 -0800 (PST)
From: Avi Weiss <thnkslprpt@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	saravanak@kernel.org,
	driver-core@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>
Subject: [PATCH] driver core: Complete fw_devlink processing for zero probe timeout
Date: Sat, 28 Nov 2026 20:28:21 +0200
Message-ID: <20261128182821.37129-1-thnkslprpt@gmail.com>
X-Mailer: git-send-email 2.53.0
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

With CONFIG_MODULES=y and deferred_probe_timeout=0, the timeout
expires at the end of initcalls. However, deferred_probe_initcall()
only runs fw_devlink_drivers_done() and fw_devlink_probing_done() when
modules are disabled, while the timeout worker is scheduled only for
positive timeouts. Neither timeout-completion path runs in this case.

This can leave inferred links unnecessarily restrictive and supplier
sync_state() callbacks pending when consumers remain unbound. Call
both completion functions when the timeout is zero, retaining their
ordering around the final deferred-probe retry.

Fixes: d46f3e3ed527 ("driver core: Improve fw_devlink & deferred_probe_timeout interaction")
Fixes: ffbe08a8e86d ("driver core: Add fw_devlink.sync_state command line param")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
---
 drivers/base/dd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 52123251965d..9738337b9fcd 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -349,7 +349,7 @@ static int deferred_probe_initcall(void)
 	flush_work(&deferred_probe_work);
 	initcalls_done = true;
 
-	if (!IS_ENABLED(CONFIG_MODULES))
+	if (!IS_ENABLED(CONFIG_MODULES) || !driver_deferred_probe_timeout)
 		fw_devlink_drivers_done();
 
 	/*
@@ -364,7 +364,7 @@ static int deferred_probe_initcall(void)
 			driver_deferred_probe_timeout * HZ);
 	}
 
-	if (!IS_ENABLED(CONFIG_MODULES))
+	if (!IS_ENABLED(CONFIG_MODULES) || !driver_deferred_probe_timeout)
 		fw_devlink_probing_done();
 
 	return 0;

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

