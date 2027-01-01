Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780739;
	b=U0gBcrmoYEttm40J87E+PHJkfWjNTY2xVGVSAfbY/Spjiyg+a3JCMioUdU6R2A/jCmXl
	 0mfZrQXObhM+8OTV7uy1vHh4zvH6er3lPnf9z92L6cG0/gWBXmG+eelsctAuAx8pSjjJF
	 502HxzpYLtj6X/DSUygptTB3pBJnLqK1OViN2ehJsvJ93KUm6z7DOuzUx1dT8GZQliSVj
	 NelR83p6VRsSW6XaCif6tlhDz/62kjkh8yegY23dK1o8ipyoA8y2Zyop6RPB7rz72lCcl
	 zFQ3dczEL4AGVK7kayojfjk+1LTFzXEhNCcG8WWwJX4o+UkW+OWsCwP0UG/tFZUun/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZMnXMU2yOGvEX1QLTQ4PukrXbyis5bAArq34JT0dmvM=;
	b=B2UWFjoQsfdvWW9hsI+puibVzmUSTkzlrStbWJFDAi1iJDc0mMwxa5JhvE99ooIIdsM0
	 P/XrqmBMvPm8gZb1zE3/s1gWk9a9syf+dRfqcZ0UDfdMmrSm/ZhikEr9LObfb+q9Y0m1g
	 wxy1lsrzRZJGMNBF6mBXPcAYCLGcCK+QMqEpX3gxwfloy8y7xn21swB9paWP+cafI3xao
	 Oya6LEvPcvH09tjHmz1+acvt7ZrEY7zq38klp4EU7T+q5zFxehWFmKj2enmW9kAbCdXRg
	 l1VGwuiYfvoZHBFR2C5/dFnDXl2rZ46Alsl8AVX5lrWC2wWcDTRJogOgBfFyl7dTsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIi6WFjx;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA03D606A683
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 05:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA03D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIi6WFjx
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso2791394eec.1
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 21:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780738; x=1799385538; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMnXMU2yOGvEX1QLTQ4PukrXbyis5bAArq34JT0dmvM=;
        b=UIi6WFjxlzySDz/4WhnOOFuAe/FLkmGphuDY6RRWk7x6xUE7+aq1/BU77H4a3DIJZf
         7f84cVAYtJDax7D3h3VF5XLQ30u1HaF2ZuYCdO0CjYPVFrAnyCe4/R5/0ZhN3RRiXFkk
         vrqX2/BFVX6QNz0tJ/c3spmtbjteHtwTdo2y9QneFZC+GdbpTLPMJ3/geNnr6HQLzODf
         C6xB1bK4jRCVQciXQVpKipfUFFnI9VGznYrpeZPCIYXoucYjsq+iA9mM+aP8vUXF3QTM
         yu1Wdrmls392HkScc1DuTrhIXh0HhByViUKbQ5aK4JVSvOQpwia75n7NBhJGn3Sdh11R
         mB1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780738; x=1799385538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMnXMU2yOGvEX1QLTQ4PukrXbyis5bAArq34JT0dmvM=;
        b=Eoc6MJuA1zZMmmlO70gF5yhCkmujqvckLMRGLKGFyimkHzGSMw2/dDYXeg97+WzhPn
         HBxjolj3JDfFsFxO/XkEyxOBSZzJR5Ifa56c68NldhcBqHjn/ecqFJz5XMNfc+hflWQJ
         ThKQgEGSfXPQSH4mALOCd6UXSB7OT61wRGAKh2aIxKlBo6mn7F0YAku2lLizbcc+vg2W
         pS54MUW6Q7BqCicAVN8uH+mMj4nAl82KwNHVPb9t5kSp/ibP09YbZ+XIx7nyG5E+lLHl
         Gyc5gFHDJnOSays5XYw9DkmOGGheduT7RdMKAr9g8km2CNq4GyfjnjdwyKitw1bmFCHx
         h+Tw==
X-Gm-Message-State: AB4q+uG3t3wCOViZtvl/8yoE4s4INpfiB7MLmbpsYySyGZkwlzuVT33b
	Ewmn4wzSUruUHfCaaYs3S1aF/m5SGgrj3gEIKCJwD50R+3WuPRjGr4gq
