Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786945;
	b=tD0JAlrbYn0N9vzGuzcTkunMS8Qu4MTN5uwFVAjxOEb3iOHpYElzjIBbQYqJTfCwk6rH
	 rqsQKyZRbMGbv/bpvu0tlaCPjc6VZpCf3GvekMXm5Wcoet6/O7GiU0zX+STATi6fQ4SyC
	 FyngE0W4rNG1NZd4dvzx80DS/pRqJ5l0XNJtWpox/m+KbhelTq+G3XJeXkGkrnh1X4p9X
	 iExPMxDgzdU9Wh8qoh4v2s7vfDQTyhD7iyne5Qtp69zwCgKwdDUfrF87w1FR6nLHGruUC
	 IZlwczoxTfOgnNRzmfr66nNxzp60TwruhK0v0lmFxI0xWs1Ek/qQPqsWMmmfBmp3Mfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=p5OrprEWqBXu1hUuBS7ruVhu14YRfa2sUHzCRXPjR08=;
	b=iiY82hqmEYro8ytRvgPPInEXCKyFELdjHIDTVjTaeE0DMOZbTpLuShkdYKvtWxtdYQ5W
	 n4xQuYL5BFgKV1dp434Cn6jJxoNf5JCX8ikBymEKEv+Ye/SpQHl+c8kLswbk16MTBR7oE
	 2eRgDs3CaGehVLW1Ax6+qfJcxqyE08Npte0AZsnMf4INpi36Ih+/lp2Gkp6grCTnyuSX5
	 XSlqmVw+BqiqNCndSAxyvrLGo2+wqq/BuGGZ6yR/qlsg2Gk+MWXKGYna9sf391HaCK/wz
	 QqD2qDs4DHkTb5ykMRjEBa3gbY5QR7kG0mM6c9Pjo/VMjzbZHG2aPZMIs261AZkGFsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="PDg22q/j";
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18681606A333
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 03:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18681606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PDg22q/j
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da62357acso633019d50.0
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 19:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796786944; x=1797391744; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p5OrprEWqBXu1hUuBS7ruVhu14YRfa2sUHzCRXPjR08=;
        b=PDg22q/jU4l0gCSs5iixtHRgl/gZfV7uKJEOAzUgWjqG5NxNltYvzBqjvMDgPm16k5
         2UP1bx1Kg+R4Y/JjZ2Xpr0Mq/JW/piMhsyEuV3twckGvOhVx04HBHFVfebIQlSBRsV7Q
         NeUGYbqpYoCyHxlasQx0dts0UlUoidxpRKHaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786944; x=1797391744;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p5OrprEWqBXu1hUuBS7ruVhu14YRfa2sUHzCRXPjR08=;
        b=emq3TmyhGPcksvxDhORLmdzBhRyHTNFpkkLQejjeceSNOInF8rlcUPnQ6BzY8tPXzq
         7diRKQ8IuNf1nngCnVnOCuRg54cxoTW0bDvG+Z0Z7QvcrV6lccIonTUv5uoY48td68sx
         Lrn8JQECOPk1SbRESHnpYrpoopIweHYEGYn7tdPgm4xGPb2nxR+0VU+c5S0va8AR76a9
         4OwxBKtN2/D1mROJIQ5b+QL1qqb8MJmmNOnTQJyxPmOkBp/ZIkmf3DOrfcfpLxHG0ug1
         JxatWKkVa3Ur4Y3Xovqn4o7J7VgPkOow3KifJKDgb+yzk/snFKJMQRKyCGtJSABR0Mqo
         h4+A==
X-Forwarded-Encrypted: i=1; AL+hErEpRiGsuuna9Qx091ctGiuoxqShZwGu6jBT14OFDFERatrNUUgO3aB0otE6nP4btrc+ZmROqg2+mP8rmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFa8qJFM3HLnyivwNzeOdwCCKvRwSl5D/bG4N0H7J4f9EpznR8+
	04MgeDKoz36rfuC9aLz9TVppjVAUWIoJBuwUhQhbDbVPCVTKQApjSn3AIMhDsQVktd0=
