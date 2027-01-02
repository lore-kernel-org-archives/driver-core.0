Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913676;
	b=ZUwpCGirbSPV4II4BBoGW8DrorV5ofl9wqW5Urzcqo0EuO6O9lgY7cK0imHX2EC3rE9M
	 NOVp3ehBEZaKg1gzwXVWgiVqPeR2x69ehW0FVqZ5kPCogIXQhpIOEZ45a9QSr5EmpWFpW
	 2FWhgP4ojSN02jbboQEBpGAsSehzRmiczvAaU+E2XpOW/A5NDrEtfGNmj99q1WkH1b6I9
	 nc56KCouzblOQl8gblR8pLRYV9SJ0XDi06N4HlFMgsPfaak0Bsn7Y19QDgynqa3dqMAaf
	 ivcf0w8ElFO7XSPrtFDjOy9cODBJk+VqOa/JXkS1JqxSvJu+9tZUwMBNSBcjMM6we9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tzpOMb48aHPJSow/rtNjxFjNNyrpJX1xitKbCNbIA8w=;
	b=CyDuzI8ubZLTl/KwDWHq8ITadaJFgKRORWEiMMulxfEufu+n9gfj3mWzdWlpEfO2wyC2
	 TVwz5Q+osJfro79mjO01dxh3XtaNRq63PmG1k0dumA/sdimIdVd1g4Q6pRbecT/Nd/1GU
	 VCeaXi8ErY0UcZajnqlOClWS2wyiaL/TXb3xH955pRuUq6KMXlUO4LnyVufsUcY1RXGYq
	 uknjXlEuJLbFYgEKAEoolX7kVkM1mQwRxjkSZuIVXYSwIgjDiFZFkqVm5Z19a5Kp+0nKg
	 c8tc5t7T9xjNOa8rexpzKyVME7t9GdVnWCLW/VueFdW9LtHhwIKqth3XqI/0aW+QFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0VoIxWe;
	arc=none smtp.remote-ip=74.125.82.66