X-Gm-Gg: AZFdTZfZQEff6L2/VsSyWP39Tgm92NRJPobGP+zWp9SFl2od7aQmF1z1z31TbGIP86c
	XEZkzWgIGA3+Ub1qYf0irK1e6WgOqQfZxV7v9jpF+ArYjBiNvibaU5CNfnBttZUqApEiDcGcu5E
	GNcPpaRQc6kzA63Vuesa19B6/iB27csVsUnoBKid/SE5lz6N7aRd0V+7qnD+oKfG1CUqwL4XEME
	5GjcrgrMTxfnK7U1e+rqgPcCxhTWwhHmPt4OdogtvJG7cZ5imjoZOQCSiZDe5kISjPqD/QJze4h
	2cmq3W+pkcnVJzZYYToLOJwJgftZ8nDrtnOo6575lzZTRxElSQEvw1qUXUR+ar/uHwi1SRt0VPu
	5DGKGnOXR6GSdi/FGIU9rZL2AcqMCNlOz90EPwEhoiCSFpMPapvY4g1P55wFNN++dP2ohF7y4as
	s24i/R90/7jOSpeYngkreOQ3C9xdtanuJM9q1ZrCJiSo74yx/R6yZ3vYMA5hxKvdqvGSHoMBSxs
	wTSqRzzYeGpz8nzLSIEewieL/b8gZt5z2KZha+K/88pJ0JuJKEbZA2lkU0c+c+aRCBmarhMPHPJ
	iMZW8l6s8Sz7z94iFSR2wxkhAHpbjfAb3dOS3UouLXlgq8iRKGG3xk+Rdg==
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr41628856eec.7.1798780737586;
        Thu, 31 Dec 2026 21:18:57 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm83451201eec.29.2026.12.31.21.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:18:57 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v2 1/2] async: Introduce async_schedule_domain_nocall()
Date: Fri,  1 Jan 2027 10:48:36 +0530
Message-ID: <20270101051837.150966-2-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
References: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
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

In preparation for subsequent changes, introduce a specialized variant
of async_schedule_domain() that will not invoke the argument function
synchronously when it cannot be scheduled for asynchronous execution.

The new function, async_schedule_dev_nocall(), will be used for fixing
possible deadlocks in the system-wide power management core code.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 include/linux/async.h |  2 ++
 kernel/async.c        | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/include/linux/async.h b/include/linux/async.h
index 19b778d08600..f5b3a537b3c9 100644
--- a/include/linux/async.h
+++ b/include/linux/async.h
@@ -91,6 +91,8 @@ async_schedule_dev(async_func_t func, struct device *dev)
 }

 bool async_schedule_dev_nocall(async_func_t func, struct device *dev);
+bool async_schedule_domain_nocall(async_func_t func, void *data,
+				  struct async_domain *domain);

 /**
  * async_schedule_dev_domain - A device specific version of async_schedule_domain
diff --git a/kernel/async.c b/kernel/async.c
index e8862c39344b..6abfe6d977fa 100644
--- a/kernel/async.c
+++ b/kernel/async.c
@@ -268,6 +268,34 @@ bool async_schedule_dev_nocall(async_func_t func, struct device *dev)
 	return true;
 }

+/**
+ * async_schedule_domain_nocall - A simplified variant of async_schedule_domain
+ * @func: function to execute asynchronously
+ * @data: data pointer to pass to the function
+ * @domain: the domain
+ *
+ * If the asynchronous execution of @func is scheduled successfully, return
+ * true. Otherwise, do nothing and return false, unlike async_schedule_domain()
+ * that will run the function synchronously then.
+ */
+bool async_schedule_domain_nocall(async_func_t func, void *data,
+				  struct async_domain *domain)
+{
+	struct async_entry *entry;
+
+	entry = kzalloc_obj(struct async_entry, GFP_ATOMIC);
+
+	/* Give up if there is no memory or too much work. */
+	if (!entry || atomic_read(&entry_count) > MAX_WORK) {
+		kfree(entry);
+		return false;
+	}
+
+	__async_schedule_node_domain(func, data, NUMA_NO_NODE, domain, entry);
+	return true;
+}
+EXPORT_SYMBOL_GPL(async_schedule_domain_nocall);
+
 /**
  * async_synchronize_full - synchronize all asynchronous function calls
  *
--
2.56.1

