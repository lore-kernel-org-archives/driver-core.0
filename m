Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706686;
	b=Re7hfqUr/+A8bsn8SKB9IOQ41Tm5fBFD5xMRgMm6EdIGxZr6m8iYZ9DHeYhudpnNxXnt
	 5a2bID+GBteZvdPYLmZOi1K19TVkQyVwwW9xM86IVBgTis1PI/Zk2GjHsc7I+XclQwEmZ
	 KD/eKB9KQTtncZuHx8EX0UYVNDkXvKX8b49KRu2z4/4U+59VHmoHYFbzBBmx7rnufUDaG
	 2vPJ1Oa7xcVf4ewdi3GZPMM2x+7LckOKAVP3ia+0bs+6aJlID0tj/hfDH/HHdNCJXCtge
	 qVbvbrENt6miyv2cgkDU39jVTgXW5DAcSFE/LoUURZLIkyxSFGRUHCV1jeKgheS+Hlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DmHKCTOGCZ0zsj1TIGdgDyCrNscqgdXDMY6HlO3a7TI=;
	b=24JdQoZ+J6NKs+m+atall51wNv1bjr9TjySKn894S9mpbA7R1W+K3y/sI6L2U5mi4FLg
	 m3cUHIDldPb4uSrUy/zMnxEXmARMaBS8n4KVgEF4HyvEXhUGftfKZgXh34YFMmLD+UhXc
	 GG8YeVV59XSs2NH5WWXDKmMhwHY6jm2oS/0/GAYkGh6YE2Ag+svXL6yplv6CoMxMChmM/
	 Ro/d+ob+spaeOvLWk6k1h58hxJ8JuyMAmoG2w2/j/Hl61kK9oqyK6OzUb9NBlCC19fbPq
	 lhnqjM27knk7UykELQKIsMQGT/Heirb3IUvBX79VX1FL8XxPWq23RAvgjiGQndZ2t/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izQiUqL9;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BCA606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 08:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izQiUqL9
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1d77971d06dso463860c88.0
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 00:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706685; x=1799311485; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DmHKCTOGCZ0zsj1TIGdgDyCrNscqgdXDMY6HlO3a7TI=;
        b=izQiUqL9dlJUsQfBqWU7Q3KDI/xZPSv/qelQcJlANnc6jFVEpy6ZfVD9l4FPG0CjjM
         yx7w5TgHEF1ZErU7BeZoi8jfXZx3sjUnTAFS+0h0ThvopDSZMIIiGmL9btZFUMbYee6b
         +EJd1VLrqeAMBxdF6+rjpixbtdep+NNHdz8Ybv+wX4Hx4jRFXchrSNGKVfmqDQ0KZmK1
         UrWiMOkLoooWbRbK41fwTzF0c4BDo7C4gvl3trn2uTcUZVcLTIOh46OA5hC6nVg3n5XL
         qq/JjbM2oLOKqB37eIXxWKc+yUScDmVxpRhVLA4oQqZdeYmuhaqrnPbmxRCusTc+Bq/s
         1i5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706685; x=1799311485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DmHKCTOGCZ0zsj1TIGdgDyCrNscqgdXDMY6HlO3a7TI=;
        b=s1n2ImOPxdvGfyClud8FK3ikNgT6/CodqOyJeqOQpowulA310GIbSqFUGPXkG9etgN
         Hq4Z+X33Vz5t/FSL6MiD0TE5MB97tc5gtnDvTwwMzfaJF0ZsR6vw+Gb6wSqaZIJj/vru
         /3wgYBVB/hdWP5n5EozidF9rjz9Rgv6p8//XB74ftj4R0BLX1869FD/PLodVgvSa5WL5
         lYs2LOloBMbubN8tlHN9xMPH5iq/eVu9na4UtKQP9Feo2BstSbJfe8utCzXhTDjD+p+x
         8Nh9lsaoGdHzt500C0Yg535HK6cHLgCM72Tr5b/0lUjteUcLmQCpZIXG8eYkpoE/oHky
         2kUg==
