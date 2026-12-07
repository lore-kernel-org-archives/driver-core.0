Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608257;
	b=b7WwhfsH9xw+4zTC8GamiFBXVCDpO4yrYUZMwLnz4z92KsLbSr40dVsx0tkTNpXxmWwq
	 87a6XQ3gU+wDUpacIO2WMvcZXT1RbvvVoK/PZP94RBcDGtqAvXVLYJ8rGOe5iPyJMvoOU
	 +SQci1A/VXuh4oQ4yZO7nmpT+d3LDvrmIxV5ddkmCJ9nWgmc6QIrmYLmW1BlVk3htepQz
	 cD7cNiV/yPOJ/ZxjNv8dlHv4D6H2H3OMPzyj4cc/LjtTwENVxDWeDVzYePXN5DW9v9maa
	 tgveF5PeB/BN3jfb0HX13d9xtvjuUnWvQOsb3QmtU/N0Z3k0YoePE2kfEkYlHaDpKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608257;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=MsivGxZcWUM1IkOJ9tAv3V1zfyIku7hNFZ0tTMTefkMadCcpXiUiJ+WDUX/yy8QvQKyP
	 svU7tAgGUdsVLc6lNAZdIw7JetMQ0kNy4TfLQjFUA4NIjgIvnU37ZIwD9r4DncFBbL8Rt
	 WifxB0XJx0pkBk68qVTEAGqUJ18tvcZnfriSk9F98/ttt484RR4qyi3Nmwvnx9XWhMrqa
	 xwdCxY1dfy1Ot3V4FpYtJAj9UD+T9WEFiyGlLXArHDWuqRaqujTkRYN/tb4+821eKe7iK
	 jZxmjMJjs9fh4NS6saLqNdw6MGXET4xl4XNzjxHCw0DbVBlGGDQX2vPFoqSGSTEoyzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dYJiL8aX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D23F606A33A
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 01:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D23F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dYJiL8aX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608256;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=dYJiL8aXj+qoSO8uLivZBh9F6SbvpyajW9exenLUSwXd1EM+eZQ+SKwKt+2CXRiclyNsM2
	OBG4P9ICha0CEl7wkNrNiael5Gy+9euuWgtQpxIwFcpRwGxBD6KxmCc2ofPbhb2gdRozV6
	YONRSqfXaFmZuI8sjJtcDnGqDal0LrY=
X-MC-Rep: binary re single
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-l3-geZ98P2-3BHaphTZhog-1; Mon, 7 Dec 2026 01:50:52 +0000
X-MC-Unique: l3-geZ98P2-3BHaphTZhog-1
X-Mimecast-MFC-AGG-ID: l3-geZ98P2-3BHaphTZhog_1796608252
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94975041698so888722685a.0
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608252; x=1797213052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=b5SzF5FIcJDP4XC1Iz8EmGAAcRndAPOQP07TRTbXFUEy89ZT4BTPDQsL/siwuxllbH
         34Mta/VrnafPM3uRG0oU2V9xoL0JElMTXxk1XyRMeubOqGeL8eTucTlujfsQ+DJpx9a1
         dNC7qaPBh5Z5lPDjsw1i/ul5Xi/0cWGDayMUZUCSyOFhc/f58lMFhb3xYJjw8uHhTT2S
         hgmxLwTdqi/2Itftyvz4kAraUv9LcvS49VXFbckSU5PTvpIanNJiU+tzv6Wv2tpiw/z7
         Xpyx0OzBnkBxe06FkOJ2WZ0lEd52tAxqTAmvhX+SuOuYHHJ+iK23VQZJXH5cIFl3EVyc
         H+HQ==
X-Forwarded-Encrypted: i=1; AL+hErGUa3NNdFcyWZMyUmQ8LDErECUUvQwHaHedK0may9kPr+uB2qRxnjv8mZacQDL2hggDoPNinMgcbKob4A==@lists.linux.dev
X-Gm-Message-State: APuU4Z+55kj8vG5xY9G7FsiT2/2qTXl0Flr2D7o/dW2PtP0HIMiTu6c1
	SPAxyXm1ssEmzRUxUJM2gI4q4sf5USk6gGRCyJ5DwmTpobllDcpItdT3eFZIoWv55+Fog8WmNEs
	gfuF6thhEP0zeD3g6TTCSvXIIUobdVHg+ZYFouwh7XtSRMkQUweQWiDY2fV0XRRSTnjxqtdy9
X-Gm-Gg: AZFdTZfeKEDI0mSlSZ2bFaQKI8Uv9UFffa5j40/cR9fYRWSBDHmNXRMsUElVNqbXC5c
	ne+WyESn8yekjZfTBlMQu4YVS2aXWq+Ve3JVLF20XGJgbkT3rUwg7153jdjheoF7LewY/uVg1v9
	oRmfPnmHStdrqAxZLnz82ZFbPO5JUaodN7LEWjhf5BpJM+jW2mAsmPvWVNZOwym5dkABnbQlWj6
	ZcSc4MAdDF8zPS9fwJcJMSPLDRZTtN/OgNRgHCZWkCHE4752WdMkpcxlzmxPw6g7Ni26TXqGkio
	H5xzzOTzc2PvQO8Q+x/sQyt0+531oHh4gIK+QmusGi4EeWKM3O0c9SUmEujWNtjF1lJOxNodYuv
	lewsJQYiNqtQUKVuAhu2x51Pmw/4MfoaPB+bRk/3LauO7gCbM2ZQ8shBIxsfQw0d7OHd9yRitUA
	nKJLJTXEEDZoUz3+WrYRbuLgp/teeoccZAmWI1GfppRuGFxIMz3VTr2XN2
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801599285a.16.1796608252037;
        Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801597685a.16.1796608251634;
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:40 -0500
Subject: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1510; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=uzMHl5MZyKtxr8gPOgJr2tVyJj0W4Jbqx/CGS2v45oA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK7/ufFkmQZzsfiibaWbGtV3WG6u/37k9ayZq24cP
 8qV+fZ6eEcpC4MYF4OsmCLLklyjgojUVbb37miywMxhZQIZwsDFKQATKfZgZHjXsvTvBwFTTXtj
 vVmzbd5GeS18cPGT86efVYr9S1iv8QYwMsya5XZ9NfPbhP+fHRoYZ7HVTzynnHhGPe9dBec9P/a
 lkVwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pe-0lI5tbbX1IthRaXU5FcwV_MGyFVPtLp6GqYHY_7E_1796608252
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Set in the core pmdomain framework a sync_state callback of
dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
drivers once all consumers of that device have probed.

dev_shared_sync_state() is used instead of genpd_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index fb40827895df..737ee89f849b 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node *np,
 		genpd->sync_state = GENPD_SYNC_STATE_SIMPLE;
 		device_set_node(&genpd->dev, fwnode);
 	} else {
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 	}
 
 	put_device(dev);
@@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_node *np,
 	if (!dev)
 		sync_state = true;
 	else
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 
 	put_device(dev);
 

-- 
2.56.1

