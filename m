Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655994;
	b=Q6I3hE8/NG85G8FZDqyra3V1A8CDJlgs04bp6pcYVFomXYqgQGZ4lStND68l2I+tfchd
	 o2E3+0PZcXA77tHKx0ravbKzEveI4TLqotHmRDMwqtQHfKqyE2TJCfG6WI6iT8+qCQSj/
	 2Up5yakR+47xt6xzleYFiu7TUg+tmstZ6I8sydGGsoLtyqG19qB4dd5CQmtT/Jfg7f8tU
	 M9YsIk1qOC9fQzVkba/rfLP7Oa69G8s4n1tERHfx9jUJnkLHRiN/MaOqsvVagarbBeT17
	 J+cLCgrmJlTB+RNYWi1KF9xVQbFIjmRp9Qgfq+nKsxG3Xr7sOHlzeqHyvdD+1fvv9sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UTkCXFf9A8WZkrEUkm0xXa6J7k9l8k+SD1+4GYxzTbg=;
	b=AdWQrdM6Q8I46xkbehf4xbai3KZY/+BfmeS9HP2JYSVuv71nUx56ywTd/8RFZZs4NfFP
	 1qrG63xiA6QDnuKmlOUVmjRmuBIYHudQnIQVC6w3+TAS29BQPzzZyA+VUvN/9gtXf+gRB
	 MFfrZNIvW7J95MefwTusomZHohZpDZ5SfOXq7B8Vz87GzM1GWF8xm6Ei4s7qEfEP+EpQt
	 hbK6not0Qmu9pkPbGti6KUyz84uwcjp6yfbsCaRvB+4LY7aXz9srNF9RXiSZLqLemdArV
	 gpvVqR4xyb92w2w8XiAnkZzzspFA47qdghPqplLpGhF1SkmGgHz/eBKs7lPG8hXij6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qtec.com;
	spf=pass smtp.mailfrom=qtec.com;
	dkim=pass header.d=qtec.com header.i=@qtec.com header.a=rsa-sha256 header.s=google header.b="dsZM0E/m";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D46606A6A6
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 15:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D46606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=qtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qtec.com header.i=@qtec.com header.a=rsa-sha256 header.s=google header.b=dsZM0E/m
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so564556466b.0
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 07:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=qtec.com; s=google; t=1796655988; x=1797260788; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UTkCXFf9A8WZkrEUkm0xXa6J7k9l8k+SD1+4GYxzTbg=;
        b=dsZM0E/m5cIHBixPEMMBgyOvT0xLs2J/YHvk6hwo6dHb7dZN8At73aYi3xtSVdt58w
         kZGqcUlwERbbpY2Rr1dnxK5wj+wfwTdBzMJ/B1Fp2fZ1ju6ZSexuyo/j6bT+A53iUt2+
         jV22mm13l8t3yb/BW755XanDVTO5pLMDGuTyUPOZPWxfFbsfaEUXfo1fQF5xpdCPlx9m
         AJGR2Ydo+VpAlx3YlmJh+YhhvGxS0FBSdVfy0seKDPwzjFjE20EZuDsksaSABkkkOd3O
         u8NiluePveSk5kkRnNgzY8hkDh4OjekiYiOLzJkN4FfGPSPouPlUrS2rKJkXK/B88P+K
         kO4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655988; x=1797260788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTkCXFf9A8WZkrEUkm0xXa6J7k9l8k+SD1+4GYxzTbg=;
        b=rTIsniRUxP8qrHrvQQeTr8iQTtpjHqkq6BCIKUKmPGBMzfx0Pp9lTI9JokXoIX4kO3
         E8726lxKDZNpFSE6iUlSoz0r2oDzitU/z54qHPmHHktdrN6z1qKm28cSzRIgZ5+z6Vvt
         2A6tUjmd8I29Cw6Mkbd8CMzJ9s0ZC7OmGUr6zszmpDXmErPBY7jTjcXFYtBZOK6oy81g
         4dpPVA/+JgcLQawuOeRXzwBceUwg+TYGVBS8nSYcipphu2qNqCiz603esj4vJyD6eORY
         1gzmi7R5sFm3wpX89Y9MwhWXilb6pKMq5vHA5UMpxSGrFEMVW404abXZ3tN8rGmv9dgT
         PjjQ==
X-Gm-Message-State: AB4q+uHVUwCS+1nzqCL2XG9fM0Ne7kSzRRRz2qhKi96kuAgGQi3QVsJB
	x53Jxaar1J1ToEuc5Y+EhqpOx6TZcZ7ayVXwTJw4ZPOZdpvxdoWlNW/vbHhQIHXWle519WanCZ0
	SPdE5NpqAu605v5b6BudbdZ1eEmHk6OlX8nSD20XQvGVSI9VqnUDKpqDxrqgzFfgeeJtkBQ0U+E
	OQxl5lYzqkjSah6Oatsk0CH2OEJBAy4SESOrMzLrp9