X-Gm-Gg: AZFdTZcpbQJvbkRU9HbN3ZDAkVDnXL1+KmsTBh4wGU4A4qJgadnkTb2EwTCYuIrBuOu
	KadxPvOnBT7m2Qd/037eejNMWChjEA/C07heqDvMiGVo+rR9teoko1c3Vi3/+el1SXR4h47jNPq
	1O4iJlEjlz38N+5pQmh87hO3tLuZZir5GO+M2FFIfj3Srva+d6onD3xG7Xmm+rwZN3/Wo7CsNOn
	DqFvEJMo2wi9qM1/e9cX3SM+s8XQvN7K6gdVNiw2IPxvL50mSRuS1LSvEHRTlvcTdJYSGYuGy2p
	t53DshrUE/WxPmlYLpVr9YWtGN1lAWEbLVl8Oi39LhZVyQWDQ/imnQSA3xX5zM1AuT19Bz4Gm/5
	Loh0XqAfNWVruwf/k2BMcXfZJF0s+SRxECcimFpdQClLiBfXSWiIqqvt5OBpaKVkbTwqFa239+N
	b9QR0gowAvMOZgQgEYqQ+L8+1CnhiKX2DJCVMrxj+ivROrAIVz7OANMOnA4qrKCwhXrdsRwtbM7
	HXjBV4mQQxR+UX4bFtfVKI2vGkX3W+KImXUqB9IwPWlIjOsUdnLp66bnPEl9zaJ743R1QvlU9Nl
	UDrnelU5ONaeSbIwa4OXMXWQdpIQ9WjPpGrrR0jFkxyiyw6mBFLwUnN4hyD/Crvbb63gqZQTVe1
	/Kej8yF267IP4QSbs6bJu+B8D4X7LmzwpVSki0bQmcPQVG5XEuN4Esk4F4KquN9yZGXG2L5v1JQ
	sFsEPRPcostZtkKI7LgazovCxQZP5hxSZyBK/VRnCyp2IFp46ijh3ngfnkcStvw/G6WoOGEJ4Se
	5Gg548Zag3EOawjeJ0=
X-Received: by 2002:a05:690e:12c7:b0:67e:64ae:914d with SMTP id 956f58d0204a3-6802da9b882mr694481d50.24.1796786943975;
        Tue, 08 Dec 2026 19:29:03 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf594fsm755757d50.18.2026.12.08.19.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:29:02 -0800 (PST)
Date: Tue, 08 Dec 2026 22:29:00 -0500
Message-ID: <9936677f69b616254b1dc216278de5b7165032b5.1796779323.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] PM: wakeup: Stop wakeup_sources repeating/skipping when list
 changes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    "Rafael J. Wysocki" <rafael@kernel.org>,
    Danilo Krummrich <dakr@kernel.org>,
    Johan Hovold <johan@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>,
    Len Brown <lenb@kernel.org>,
    driver-core@lists.linux.dev,
    linux-pm@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

I noticed this while working on another patch [0].

When a read() of /sys/kernel/debug/wakeup_sources needs more of the
list, seq_read_iter() calls wakeup_sources_stats_seq_start() with the
number of sources it has shown so far. But this is fragile, because
wakeup_source_add() puts new sources at the head.

When a wakeup source is registered between two read() calls, the count
then lands one entry earlier in the list, so the reader shows the last
source it had already shown again. The new source is not shown in that
read. When a source the reader has already shown is unregistered, the
count lands one entry later, so a source it has not yet shown gets
skipped.

This doesn't even need a race:

    # { cat; echo enabled > /sys/class/tty/ttyS0/power/wakeup; cat; } \
        < /sys/kernel/debug/wakeup_sources | cut -f1 | tail -4
    PNP0A08:00
    deleted
    PNP0A08:00
    deleted

So instead, let's find the place again by a key rather than by counting.
We can't use ws->id since it comes from an IDA and is reused. But
sources are only ever added at the head, so we can just give each new
one a higher list_id in wakeup_source_add(), which works nicely.

Link: https://lore.kernel.org/lkml/16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name/ [0]
Fixes: 00ee22c28915 ("PM / wakeup: Use seq_open() to show wakeup stats")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/base/power/wakeup.c | 35 ++++++++++++++++++++++++++---------
 include/linux/pm_wakeup.h   |  2 ++
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/base/power/wakeup.c b/drivers/base/power/wakeup.c
index 80b497de2deb..a470d0c61c3d 100644
--- a/drivers/base/power/wakeup.c
+++ b/drivers/base/power/wakeup.c
@@ -61,6 +61,7 @@ static DEFINE_RAW_SPINLOCK(events_lock);
 static void pm_wakeup_timer_fn(struct timer_list *t);
 
 static LIST_HEAD(wakeup_sources);
+static u64 wakeup_sources_list_id;
 
 static DECLARE_WAIT_QUEUE_HEAD(wakeup_count_wait_queue);
 
