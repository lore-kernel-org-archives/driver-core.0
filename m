Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983146;
	b=rfQ2eP3GIF4fw+CIEPm2mEfAbVA63OxlP0DuJIcJI0UThaH2Q0VLEk6OZsXlJQ35ymT7
	 NG7DeJF5/rq27SscKFUVuptsr3FYVbePb6fxP/KAA5EQCn4EagvGKOf+Hc3GsxmcNfaVX
	 F8/rbB/77AAgNiNEPs+GCkyJ1vASzv/VGf5WvyWtw9hOUPPquYomhVv4IqHTDZdtzHniw
	 hfZu069ibCZmCwt4HKN/3a52YLDIsJ7jizPnj+3Oo2aWUhVxirRm8rxl8NUN+AUhEfsuR
	 T14TvOTa0XQ4LuYi1MRsLjaEm6ECiFzLnKOcXzr/pH/CgKJNu3uvn5ua1iImjq2BifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bXOI2e5Sq0wrptGPn3c6qAuouEOUOhc3YuH/3kYWkEE=;
	b=sZUKvAr9bnDQE080neu2RzPqX2elD9k20/PkUUinUvfRMsZrCT/LJz66Lpfwjfkys0tb
	 aCXt1kOeCPvkOJZKy8JpDnkYoMT/0WzMVOQxcva44g3S0DbeF2MX6cKKu1JWvOfWOCMlh
	 V+MrI9zuhg6cy7Gzzon7dareJkRaI3JYhp3Kjr+PoGM9UNui79a8SaHjoiPSa4zz3lvgg
	 +yCaUSxvA6hAYnNbct31iBZETQk5K03sUxsNJWM82II6leqwf5btyyGcpKwbnp1zQxhHT
	 /NeJWSN8tnVy1FRyygSW85fWCkFdo/teBBKDc3LjRD8JqupTehoZCCzSo5olUg58Pjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CEmQlfaK;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A394606A33A
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 23:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A394606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CEmQlfaK
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49dd26d6f07so1141806fac.0
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 15:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797983145; x=1798587945; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bXOI2e5Sq0wrptGPn3c6qAuouEOUOhc3YuH/3kYWkEE=;
        b=CEmQlfaKo6zdXtxHtM3JDGXcbHrYobFq6WQKXMh2c5pPP91r3RhHUAI1EweIWkop2J
         Yza8kZdrKbmhCLWVswTBuv8RfKb77C6Dw5m3ZE1Felpyk/u143OZznGCfj42/RMwO7tq
         Q3nCYPZK2K7BYPiXZHW8zuoIbws/CRLy19a8cV+/ksJfyyd6TjL78wXyquEckGuw15R9
         4imgqorx3qDtWvETDv7qFbqP93FR3w1jk1PKsgSFMyp46uumhWo6oD/3Y+0YZtRmrM4e
         9TbYau/8zxSHp7UZfDoq+H+TwiHJhG0qjAyzYUdliypBY8P4a3YJ82dTgkE6k01zdx/1
         7kzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983145; x=1798587945;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bXOI2e5Sq0wrptGPn3c6qAuouEOUOhc3YuH/3kYWkEE=;
        b=hq/CsK5fRSFuSbzZcX+y+dzPLebq6FWaBn95fMuT2x4VKOAfVW9W5NrUmkYZr/B9+f
         hSvtenLEPerCZkbFDT1UNdQmNAstrPd/NoY57uWq0uHzgDP6diDDdZWKMIpR4VdMQG0S
         hC1npb0oTIyF4PLwfYEGPTwp3c+xsC6vXPYS3SN7xyklp87XVnOuFEfOYvashzPkC8PK
         Qa51fy8AmbH+JrBGUqIpWSi6xgMRGSd3nArBDYZIwuyuvCQQrymsWoewjaxYY3lMsZMY
         qxzJAwPcZ0Kxwdiq2v5SBT2wjQgm3sn9fnUhpD8nCHrcqLoFcGDYKrLLemp1Mw/1YxZF
         i98A==