X-Gm-Gg: AZFdTZc+MDs0EhvzyPIhowehRzjCuuXD0er21sdxxbOx0BsOh+Z09nNNibOY2Lrhsqt
	x867mnBYQK6gx85LX2QCwLvtdzFuhza/WsCArENlggJBGfKAGBTgOwD3U4MpEgzJyaKsCD8OslD
	/VOBzUFupEZY5xJ0RtbwMTcmZZ8Jak0czEQBcKeK0iUG8WQrS6Nt1hPeuq0GRBp4WMXKQgBHfBq
	F8wvs4/fC4TrjAtEGBh1SiqSZVFBUNnET9KNdULKPQHVVnpDAN9VgIRuxf/KX+P/FUhr3CTUm/G
	Kwov9tFy5AOG2hiAU/QmSRjAoepf/pmcrBPfAtpFgP4fPn18lduRfRp3UcLbtNOnE37qui1mmF6
	K5Pl2zwVrdvATvehu1IdoWY2wFOPVuy60gJhtrfIYJtZ6NfTMdxPOwvQyX1O7x20KwxOyTyfHpb
	QlLEn6nESke/vJ6uLI56S5FCgLym/McysYpqxRRDw8n1JU0mL0KmpsxHh0khFejPC9CHp9H+BDR
	pyBhHc+fSS2tOFeXZBY7weSvewXR0kbgU2mG7MACo8WQZn+mv4PfBBgHeZEu8V0RhrOxfQyjTdR
	/iuSbwtYN8ZGYPl9Z7lCivbdXtPVaRU9GSWeVZEHTFCafCl4Wsodm05w2q8zPWKDWqhcwde8qmj
	YPy5tjJj7fs718niKaQeWdrQ8am/YmJ+Wm80rOJkKP/GDh86wM4NoKEJ7cwErmbecQTS2iojF6H
	uW1J8yOw==
X-Received: by 2002:a17:907:9281:b0:c52:4214:1de with SMTP id a640c23a62f3a-c52626a15e8mr675681066b.45.1796655987657;
        Mon, 07 Dec 2026 07:06:27 -0800 (PST)
Received: from dlp-nixos.int.qtec.com (cpe.ge-3-0-8-100.ryvnqe10.dk.customer.tdc.net. [80.197.57.18])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm94972666b.7.2026.12.07.07.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:06:27 -0800 (PST)
From: Daniel Lundberg Pedersen <dlp@qtec.com>
To: driver-core@lists.linux.dev
Cc: dlp@qtec.com
Subject: [RFC PATCH] device core: Show DL_STATE_DORMANT always when supplier is probing
Date: Mon,  7 Dec 2026 16:04:12 +0100
Message-ID: <20261207150431.1725543-2-dlp@qtec.com>
X-Mailer: git-send-email 2.56.1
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

When the supplier is still probing, then no matter the state of the
consumer the link is still not available as DL_STATE_CONSUMER_PROBE
suggests.

Signed-off-by: Daniel Lundberg Pedersen <dlp@qtec.com>
---
RFC because I'm quite unexperienced here, because the documentation is a bit
unclear on the specific case I'm hitting for this to matter, and I'm not sure
if it is totally relevant anyway.

But in short a PCI device with device-tree overlay, which has probe dependecies
between siblings that are not "standard" suppliers, so `of_fwnode_add_links`
does not create these links. And there doesn't seem like there is any way to
supply these links before devices get's probed.

For this device links created during the probe of the consumer sounds like the
way to go, but the issue is that those links will show DL_STATE_CONSUMER_PROBE
while the supplier is still probing. The workaround is to check
supplier->links.status != DL_DEV_DRIVER_BOUND instead.
---
 drivers/base/core.c | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d4a0..dfa5e53b1986 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -415,23 +415,6 @@ static void device_link_init_status(struct device_link *link,
 				    struct device *supplier)
 {
 	switch (supplier->links.status) {
-	case DL_DEV_PROBING:
-		switch (consumer->links.status) {
-		case DL_DEV_PROBING:
-			/*
-			 * A consumer driver can create a link to a supplier
-			 * that has not completed its probing yet as long as it
-			 * knows that the supplier is already functional (for
-			 * example, it has just acquired some resources from the
-			 * supplier).
-			 */
-			link->status = DL_STATE_CONSUMER_PROBE;
-			break;
-		default:
-			link->status = DL_STATE_DORMANT;
-			break;
-		}
-		break;
 	case DL_DEV_DRIVER_BOUND:
 		switch (consumer->links.status) {
 		case DL_DEV_PROBING:
--
2.56.1

