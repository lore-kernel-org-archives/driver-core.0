Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108196;
	b=DieUFzMWhtyfy5y9gVWuzoRueWqsN2avSVvJp0hnLsBScJWervqaGLyeNmd1ErUwAYJL
	 mu0L8LH6zs84cqjOb8h0gqGHTBJPe0wV1Ui3qJPfQiAbqpzvsmLerrxV0rYb0kayB4MF5
	 GFZDQ2VK1i5okmtC48TKVrNA6pPyIWiRYkaEuQfnm8EJjtuKpDy7zhJMib/1l8i9QaQR/
	 qVOG6wt19BkjBE1Tb+/zm5fq/g9iocLVH74NF6Pu1KpBUQXhqSDARRpS9vdKjnHGmyZ7u
	 HwHah6hrrUCEjdiJvx6IQMZdU3Li5NuXe0v8xxrd0se4jzdPaY/RTdJxNbExFBnJeKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-B4-Tracking:
	 X-Change-Id:X-Developer-Key:X-Developer-Signature:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=XQwLXSqa1C4cyKiRPxIXTsk7h0Hsa0tNeKomzUteHr4=;
	b=pj5oFerWwPa705MYEdbhh8u9tsAYWtx1WwRhCPNTxLBe98W8qLgIDyiXxEfPybm0m83S
	 GrLjmO1QwO5v1lfKbbC+akfG4n1CTRPLRYkZsE5eIiQJFwtUDQrMHoC9Y3Qr/vhncVcsA
	 TodfE7qFQXIhhr/5Hb9Hcc1/F8Cem0QwnlQ9kXJS1SmB3bD3zwoqAGodXEGoKsD3BB6BU
	 o9f2VQ5OXzTrJ+KsBp7UPVUuFNg9ESGX04xyCTHtlK7V1V4uBCGUyYwupL8w3Ssl+qsy/
	 O8F00CeEDRUMSHaHLkLooxOsrOekPgUhPJ1NSd68cpjANvgPHi2+iYWISaSwiGtKfpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--khtsai.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8q3PRC+;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CBD606A31A
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 10:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--khtsai.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8q3PRC+
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f58b5fe292so29109935ad.1
        for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 02:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798108196; x=1798712996; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQwLXSqa1C4cyKiRPxIXTsk7h0Hsa0tNeKomzUteHr4=;
        b=W8q3PRC+GrYQKWB9Z9gD79wfyaXrY0Z75KN5eDMf+3hNDBragQFCyDbykO7iBZWqQS
         ubh7ySVdFbtD6czSYEOVo7v29xUriPsiWaGDT0vvUj/JM8B2b+7OwCzyxSeKZXPBhKTv
         s8tGaxzyj8QVCy5Ttk2OzOYtiW1yaDWRsWpbMH2bMSHwoM8Kxjg57oJc7e/7Hd6qARoo
         nHpBzaVyT9lpn34HflDv8xgAAQUpu7luVweDnOo+FBAjKhzq1hryDFW4kY/JAI0UHxJz
         2oHa13Ahzl4kbfnOmfI7z+bmWnre+zcFtvWLHfIVRTFoifR4P3y2nZlPna1W5Q9w0Vqo
         Q8Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108196; x=1798712996;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XQwLXSqa1C4cyKiRPxIXTsk7h0Hsa0tNeKomzUteHr4=;
        b=0mRvseiiEOlLd/eU16yp0VYbiOs5ycuzNlBwE9WqlWc/Jm+7VNwhowbIp+GFkDIOf4
         9ZEs7nHbrRnsk6Ss6EdElZ4JWJonDf3kdH2o1Oi076Uypd8ggiiJmGG8Z4iWFm78PAYV
         eVun1xkS3Z33UTM/YDplLoZwxqFSw8F4qRlaFRcT1KYupooDin7dXe35QKyNxf7KVt/T
         pTCyqEnkVj5KH3GPcDM9MtnCkciIP2KrMZA3yWXTRzD19JAGOcGWsGZq3QPN9bREsB/D
         2DKeonXs28QTr4QB3tf3xLaPra2LWiuihFtPCQy7jSb384CO6TAsQRrMQ468TiHBU29m
         Xgag==