X-Forwarded-Encrypted: i=1; AL+hErGNuLMY2N/lWQ+Vt8tB/4Cjhvz4943AWToHG+TqDX+OpCtWvzBmfeqK26ehazEV2JXTMv2PupKNHyt+QQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ+149AgShjnGGf9ZT8Tm/Z8sv3H1UcxpA6WzOyUShDdVQZpcX
	3iYfxx1z/E3YF5k5vVtoRW6am0xvD7PQz4BSWZLvu9Qmzd4A4uhKwr/5qEBybpJQ0/4O6zQdemp
	6Pu0BcJ+Zs7C+bNCmxs9L1c9ZXfWmIQ==
X-Received: from iocow8-n1.prod.google.com ([2002:a05:6602:c5c8:10b0:9c4:a4a1:b54d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4704:b0:57e:6f22:6430 with SMTP id 5614622812f47-589a04966a1mr3927505b6e.3.1797983145158;
 Tue, 22 Dec 2026 15:45:45 -0800 (PST)
Date: Tue, 22 Dec 2026 23:45:41 +0000
In-Reply-To: <20261222234542.3626363-1-zhenwenliang@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261222234542.3626363-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222234542.3626363-2-zhenwenliang@google.com>
Subject: [PATCH 1/2] debugfs: add stubs for the cancellation API when DEBUG_FS
 is disabled
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org, driver-core@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>
Content-Type: text/plain; charset="UTF-8"

struct debugfs_cancellation, debugfs_enter_cancellation() and
debugfs_leave_cancellation() are only declared with CONFIG_DEBUG_FS=y.
Define the struct unconditionally and add empty inline helpers for
CONFIG_DEBUG_FS=n, so that code which is also built without debugfs,
like the usbmon text interface in the next patch, can use them.

This patch was prepared with AI assistance; I have reviewed it.

Cc: stable@vger.kernel.org # 6.12.x
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 include/linux/debugfs.h | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/include/linux/debugfs.h b/include/linux/debugfs.h
index 5fe583c19129..dde5c4f82edb 100644
--- a/include/linux/debugfs.h
+++ b/include/linux/debugfs.h
@@ -73,6 +73,18 @@ struct debugfs_short_fops {
 	loff_t (*llseek) (struct file *, loff_t, int);
 };
 
+/**
+ * struct debugfs_cancellation - cancellation data
+ * @list: internal, for keeping track
+ * @cancel: callback to call
+ * @cancel_data: extra data for the callback to call
+ */
+context_lock_struct(debugfs_cancellation) {
+	struct list_head list;
+	void (*cancel)(struct dentry *, void *);
+	void *cancel_data;
+};
+
 #if defined(CONFIG_DEBUG_FS)
 
 struct dentry *debugfs_lookup(const char *name, struct dentry *parent);
@@ -234,18 +246,6 @@ ssize_t debugfs_write_file_bool(struct file *file, const char __user *user_buf,
 ssize_t debugfs_read_file_str(struct file *file, char __user *user_buf,
 			      size_t count, loff_t *ppos);
 
-/**
- * struct debugfs_cancellation - cancellation data
- * @list: internal, for keeping track
- * @cancel: callback to call
- * @cancel_data: extra data for the callback to call
- */
-context_lock_struct(debugfs_cancellation) {
-	struct list_head list;
-	void (*cancel)(struct dentry *, void *);
-	void *cancel_data;
-};
-
 void debugfs_enter_cancellation(struct file *file,
 				struct debugfs_cancellation *cancellation) __acquires(cancellation);
 void debugfs_leave_cancellation(struct file *file,
@@ -466,6 +466,16 @@ static inline ssize_t debugfs_read_file_str(struct file *file,
 	return -ENODEV;
 }
 
+static inline void debugfs_enter_cancellation(struct file *file,
+					      struct debugfs_cancellation *cancellation)
+	__acquires(cancellation) __no_context_analysis
+{ }
+
+static inline void debugfs_leave_cancellation(struct file *file,
+					      struct debugfs_cancellation *cancellation)
+	__releases(cancellation) __no_context_analysis
+{ }
+
 #endif
 
 #define debugfs_create_file_aux_num(name, mode, parent, data, n, fops) \
-- 
2.98.0.rc2.307.g244b56dba8-goog