@@ -174,6 +175,7 @@ static void wakeup_source_add(struct wakeup_source *ws)
 	ws->active = false;
 
 	raw_spin_lock_irqsave(&events_lock, flags);
+	ws->list_id = ++wakeup_sources_list_id;
 	list_add_rcu(&ws->entry, &wakeup_sources);
 	raw_spin_unlock_irqrestore(&events_lock, flags);
 }
@@ -1086,22 +1088,31 @@ static int print_wakeup_source_stats(struct seq_file *m,
 	return 0;
 }
 
+/*
+ * Wakeup sources are only ever added at the head of the list, so the list is
+ * in decreasing list_id order.
+ */
+struct wakeup_sources_stats_iter {
+	int srcuidx;
+	u64 bound;
+};
+
 static void *wakeup_sources_stats_seq_start(struct seq_file *m,
 					loff_t *pos)
 {
+	struct wakeup_sources_stats_iter *iter = m->private;
 	struct wakeup_source *ws;
-	loff_t n = *pos;
-	int *srcuidx = m->private;
 
-	if (n == 0) {
+	if (*pos == 0) {
 		seq_puts(m, "name\t\tactive_count\tevent_count\twakeup_count\t"
 			"expire_count\tactive_since\ttotal_time\tmax_time\t"
 			"last_change\tprevent_suspend_time\n");
+		iter->bound = U64_MAX;
 	}
 
-	*srcuidx = srcu_read_lock(&wakeup_srcu);
+	iter->srcuidx = srcu_read_lock(&wakeup_srcu);
 	list_for_each_entry_rcu_locked(ws, &wakeup_sources, entry) {
-		if (n-- <= 0)
+		if (ws->list_id < iter->bound)
 			return ws;
 	}
 
@@ -1111,6 +1122,7 @@ static void *wakeup_sources_stats_seq_start(struct seq_file *m,
 static void *wakeup_sources_stats_seq_next(struct seq_file *m,
 					void *v, loff_t *pos)
 {
+	struct wakeup_sources_stats_iter *iter = m->private;
 	struct wakeup_source *ws = v;
 	struct wakeup_source *next_ws = NULL;
 
@@ -1121,17 +1133,21 @@ static void *wakeup_sources_stats_seq_next(struct seq_file *m,
 		break;
 	}
 
-	if (!next_ws)
+	if (next_ws) {
+		iter->bound = next_ws->list_id + 1;
+	} else {
+		iter->bound = 0;
 		print_wakeup_source_stats(m, &deleted_ws);
+	}
 
 	return next_ws;
 }
 
 static void wakeup_sources_stats_seq_stop(struct seq_file *m, void *v)
 {
-	int *srcuidx = m->private;
+	struct wakeup_sources_stats_iter *iter = m->private;
 
-	srcu_read_unlock(&wakeup_srcu, *srcuidx);
+	srcu_read_unlock(&wakeup_srcu, iter->srcuidx);
 }
 
 /**
@@ -1157,7 +1173,8 @@ static const struct seq_operations wakeup_sources_stats_seq_ops = {
 
 static int wakeup_sources_stats_open(struct inode *inode, struct file *file)
 {
-	return seq_open_private(file, &wakeup_sources_stats_seq_ops, sizeof(int));
+	return seq_open_private(file, &wakeup_sources_stats_seq_ops,
+				sizeof(struct wakeup_sources_stats_iter));
 }
 
 static const struct file_operations wakeup_sources_stats_fops = {
diff --git a/include/linux/pm_wakeup.h b/include/linux/pm_wakeup.h
index 41e8f344a205..d6d38b0529e2 100644
--- a/include/linux/pm_wakeup.h
+++ b/include/linux/pm_wakeup.h
@@ -23,6 +23,7 @@ struct wake_irq;
  * @name: Name of the wakeup source
  * @id: Wakeup source id
  * @entry: Wakeup source list entry
+ * @list_id: Orders the wakeup sources list, decreasing from the head
  * @lock: Wakeup source lock
  * @wakeirq: Optional device specific wakeirq
  * @timer: Wakeup timer list
@@ -44,6 +45,7 @@ struct wakeup_source {
 	const char 		*name;
 	int			id;
 	struct list_head	entry;
+	u64			list_id;
 	spinlock_t		lock;
 	struct wake_irq		*wakeirq;
 	struct timer_list	timer;

base-commit: 2be919e7ba510b63c0bdbf50b18dec8bb2568687
-- 
2.56.1