Received: from mail-dl1-f66.google.com (mail-dl1-f66.google.com [74.125.82.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8254F606A31F
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 18:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8254F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0VoIxWe
Received: by mail-dl1-f66.google.com with SMTP id a92af1059eb24-1b6202bd026so2989563c88.0
        for <driver-core@lists.linux.dev>; Sat, 02 Jan 2027 10:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913675; x=1799518475; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzpOMb48aHPJSow/rtNjxFjNNyrpJX1xitKbCNbIA8w=;
        b=f0VoIxWeBrG1HybCmAQchfx455X8eBYP+50FezEzZv+qBuY0D/dH0RFgzkkJp1x3qT
         1qkAQcv89IrysdKnaFnsd7H37xojcizvm1x3sZVyqAfMxZN5yVOM5npCZiMb0Ek4wzyK
         jxO9FB3fjx5yAwsLO1CjhU6TXnLhrJQtPCwer0OVx+nrZxA/Fz3H5pxKb2JzDbFUsa4y
         HcU+G0Ryr0WqJP6kkntKJQx5rr1VvJfLQd/MIbn76gmhKM/KRxZKXo1I4h4Mz0g0ZkCw
         mE5hth1e6gNj9AIpLWRZReb0EKIP3tu/eOJOl1FCUJnQ0xXVelZ9NAfKo5gg8B/ikFAi
         IjXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913675; x=1799518475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzpOMb48aHPJSow/rtNjxFjNNyrpJX1xitKbCNbIA8w=;
        b=p/wGhfRk9hWDTHvLCaAbypzFfJtKOLbqaVED3Aketlf2sl4O24uReGdpedKb3rMqWT
         XsHB7Ey3Qdm4jbLaPLYS58luEX8bY6fzfDmT4A3zD12gkQtwS5zV6sqkH8WSlHVGDhxp
         bxxO3ToYFBNL69Nt5XFb4sj8ErKqDWMjqAgddwfIxbLpNwVj69knRCw6c+Tnx4jZk/sm
         sH+84U7URx6mRoEcW0d7o8N5QyLjKBRxhaAf7GYlyFDEi5v1TIpOc9BFI93wfHNnvbmP
         K9Oct3XePOTPwHsdR3tmIy8DPlZ4/UbV2ySbArP2j8sqTOwmoxGBhLiGxNICDp+dAX20
         7OOg==
X-Forwarded-Encrypted: i=1; AL+hErGfM8B2J8MgiSWDaYYmqW5R6Y2KwFvPhSE83piXhLZ7fLiZ3IheJdqGwxmngbukEWXDMwZy6DZ6PeSrvw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEfqgNmaHYCKF1o4hlZaBuRsjMicSbQDjZJ8gcG83t6V2Qw8scI
	r2zeFwjfkzNhhtdaYsO9FZJi0uzCtZ6tGedmXQFtQ+4vHwog+cxuAoOR
X-Gm-Gg: AZFdTZdY+OlozBWedHPG59XYYsK571KDLJSBcfpZfXyPlUQNYa7T5AAWifJvak+Wyf+
	SPrbKIwEqeSn+sKGjLp6sV26XzcWf7zAaU/x4sRRBt2eHpnndS+14vQT1T7tyUPCAQQBVBxDauB
	d162QdJI4PRC0xATrkapa0hXYsqWKmWca55b7STfinJs1HZ9n84CcIIOaozdaUlDlzC55RJBznv
	u2U/Q0qzuxy9Q3oJYzHDjVZZqZG/jICos07DuGRFRSIL2MZa0zjqmqWLJPMqb3vTzj3lqdA0pCm
	qLIrNPqHUif8ILE+argOnTtpsZWu7OQFCW+QyGIkPxqBjLJPkEsM8CkHOUIH1a84bfdMRTzG6Rj
	LsunE2iF2Y8hmAVQxJfr4qcOBKZ+jDXuidqSGESx2b3uRZaw/NXIuPtJdRDv0viLYZUrsn9BalF
	pCCh/UL6I/Nm5Y3dRlM03Bjxue3RMVhMgTPs/QIHRjddZXRBv6M/QF9KH8CpFoVnUe+MmoRtyU+
	w/Eeaa7OlCHi7Y7QjVMWl6/GMJqNKag/zQbkT5Mj/nm/gwdp4hFjRShvopGBLNkiq6fm7JiuS6Q
	ozZj1D2g9aLRHB4gnTgi8Ldl6nsQqJ7CikwQk0vIEFKW0XpQkgrgUPKjmw==
X-Received: by 2002:a05:701b:450f:20b0:1b7:721e:ec17 with SMTP id a92af1059eb24-1c8b5f023c6mr37539812c88.7.1798913675327;
        Sat, 02 Jan 2027 10:14:35 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm115008700c88.2.2027.01.02.10.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:14:34 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: gregkh@linuxfoundation.org
Cc: ankitkhushwaha.linux@gmail.com,
	dakr@kernel.org,
	driver-core@lists.linux.dev,
	johan@kernel.org,
	mcgrof@kernel.org,
	ming.lei@canonical.com,
	rafael@kernel.org,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: [PATCH] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Sat,  2 Jan 2027 23:44:04 +0530
Message-ID: <20270102181411.182077-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026123148-copy-musky-4d8e@gregkh>
References: <2026123148-copy-musky-4d8e@gregkh>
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

device_cache_fw_images() iterates over dpm_list by
dpm_for_each_dev(), and its callback dev_cache_fw_image() schedules
__async_dev_cache_fw_image() using async_schedule_domain() ->
async_schedule_node_domain().

However async_schedule_node_domain() falls back to executing
the callback synchronously when its GFP_ATOMIC async_entry
allocation fails or pending entries exceed MAX_WORK (32768).

callback trace -
	device_cache_fw_images()
	dpm_for_each_dev() -> lock dpm_list_mtx
	dev_cache_fw_image()
	__async_dev_cache_fw_image()
	cache_firmware()
	request_firmware()
	_request_firmware()
	firmware_fallback_sysfs()
	fw_load_from_user_helper() -> acquires umhelper_sem
	fw_load_sysfs_fallback()
	device_add()
	device_pm_add() -> again tries to lock dpm_list_mtx

Since the current thread already holds dpm_list_mtx, this results
in a recursive locking deadlock.

Fix this by collecting the fw_cache_entries for each device
matching resource first then schedule firmware caching after
dpm_list_mtx mutex is released.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/base/firmware_loader/main.c | 44 +++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/base/firmware_loader/main.c b/drivers/base/firmware_loader/main.c
index 24213a0ea831..53631be4f60d 100644
--- a/drivers/base/firmware_loader/main.c
+++ b/drivers/base/firmware_loader/main.c
@@ -1488,7 +1488,7 @@ static int devm_name_match(struct device *dev, void *res,
 	return (fwn->magic == (unsigned long)match_data);
 }

-static void dev_cache_fw_image(struct device *dev, void *data)
+static void __maybe_unused dev_cache_fw_image(struct device *dev, void *data)
 {
 	LIST_HEAD(todo);
 	struct fw_cache_entry *fce;
@@ -1519,6 +1519,46 @@ static void dev_cache_fw_image(struct device *dev, void *data)
 	}
 }

+static void dev_collect_fw_cache_entries(struct device *dev, void *data)
+{
+	devres_for_each_res(dev, fw_name_devm_release, devm_name_match,
+			    &fw_cache, dev_create_fw_entry, (struct list_head *)data);
+}
+
+static void schedule_fw_cache_entries(void *data)
+{
+	struct list_head *todo = data;
+	struct fw_cache_entry *fce;
+	struct fw_cache_entry *fce_next;
+	struct firmware_cache *fwc = &fw_cache;
+
+	list_for_each_entry_safe(fce, fce_next, todo, list) {
+		list_del(&fce->list);
+
+		spin_lock(&fwc->name_lock);
+		/* only one cache entry for one firmware */
+		if (!__fw_entry_found(fce->name)) {
+			list_add(&fce->list, &fwc->fw_names);
+		} else {
+			free_fw_cache_entry(fce);
+			fce = NULL;
+		}
+		spin_unlock(&fwc->name_lock);
+
+		if (fce)
+			async_schedule_domain(__async_dev_cache_fw_image,
+					      (void *)fce, &fw_cache_domain);
+	}
+}
+
+static void cache_fw_image_for_each_dev(void)
+{
+	LIST_HEAD(todo);
+
+	dpm_for_each_dev(&todo, dev_collect_fw_cache_entries);
+	schedule_fw_cache_entries(&todo);
+}
+
 static void __device_uncache_fw_images(void)
 {
 	struct firmware_cache *fwc = &fw_cache;
@@ -1565,7 +1605,7 @@ static void device_cache_fw_images(void)
 	fwc->state = FW_LOADER_START_CACHE;
 	mutex_unlock(&fw_lock);

-	dpm_for_each_dev(NULL, dev_cache_fw_image);
+	cache_fw_image_for_each_dev();

 	/* wait for completion of caching firmware for all devices */
 	async_synchronize_full_domain(&fw_cache_domain);
--
2.56.1

