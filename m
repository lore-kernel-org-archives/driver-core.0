Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608259;
	b=DWnEufZIUa5/rsTOfJ+knIccVmjlpZYR8OIk3h4mlsmdhJnyqWK+lqDbUvSjupcbMV7E
	 HtZdVyP4qXSZ++wScYSib+rwRUAmq6mE1lUCsH1vWXk9iTcYtY1z83tbxFDmvDzJPSt/C
	 Z+s7yLAYlu+Q0LhlLeepjlLUQTVGpmPNsGZFmEJ1I25Nkn/JpExP/p6LNGL25FwjXrTyu
	 hoJzK7QHoGMBsKP/f6tjN6vYBMcCqdn4RAwJt7Hgg3R2rrlEQq8vaH5Rt2i+tbc4xNDJ6
	 92UPQiJJRa3TZqOsh5oE0HX/ovlTX4eGtZDhH1zRgga8EBu96L2bFtp7Te1AiCVajiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608259;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=W1GPUb2uDWkxC4T/p4q6hwT/cm2jLdDfSO7sR1m5S2j9yauTAXpywC3Qx2jKlPw6fLW2
	 zoSohu97lxmsJ4II6zlZQVqI04vpUGmzK3oUubZqZ0g2AVqqDRL8Y4xAje1TfnV+RQzOc
	 LY3Yg6UBjXaBj9SuNrT98ZtYnf1SFm2eb8Q4MBz7vTLt3AysRbFlgHWTv1ji4anpN4l7Q
	 6Vd13j9vv35f41wGZENB4NrUJpIC+2xcboBouFZAOBe1IzdopEAWgutreVy62SHgpejRn
	 2J2jgH3hzG40Z+5g1CB9Gm33tgsQ3A424cprsK0QARQMe/TMZB/zcOjH7bxKpC5Vr6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCE3606A684
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 01:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCE3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=Dba735RIIwI7CSZTSNuScIGyKrnhqyXWpiFQkgwEwJZnvTPnMIqma96UTCx3w8V1eteu3G
	dFr/cQV3ECPVLSgz9m8bXYxB0KaRLHlok0DuHcBYmbt77z2qhHe8gmDbzkodQ9oi6NSS1y
	dJqI4+mpWaBmShtMWLjL44EJPz0ROhA=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-90-pwdaFE3DO3GB4FaU570F8w-1; Mon, 7 Dec 2026 01:50:56 +0000
X-MC-Unique: pwdaFE3DO3GB4FaU570F8w-1
X-Mimecast-MFC-AGG-ID: pwdaFE3DO3GB4FaU570F8w_1796608256
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so438937585a.1
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 17:50:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608256; x=1797213056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=hGE7RD0HCYQR52ul1Q2lPFG4Om3IHUvHQOCwyZ6+x88XgX8b+C3cFJIhB9/EWufUse
         ei43Gt0uGmALCqUWTbWubDHkzq7QIX4krIU0fSlMvEN0Ny8RIIeaWWiv6G4xE4QCFPXf
         WE96g1HTsGrGm3YhCKuNknNH8n0dMxV4xUv7XLpK5RcAWahXUXUmx/tENqp+O8EilTy2
         ywoEE6MZVXVZebINWixD5d7M3am0h6AIvzpeJmoGBX8/VXwfreH6PUeQC/izw2sH35DE
         McrHSSilKOP7HNs9HAMA/yZncnK2j2+PZOrUvRESbPS3PzNJfPIoGKuD5eN+s3FsL+rI
         MwSg==
X-Forwarded-Encrypted: i=1; AL+hErEc/bjGE39162KqtYFNGKWf8JO6/D7Fnuf708MT9/M5c/EoXjUW9j+rDcwgkiBxprgNCObVF/jPCoBzCQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LMk0jPSp4zWYDD4/6zbXQjYqt6ey62lQKPQ/KSStEluQyjk0W
	IBPpmE90FuFgqOT0GHaaiKbdR6CqBcjMX5oc4FG/p1eZNtoROYNijRRoucrZjElECiEIhIY0lJ0
	q3MEYOCyA7XEWBWxZnaFAEudyEi1cksEsTPZoBNb5IU8kHIoQv2VnzKMEqRWli4Qf
X-Gm-Gg: AZFdTZdMn18pUwg1d6Erv4j+tCoe5Qx4KOZLPGywn8QQxbhyImi8woqWYa50DroRKsl
	1x8mcSbt34NIDPj+gclT8Wj9koEpJoi/mX1ikF5M9DVjSs9dU9XOUtxgzOi5QLtSbc8+ayqYLaz
	1pUulDMNCaL/rOiPAtFN83Ia1oyOA5SR97BMb8KJZAWo4jpa/eV+Crwns9o9zUHmh4NmYXAk++s
	TaCVQAZOq5sbOyrr7lfmVjzM4Qu67yGYFK40RcGIJwAVyALRGXN2WsCHrYZD79hJdQ04VedJyRk
	Ko/Col6VA5KZhbKtyipUbBClxyOrdFcclAv34Q9Kdn+1/TeB4jurqZFfsqD7FCXl3U/WRNtOjUE
	ScjxNwtZ0D+05sTtYlgBb+3+soxM9q2i9NL+MxWmOjQFij8QX0Vnvnf3lmOcVtH1SMy0l7zQ3wH
	N87bXwZoWamlDZ19gb2Lnebx4iHU3lG5zRFSaDHQeQp3SzQqCvTPJMVhk/
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277872985a.11.1796608255651;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871285a.11.1796608255060;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:54 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:41 -0500
Subject: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1245; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=S31xnCOz9xauZ3M+xN4gwMnEe3rDF7yPNUYA47ZAChU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6E7lqzJax8+9aJG39x65UcOSYntnTlwalnbyx8n
 6CbzMsg1VHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBE5i1lZJjZsudh67SN1RzL
 E2SPHY40/LqOv9qKcZr4/+j0FfrhD3oZGRb0OzL0XEmb6ba9V7nRyGH+fOd9G1a9kA8w1nadxdz
 PxAYA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Pnm0iM5jvNASeGSIpJ6xvJN6ZEpHw_yPnXJqaHBhhiQ_1796608256
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Set in the core interconnect framework a sync_state callback of
dev_shared_sync_state(), which is used instead of icc_sync_state() since
a single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 88b9f5552587..ac719026edc9 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *provider)
 	list_add_tail(&provider->provider_list, &icc_providers);
 	mutex_unlock(&icc_lock);
 
+	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
+		dev_dbg(provider->dev,
+			"already has a sync_state callback; it must call icc_sync_state()\n");
+
 	dev_dbg(provider->dev, "interconnect provider registered\n");
 
 	return 0;

-- 
2.56.1

