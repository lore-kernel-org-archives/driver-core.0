Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608249;
	b=KIA0hAx7FtXZzVLuKmBT7qRmrfexJ9TFd/gUUxqUmWEahoVsihY7mraeQ35YO6TEK8jj
	 8x+MPuvFbZurmTswlNL1rKEzKpkNqs/4taSaNNI5odpz8qs4GMuVYkNwRUjxGcPJcbBTm
	 JBucCfLhEO1w1qFhEZ1OMzIOlixEzOgjzf02Ync/40dZtDyo5laaG/q9Q/x2dpaDaY0j4
	 nkeCo0Qnt8rkISQk46rNWgF6vEhnLyL1YH0k68KW3pvY0fGRACp4v61vXst43suhXXTKF
	 ounimdgc8EQmTkaZ4EUl7ePcOXT9g1MrcP5q/H5kPR4lMRc70GjXeeTAQLFKBum4hnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608249;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=Df1pRKlpahWTyo+RhJw14rntMfKlopSuPcCOpwaJ2nj8mUMs7VW37PNLUmOenXqlUlDJ
	 LsmOLx0d7BpynON5PM5qZ9XfPHe/XeRUj/kDfMIP5QABZ4vi3z5KCwdgy07OHeILZGhVm
	 +SDXcRVfy7AP+dDSdFxzdm75Q0ZY7NZObxheplF+U3xsH3v+kcsQjJyV0kU9qW429mSff
	 MMC8/BomOgRUwKQX0/iA/4rOYqk0guBrq4kzqcv/ZBrprci/Isu8MGSED9ul0GQc1tfZp
	 coHiyXQyFRbwD03bhhWwaeG0RIRoWgCxbYW0pFJVgXW31hVs6ecO2ukG3DpgMwFqD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OVzx3CuX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DF0606A322
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 01:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DF0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OVzx3CuX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=OVzx3CuX3ErJKLedRzzu3FqpSX3S6Ix7lQT0im6KB5/0Z+dKVcY1ylk54luaExqp0xbO1/
	AKDcjcTTbb+rXlWeDk2FA19ZkA7NW/1U7kqU6ZgoXxiTcVE6xXorOvZJaqJY1WI0Gd1BWr
	QN88/4S39PMj6NMo9/ria7/dHxPc8MU=
X-MC-Rep: binary re single
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-389-sva6tTOTN9Cg3hHYJYwmzQ-1; Mon, 7 Dec 2026 01:50:46 +0000
X-MC-Unique: sva6tTOTN9Cg3hHYJYwmzQ-1
X-Mimecast-MFC-AGG-ID: sva6tTOTN9Cg3hHYJYwmzQ_1796608246
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e2a69fd42so54095621cf.3
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 17:50:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608246; x=1797213046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=NMI3IBnQdRdUH9tyz56wihuEPvKE45BT9lJGj1jpU1FYFMviBl/hpcLi5vBFkijMc3
         8d6kAnDnft/HJIZ3IDJFCedZESoQLeQRIuNN3Bibd+nAv05WPqAdbIy10HZbRq2MfQVt
         NsaEzgtTC9C6IuhYlbOcV8jjSlmbVyCcraSG9zKpDk0/H6Ju3QPOOA9RQrdLyebSKMrU
         Y7E9qxxPNX2JgCN6s3RlfonGegL36y50sGztSa6bwB3alYfTPmTk3yWJNjHmFoN39ujv
         jCjjHfnCQxT9V8TvypNNVarcsK1SRTcoqJ5yjbVgOyoHG+CiKk67CqMRkJEAp3cqQ1Q8
         1eIg==
X-Forwarded-Encrypted: i=1; AL+hErE7czgT/9+jqHOOTZ3nUOJ1WRswPj22ziKK9z9Km6k/HYITnkrCq9ZEWpDukvQ2+QluTy1r2KX08b0Ssw==@lists.linux.dev
X-Gm-Message-State: APuU4Z80eRoPx+193WivWzrkvthQ128HWOTqqviUFakRqm4YH9p7fzgc
	0fMgSFUuF+qJpq06tpZjf+jdJjp5jzHkDhn8XWxsY38r6ZofzzGCfIP6ptXc0OnQ5doR5wl9aoh
	Er+QtvwKrXErbJUl706LIdKMYYa2S64unu3klhOa+ACtytq8TIn59jOwoeLof0nvhGGwbzfsT
X-Gm-Gg: AZFdTZd1A4PBWv7ggt8oju4Jrnd+MGLrxUPUDxVxLQovfxu0KaRrYCQo4oND5s9ueSY
	x0lMCKI5+RfnCGBpgWALqW+RM0Qo9pYnsi6JMVVcVc4AhoUJIO++43jMIAbcI7ECvdFTLXzxK+5
	BkkrNrH7gzAC76e3aN1VzpMuaPd9ItcvnKW3Ow0HJYJl2sEtTyjSPyBqLXqBhWaM871RXr5frBR
	ms+3mNEK1aHEOmfka2xpNM/kxMMKI5M1ytjlfHg4SZHPXFGf911dTkVfJ64CHquKt4Ox6dsmQ1T
	exMkHtHpVlFUXo/HydnVIp/fOEeVDHe2WWX24k6nmd1yiF9d3GLUNM2KRaLzDlqEAMwuCrqBhGk
	GBR0xD/2/FVUvcyEz87s5kP6EszlvjMD/WABm9wqHp9jyZmIAS/j5YmiuosVnDfrAUjaAWl4LrA
	YJnVQIEiuvxHGgc4siJ3P97b9K0D2c/JGHdCR55248irkJVGChUjL1ml1Y
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298550785a.61.1796608245656;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298548585a.61.1796608245229;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:44 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:38 -0500
Subject: [PATCH v4 5/9] clk: set sync_state callback for all clk providers
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1444; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=m9WMADNBpgy30H8Y0aUNrE2PAVybLrdGZDD6Axyxp2M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5FqS+RPu/hzacqqs03e/nZlurji+YFsn1NvmXFw
 fFs08VtHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExkQy0jw/z5zOYSl9VUpmho
 cnPtvLDOdfVO0/t356+TNbr6lLtXlpOR4ZbAp02FKziEg6srOKeuWyW7yOCsmtisJGaTxqWsiSk
 JzAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: DyEzXQyVpsODo-nU4UomfnjkxadBtzQRGlSVgvTL7Vs_1796608246
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Set in the core clk framework a sync_state callback of
dev_shared_sync_state() for all clk providers so that unused clocks are
disabled once all consumers of that device have probed.

dev_shared_sync_state() is used instead of clk_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2b983fcda3d6..574a2609a5f7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4556,8 +4556,12 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 	core->dev = dev;
 	clk_pm_runtime_init(core);
 	core->of_node = np;
-	if (dev && dev->driver)
+	if (dev && dev->driver) {
 		core->owner = dev->driver->owner;
+		if (dev_set_drv_sync_state(dev, dev_shared_sync_state))
+			dev_dbg(dev,
+				"already has a sync_state callback; it must call clk_sync_state() to disable unused clocks\n");
+	}
 	core->hw = hw;
 	core->flags = init->flags;
 	core->num_parents = init->num_parents;

-- 
2.56.1