X-Gm-Message-State: AB4q+uEhPswlR4jfJt1kEl9YRzFjt++lbQ3DrBtaR89miaontgWz3bcO
	q3DtQtCrwo7003VGFJENs0a2nbwUBZRg0Q9jSa2NOLzFvSK63HtCreo0sV8al1nG/USOgk15oTA
	Blr1ArQ==
X-Received: from plog18.prod.google.com ([2002:a17:902:8692:b0:2f5:1b1:9b20])
 (user=khtsai job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41c1:b0:2e6:f3ed:a551
 with SMTP id d9443c01a7336-2f77213cc78mr51611425ad.8.1798108195626; Thu, 24
 Dec 2026 02:29:55 -0800 (PST)
Date: Thu, 24 Dec 2026 18:29:40 +0800
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABP0LGsC/yXMQQqDMBBG4avIrDugaRTSq5QujPmNI2glo6Ug3
 r2pLr/FezspkkDpUeyU8BGV95xR3QrqhnaOYAnZZErTVMZY9pYD/BZ75YSoWHmZuIRrnLf34Op AOV0Sevme2+frsm5+RLf+X3QcP2m8ueR4AAAA
X-Change-Id: 20261224-b4-debugfs-regset-pm-0e969b43d95d
X-Developer-Key: i=khtsai@google.com; a=ed25519; pk=abA4Pw6dY2ZufSbSXW9mtp7xiv1AVPtgRhCFWJSEqLE=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798108193; l=1513;
 i=khtsai@google.com; s=20250916; h=from:subject:message-id;
 bh=T5OCp16qrNxInHoD1vSQ1HE+eZUIPdVcBpzJpcqx8To=; b=0e/oQAhNXLjat0Qptm6vnxe2R2TltWHlEzE5FuA5acSiDEGMqYdpStpQdRRrpKhmnqRsgQCm5
 Ff5/zq/X3T7DSTilTak1HtO1A+EP0xy1CNt5VnvInliGHJpzdJSCexo
X-Mailer: b4 0.15.2
Message-ID: <20261224-b4-debugfs-regset-pm-v1-1-8b6309a87ddc@google.com>
Subject: [PATCH] debugfs: check runtime PM resume error in debugfs_regset32_show()
From: Kuen-Han Tsai <khtsai@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuen-Han Tsai <khtsai@google.com>
Content-Type: text/plain; charset="utf-8"

debugfs_regset32_show() ignores the return value of pm_runtime_get_sync()
and proceeds to readl() even if resuming regset->dev fails, which can
trigger bus errors on suspended hardware.

Use pm_runtime_get_active(regset->dev, RPM_TRANSPARENT) and return on
error before reading registers. Unlike pm_runtime_get_sync(), it leaves
the usage counter unchanged on resume failure, and RPM_TRANSPARENT keeps
callers with runtime PM disabled (disable_depth > 0) working instead of
returning -EACCES.

Signed-off-by: Kuen-Han Tsai <khtsai@google.com>
---
Found by code inspection while fixing a suspended debugfs access in
spi-dw-core.
---
 fs/debugfs/file.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/debugfs/file.c b/fs/debugfs/file.c
index f5d4c918765c..5a4d7a767e8f 100644
--- a/fs/debugfs/file.c
+++ b/fs/debugfs/file.c
@@ -1286,9 +1286,13 @@ EXPORT_SYMBOL_GPL(debugfs_print_regs32);
 static int debugfs_regset32_show(struct seq_file *s, void *data)
 {
 	struct debugfs_regset32 *regset = s->private;
+	int ret;
 
-	if (regset->dev)
-		pm_runtime_get_sync(regset->dev);
+	if (regset->dev) {
+		ret = pm_runtime_get_active(regset->dev, RPM_TRANSPARENT);
+		if (ret < 0)
+			return ret;
+	}
 
 	debugfs_print_regs32(s, regset->regs, regset->nregs, regset->base, "");
 

---
base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
change-id: 20261224-b4-debugfs-regset-pm-0e969b43d95d

Best regards,
--  
Kuen-Han Tsai <khtsai@google.com>