X-Gm-Message-State: AB4q+uG2g3pFa7eZ8qEmBE0JatdFTuqJt82H043DVB8puHtABIUY3bdL
	sHmD/GCDjNwnqs5kRhnIUmB/Sfd5JZNLLiuS6LJ3kzbIVwKpR0zwifFD
X-Gm-Gg: AZFdTZdtvqcMldNY4LZYfwxghikJjhNuSScTXhqruk5RWQdUJRa0VriOBP016j2l5k4
	tczLlJYwU3Fiejl3jDBHTS7xpkG7A5yvM2dvND9CWTvTFHRMihAtGU9Wmo1c1Dgn24FD9efYqbt
	ou/wYWjQ4NGIVOZO+71Uf1sKljLmBMdA2Foh5UL0ByQ01+pswqTwFdY6iWK7JOtyzCkZTGaV3lK
	T9QU7taTlTqqzdNS3IZoRIOdu+BpotvBOPGW2zjU8hSBdsr/4gF9fD/+0KlZUQGV75mD1/6b9WP
	6RljpefHsGkJntuQvgfx+2VEcTiuXx7Cuk30ydpVFi5K6Jkl7QsMrwnyeksE+QIRuUxMI1arISH
	Q7fphS+vG/5FDGL8Jjdt0k+lekLUvHi/nOysIcZRxOeLmqiqjAairkRZ9RwKagndnYpfsDTRmdq
	bFpwo9XgXTUArGRnvgZyyO8wRodIHd0dG9sAzD5jhwj2tXkF+pY3uwiWxjDOTRh+J5Vb7P/GoX/
	6eZL9pP/MkXNRXOfxB/W8kzynMr1VwkBy0uRd0wOttf9V0KH7dnxAT43wprrYDyDF7iJXGra05a
	AkGZP5IYbr9hV67wiM+pDoLlcgbQnOmKtn5b3EdAyurIChZn/OAVCjCkiw==
X-Received: by 2002:a05:7301:1e90:b0:38d:3bb6:c2e9 with SMTP id 5a478bee46e88-38d3bb6c67dmr22069668eec.16.1798706685382;
        Thu, 31 Dec 2026 00:44:45 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm69113425eec.22.2026.12.31.00.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:44:45 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH 1/2] firmware_loader: add comment about the usage for dev_cache_fw_image()
Date: Thu, 31 Dec 2026 14:14:22 +0530
Message-ID: <20261231084423.35096-2-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231084423.35096-1-ankitkhushwaha.linux@gmail.com>
References: <20261231084423.35096-1-ankitkhushwaha.linux@gmail.com>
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

add a brief comment about the usage to dev_cache_fw_image()
in different cases to improve code clarity.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/base/firmware_loader/main.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/base/firmware_loader/main.c b/drivers/base/firmware_loader/main.c
index 24213a0ea831..7b4fc4587492 100644
--- a/drivers/base/firmware_loader/main.c
+++ b/drivers/base/firmware_loader/main.c
@@ -1488,6 +1488,20 @@ static int devm_name_match(struct device *dev, void *res,
 	return (fwn->magic == (unsigned long)match_data);
 }

+/*
+ * dev_cache_fw_image - Create firmware cache entries to device.
+ * @dev: device whose firmware images should be cached
+ * @data: unused callback argument
+ *
+ * This function calls __async_dev_cache_fw_image() with assumption
+ * that it will always run asynchronously, but it may explicitly
+ * falls back to synchronous execution in the caller's context.
+ * when memory allocation fails or pending entries exceed MAX_WORK.
+ * and may cause deadlock when called in scenario such
+ * as iterating over dpm_list with `dpm_list_mtx` mutex held.
+ *
+ * So use it without `dpm_list_mtx` mutex held.
+ */
 static void dev_cache_fw_image(struct device *dev, void *data)
 {
 	LIST_HEAD(todo);
--
2.56.1

